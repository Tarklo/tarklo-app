import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../api/api.dart';
import '../../../i18n/app_locale.dart';
import '../pdf/paper_pdf_export.dart';
import 'paper_logic.dart';
import 'papers_state.dart';

export 'paper_logic.dart' show PaperFilter;
export 'papers_state.dart';

/// The Papers page: the list, the chosen paper and every change to it.
///
/// Section edits are optimistic: the change shows at once, then `PUT /papers/{id}/sections`
/// confirms it. A failure rolls back to the last state the server confirmed and says so inline.
class PapersCubit extends Cubit<PapersState> {
  PapersCubit({TarkloApi? api, PaperExporter? exporter}) : _api = api ?? TarkloApi.instance, _export = exporter ?? exportPaperPdf, super(const PapersState());

  final TarkloApi _api;
  final PaperExporter _export;

  /// The chosen paper as the server last confirmed it.
  PaperDetail? _confirmed;

  /// Bumped by every section save; only the latest one may replace the local state.
  int _saveSeq = 0;
  int _detailSeq = 0;
  Timer? _downloadedTimer;

  // ---- Loading and choosing ----

  Future<void> load({int? selectId}) async {
    emit(state.copyWith(status: LoadStatus.loading, error: null));
    try {
      final papers = await _api.papers.listPapers();
      if (isClosed) return;
      emit(state.copyWith(status: LoadStatus.loaded, papers: papers));
      final keep = state.selectedId;
      final id = selectId ?? (keep != null && papers.any((p) => p.id == keep) ? keep : (papers.isEmpty ? null : papers.first.id));
      if (id == null) {
        emit(state.copyWith(selectedId: null, detail: null));
      } else {
        await select(id, force: true);
      }
    } catch (e) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.error, error: _message(e, t.papers.errors.loadPapers)));
    }
  }

  /// Opens a paper. A no-op when it is already open (unless [force]).
  Future<void> select(int id, {bool force = false}) async {
    if (!force && id == state.selectedId && state.detailStatus != LoadStatus.error) return;
    final seq = ++_detailSeq;
    _confirmed = null;
    emit(
      state.copyWith(
        selectedId: id,
        detailStatus: LoadStatus.loading,
        detailError: null,
        detail: null,
        saveError: null,
        flash: const {},
        showSetB: false,
        downloadError: null,
        downloaded: false,
        folioNote: FolioNote.none,
      ),
    );
    try {
      final detail = await _api.papers.getPaper(id);
      if (isClosed || seq != _detailSeq) return;
      _confirmed = detail;
      emit(state.copyWith(detailStatus: LoadStatus.loaded, detail: detail, papers: _withSummary(state.papers, detail)));
    } catch (e) {
      if (isClosed || seq != _detailSeq) return;
      final gone = e is ApiException && e.statusCode == 404;
      emit(state.copyWith(detailStatus: LoadStatus.error, detailError: gone ? t.papers.errors.gone : _message(e, t.papers.errors.openPaper)));
    }
  }

  Future<void> reloadDetail() async {
    final id = state.selectedId;
    if (id != null) await select(id, force: true);
  }

  void setFilter(PaperFilter filter) => emit(state.copyWith(filter: filter));

  // ---- New paper and delete ----

  /// Creates a paper with the default sections A–C and opens it. Returns it, or null on failure
  /// (the reason is in [PapersState.createError]).
  Future<PaperDetail?> create({required String title, String? classLabel, int? durationMinutes, int? targetMarks, bool folioDraft = false}) async {
    emit(state.copyWith(creating: true, createError: null));
    try {
      final label = classLabel?.trim();
      final paper = await _api.papers.createPaper(
        NewPaperInput(title: title.trim(), classLabel: label == null || label.isEmpty ? null : label, durationMinutes: durationMinutes, targetMarks: targetMarks),
      );
      if (isClosed) return paper;
      _detailSeq++;
      _confirmed = paper;
      emit(
        state.copyWith(
          creating: false,
          papers: [summaryOf(paper), ...state.papers.where((p) => p.id != paper.id)],
          filter: PaperFilter.all,
          selectedId: paper.id,
          detailStatus: LoadStatus.loaded,
          detailError: null,
          detail: paper,
          saveError: null,
          flash: const {},
          showSetB: false,
          downloadError: null,
          folioNote: folioDraft ? FolioNote.draft : FolioNote.none,
        ),
      );
      return paper;
    } catch (e) {
      if (!isClosed) emit(state.copyWith(creating: false, createError: _message(e, t.papers.errors.createPaper)));
      return null;
    }
  }

  void clearCreateError() {
    if (state.createError != null) emit(state.copyWith(createError: null));
  }

  /// Deletes the open paper and opens the next one. Returns whether it worked and what is open now.
  Future<({bool ok, int? next})> deleteSelected() async {
    final id = state.selectedId;
    if (id == null) return (ok: false, next: null);
    emit(state.copyWith(deleting: true, saveError: null));
    try {
      await _api.papers.deletePaper(id);
      if (isClosed) return (ok: true, next: null);
      final index = state.papers.indexWhere((p) => p.id == id);
      final papers = [...state.papers]..removeWhere((p) => p.id == id);
      final visible = filterPapers(papers, state.filter);
      final pool = visible.isNotEmpty ? visible : papers;
      final next = pool.isEmpty ? null : pool[(index < 0 ? 0 : index).clamp(0, pool.length - 1)].id;
      _confirmed = null;
      emit(state.copyWith(deleting: false, papers: papers, selectedId: null, detail: null));
      if (next != null) unawaited(select(next));
      return (ok: true, next: next);
    } catch (e) {
      if (!isClosed) emit(state.copyWith(deleting: false, saveError: _message(e, t.papers.errors.deletePaper)));
      return (ok: false, next: id);
    }
  }

  // ---- Section edits ----

  Future<void> moveQuestion(int section, int index, int delta) async {
    final d = state.detail;
    final next = d == null ? null : moveItem(d.sections, section, index, delta);
    if (next != null) await _saveSections(next);
  }

  /// Takes a question out. Keep the result to put it back with [restoreQuestion].
  Future<RemovedQuestion?> removeQuestion(int section, int index) async {
    final d = state.detail;
    if (d == null || section >= d.sections.length || index >= d.sections[section].items.length) return null;
    final removed = RemovedQuestion(paperId: d.id, section: section, index: index, question: d.sections[section].items[index]);
    final next = removeItem(d.sections, section, index);
    if (next == null) return null;
    unawaited(_saveSections(next));
    return removed;
  }

  Future<void> restoreQuestion(RemovedQuestion removed) async {
    final d = state.detail;
    if (d == null || d.id != removed.paperId) return;
    final next = insertItem(d.sections, removed.section, removed.index, removed.question);
    if (next != null) await _saveSections(next, flash: {removed.question.ref});
  }

  /// Appends [questions] to a section, skipping any already in the paper. Returns how many were added.
  Future<int> addQuestions(int section, List<QuestionSummary> questions) async {
    final d = state.detail;
    if (d == null) return 0;
    final result = appendItems(d.sections, section, questions);
    if (result == null || result.added.isEmpty) return 0;
    unawaited(_saveSections(result.sections, flash: {for (final q in result.added) q.ref}));
    return result.added.length;
  }

  Future<void> renameSectionAt(int section, String name, String note) async {
    final d = state.detail;
    final next = d == null ? null : renameSection(d.sections, section, name, note);
    if (next != null) await _saveSections(next);
  }

  Future<void> _saveSections(List<PaperSection> sections, {Set<QuestionRef> flash = const {}}) async {
    final d = state.detail;
    if (d == null) return;
    final seq = ++_saveSeq;
    final optimistic = withSections(d, sections);
    emit(state.copyWith(detail: optimistic, papers: _withSummary(state.papers, optimistic), flash: flash, saveError: null));
    try {
      final saved = await _api.papers.updateSections(d.id, [for (final s in sections) s.toInput()]);
      if (isClosed) return;
      if (state.selectedId != d.id) {
        // The teacher has moved on to another paper; keep its card in the list right.
        emit(state.copyWith(papers: _withSummary(state.papers, saved)));
        return;
      }
      _confirmed = saved;
      // Only the latest save may replace what's on screen; an earlier answer would undo later edits.
      if (seq == _saveSeq) emit(state.copyWith(detail: saved, papers: _withSummary(state.papers, saved)));
    } catch (e) {
      if (isClosed) return;
      if (state.selectedId != d.id) {
        emit(state.copyWith(papers: _withSummary(state.papers, d)));
        return;
      }
      final message = _message(e, t.papers.errors.saveChange);
      if (seq != _saveSeq) {
        // A later save carries this change too; its answer decides what stays.
        emit(state.copyWith(saveError: message));
        return;
      }
      final back = _confirmed ?? d;
      emit(state.copyWith(detail: back, papers: _withSummary(state.papers, back), flash: const {}, saveError: message));
    }
  }

  void dismissSaveError() => emit(state.copyWith(saveError: null));

  // ---- Preview, Set B and Folio ----

  void toggleKey() => emit(state.copyWith(showKey: !state.showKey));

  void showSet({required bool b}) {
    if (b && state.detail?.hasSetB != true) return;
    emit(state.copyWith(showSetB: b));
  }

  /// Records that the paper has a Set B and shows it. The options are rotated here in the app;
  /// changing the numbers needs Folio, which says so.
  Future<void> makeSetB() async {
    final d = state.detail;
    if (d == null || d.hasSetB || state.makingSetB) return;
    emit(state.copyWith(makingSetB: true, saveError: null));
    try {
      final saved = await _api.papers.updatePaper(d.id, const PaperPatch(hasSetB: true));
      if (isClosed || state.selectedId != d.id) return;
      _confirmed = _confirmed?.copyWith(hasSetB: true, updatedAt: saved.updatedAt) ?? saved;
      final now = (state.detail ?? d).copyWith(hasSetB: true, updatedAt: saved.updatedAt);
      emit(state.copyWith(makingSetB: false, detail: now, papers: _withSummary(state.papers, now), showSetB: true, folioNote: FolioNote.setB));
    } catch (e) {
      if (!isClosed) emit(state.copyWith(makingSetB: false, saveError: _message(e, t.papers.errors.makeSetB)));
    }
  }

  /// Drafting a paper is Folio's job; until it is connected the page says so.
  void askFolioToDraft() => emit(state.copyWith(folioNote: FolioNote.draft));

  void dismissFolioNote() => emit(state.copyWith(folioNote: FolioNote.none));

  // ---- Download ----

  /// Makes the PDF of the set on show (with an answer-key page when the switch is on), saves it,
  /// then marks the paper ready. Returns the saved file's name, or null on failure.
  Future<String?> download() async {
    final d = state.detail;
    if (d == null || state.downloading) return null;
    _downloadedTimer?.cancel();
    emit(state.copyWith(downloading: true, downloaded: false, downloadError: null));
    final setB = state.showSetB && d.hasSetB;
    final String saved;
    try {
      saved = await _export(d, answerKey: state.showKey, setB: setB);
    } catch (_) {
      if (!isClosed) emit(state.copyWith(downloading: false, downloadError: t.papers.errors.pdf));
      return null;
    }
    if (isClosed) return saved;
    final wasReady = d.status == PaperStatus.ready;
    final ready = (state.detail ?? d).copyWith(status: PaperStatus.ready);
    emit(state.copyWith(downloading: false, downloaded: true, detail: ready, papers: _withSummary(state.papers, ready)));
    _downloadedTimer = Timer(const Duration(milliseconds: 1600), () {
      if (!isClosed) emit(state.copyWith(downloaded: false));
    });
    if (!wasReady) {
      try {
        final marked = await _api.papers.updatePaper(d.id, const PaperPatch(status: PaperStatus.ready));
        if (isClosed || state.selectedId != d.id) return saved;
        _confirmed = _confirmed?.copyWith(status: marked.status, updatedAt: marked.updatedAt) ?? marked;
        final now = (state.detail ?? ready).copyWith(status: marked.status, updatedAt: marked.updatedAt);
        emit(state.copyWith(detail: now, papers: _withSummary(state.papers, now)));
      } catch (_) {
        if (isClosed || state.selectedId != d.id) return saved;
        final back = (state.detail ?? d).copyWith(status: d.status);
        emit(state.copyWith(detail: back, papers: _withSummary(state.papers, back), saveError: t.papers.errors.markReady));
      }
    }
    return saved;
  }

  @override
  Future<void> close() {
    _downloadedTimer?.cancel();
    return super.close();
  }

  // ---- Helpers ----

  static List<PaperSummary> _withSummary(List<PaperSummary> papers, PaperSummary paper) => [for (final p in papers) p.id == paper.id ? summaryOf(paper) : p];

  /// [stem] is what failed ("Couldn't save that change."); then the server's reason, which is shown
  /// as it is, or the advice to check the connection.
  static String _message(Object e, String stem) {
    if (e is ApiException && e.statusCode != null && e.statusCode! < 500 && e.statusCode != 401) {
      final reason = e.message.trim();
      if (reason.isNotEmpty) {
        final sentence = '${reason[0].toUpperCase()}${reason.substring(1)}';
        final end = sentence.endsWith('.') ? sentence : '$sentence.';
        return '$stem $end';
      }
    }
    return '$stem ${t.papers.errors.checkConnection}';
  }
}
