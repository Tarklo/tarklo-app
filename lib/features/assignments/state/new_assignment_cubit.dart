import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'assignment_draft.dart';
import 'new_assignment_state.dart';

const _classesFailed = "Couldn't load your classes. Check your connection and try again.";
const _papersFailed = "Couldn't load your papers. Check your connection and try again.";
const _paperFailed = "Couldn't load that paper. Check your connection and try again.";
const _banksFailed = "Couldn't load your question banks. Check your connection and try again.";
const _questionsFailed = "Couldn't load questions. Check your connection and try again.";
const _pastFailed = "Couldn't load past assignments. Check your connection and try again.";
const _assignFailed = "Couldn't assign it. Check your connection and try again.";
const _draftFailed = "Couldn't save the draft. Check your connection and try again.";
const _paperSaveFailed = "Couldn't save it to Papers. Check your connection and try again.";

/// Holds one "New assignment" flow across its routed steps: the draft, the question
/// sources, validation, and Assign / Save as draft.
class NewAssignmentCubit extends Cubit<NewAssignmentState> {
  NewAssignmentCubit({TarkloApi? api, DateTime Function()? clock, this.searchDelay = const Duration(milliseconds: 250)})
    : _api = api ?? TarkloApi.instance,
      _clock = clock ?? DateTime.now,
      super(NewAssignmentState(draft: AssignmentDraft.fresh((clock ?? DateTime.now)())));

  final TarkloApi _api;
  final DateTime Function() _clock;
  final Duration searchDelay;

  final Map<int, PaperDetail> _paperCache = {};
  int _paperReq = 0, _bankReq = 0;
  Timer? _searchTimer;

  /// A draft left unfinished earlier this session ("Your draft is kept").
  static AssignmentDraft? _parked;

  @visibleForTesting
  static AssignmentDraft? get parked => _parked;

  @visibleForTesting
  static void clearParked() => _parked = null;

  DateTime now() => _clock();

  // ---------------------------------------------------------------------------
  // Start
  // ---------------------------------------------------------------------------

  /// Ticks [classId], loads [paperId]'s questions and title, and loads the classes.
  Future<void> start({int? classId, int? paperId}) async {
    var draft = state.draft;
    var restored = false;
    final parked = _parked;
    if (parked != null && paperId == null && (classId == null || parked.classIds.contains(classId))) {
      draft = parked;
      restored = true;
      _parked = null;
    }
    if (classId != null && !draft.classIds.contains(classId)) draft = draft.copyWith(classIds: [...draft.classIds, classId]);
    emit(state.copyWith(draft: draft, restoredDraft: restored, booting: true));
    await Future.wait([loadClasses(), if (paperId != null) _preloadPaper(paperId)]);
    if (!isClosed) emit(state.copyWith(booting: false));
  }

  /// A fresh flow after this one was assigned (someone went back from the Assigned step).
  Future<void> restart({int? classId, int? paperId}) {
    emit(NewAssignmentState(draft: AssignmentDraft.fresh(now()), classes: state.classes, papers: state.papers, banks: state.banks, past: state.past));
    return start(classId: classId, paperId: paperId);
  }

  /// "Set another": same classes, everything else fresh.
  void startAnother() {
    emit(
      NewAssignmentState(
        draft: AssignmentDraft.fresh(now(), classIds: state.draft.classIds),
        booting: false,
        classes: state.classes,
        papers: state.papers,
        banks: state.banks,
        bankQuestions: state.bankQuestions,
        bankFilter: state.bankFilter,
        typeFilter: state.typeFilter,
        past: state.past,
        pastId: state.pastId,
      ),
    );
    loadClasses();
  }

  /// The route's `?class=` changed while the flow was open.
  void tickClass(int classId) {
    if (state.draft.classIds.contains(classId)) return;
    toggleClass(classId);
  }

  /// The route's `?paper=` changed while the flow was open.
  Future<void> usePaperFromRoute(int paperId) => _preloadPaper(paperId);

  Future<void> _preloadPaper(int paperId) async {
    emit(state.copyWith(source: QuestionSource.paper));
    await openPaper(paperId, addAll: true);
  }

  // ---------------------------------------------------------------------------
  // Step 1: classes
  // ---------------------------------------------------------------------------

  Future<void> loadClasses() async {
    final before = state.classes.data;
    emit(state.copyWith(classes: Loadable.loading(before)));
    try {
      final list = await _api.classes.listClasses();
      if (isClosed) return;
      final known = {for (final c in list) c.id};
      emit(
        state.copyWith(
          classes: Loadable.loaded(list),
          draft: state.draft.copyWith(classIds: state.draft.classIds.where(known.contains).toList()),
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(classes: before != null ? Loadable.loaded(before) : const Loadable.failed(_classesFailed)));
    }
  }

  void toggleClass(int id) {
    final ids = [...state.draft.classIds];
    ids.contains(id) ? ids.remove(id) : ids.add(id);
    emit(
      state.copyWith(
        draft: state.draft.copyWith(classIds: ids),
        errors: state.errors.copyWith(classes: false),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Step 2: questions
  // ---------------------------------------------------------------------------

  void setSource(QuestionSource source) {
    if (source == state.source) return;
    emit(state.copyWith(source: source));
    ensureSourceLoaded();
  }

  /// Loads whatever the current source tab needs, the first time it is shown.
  void ensureSourceLoaded() {
    switch (state.source) {
      case QuestionSource.paper:
        if (state.papers.isIdle) loadPapers();
      case QuestionSource.bank:
        if (state.banks.isIdle) loadBanks();
        if (state.bankQuestions.isIdle) loadBankQuestions();
      case QuestionSource.past:
        if (state.past.isIdle) loadPast();
    }
  }

  Future<void> loadPapers() async {
    emit(state.copyWith(papers: Loadable.loading(state.papers.data)));
    try {
      final list = await _api.papers.listPapers();
      if (!isClosed) emit(state.copyWith(papers: Loadable.loaded(list)));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(papers: const Loadable.failed(_papersFailed)));
    }
  }

  /// Shows a paper's questions. With [addAll] it also adds them all; returns how many were added
  /// (null when nothing was added because the paper didn't load).
  Future<int?> openPaper(int id, {bool addAll = false}) async {
    final req = ++_paperReq;
    var paper = _paperCache[id];
    emit(state.copyWith(openPaperId: id, openPaper: paper != null ? Loadable.loaded(paper) : const Loadable.loading()));
    if (paper == null) {
      try {
        paper = await _api.papers.getPaper(id);
        _paperCache[id] = paper;
      } catch (_) {
        if (!isClosed && req == _paperReq) emit(state.copyWith(openPaper: const Loadable.failed(_paperFailed)));
        return null;
      }
      if (isClosed || req != _paperReq) return null;
      emit(state.copyWith(openPaper: Loadable.loaded(paper)));
    }
    return addAll ? addPaper(paper) : null;
  }

  /// "Use this paper" on the paper list: adds all its questions without opening it.
  /// Returns how many were added; throws when the paper can't be loaded.
  Future<int> usePaper(int id) async {
    final paper = _paperCache[id] ?? await _api.papers.getPaper(id);
    _paperCache[id] = paper;
    if (isClosed) return 0;
    return addPaper(paper);
  }

  void closePaper() {
    _paperReq++;
    emit(state.copyWith(openPaperId: null, openPaper: const Loadable.idle()));
    ensureSourceLoaded();
  }

  /// Adds every question of [paper] that isn't in yet, and takes its title (and instructions)
  /// while those are still empty. Returns how many were added.
  int addPaper(PaperDetail paper) {
    final d = state.draft;
    var list = d.questions;
    var added = 0;
    for (final s in paper.sections) {
      for (final q in s.items) {
        final next = withPicked(list, PickedQuestion.fromSummary(q));
        if (next == null) continue;
        list = next;
        added++;
      }
    }
    emit(
      state.copyWith(
        draft: d.copyWith(
          questions: list,
          sourcePaperId: paper.id,
          title: d.title.trim().isEmpty ? paper.title : null,
          instructions: d.instructions.trim().isEmpty && paper.instructions.trim().isNotEmpty ? paper.instructions.trim() : null,
        ),
        errors: state.errors.copyWith(questions: false),
      ),
    );
    return added;
  }

  /// Ticks or unticks [q]. Ticking a group takes the place of any of its parts picked on their
  /// own; a part of a picked group can't be ticked by itself.
  void toggleQuestion(PickedQuestion q) {
    if (state.draft.contains(q.ref)) {
      removeQuestion(q.ref);
      return;
    }
    final next = withPicked(state.draft.questions, q);
    if (next == null) return;
    emit(
      state.copyWith(
        draft: state.draft.copyWith(questions: next),
        errors: state.errors.copyWith(questions: false),
      ),
    );
  }

  void removeQuestion(QuestionRef ref) {
    final left = state.draft.questions.where((q) => q.ref != ref).toList();
    emit(
      state.copyWith(
        draft: state.draft.copyWith(questions: left, sourcePaperId: left.isEmpty ? null : state.draft.sourcePaperId),
      ),
    );
  }

  /// Moves the question at [from] so it ends up at [to] (both in the list as it is now).
  void moveQuestion(int from, int to) {
    final list = [...state.draft.questions];
    if (from < 0 || from >= list.length) return;
    final q = list.removeAt(from);
    list.insert(to.clamp(0, list.length), q);
    emit(state.copyWith(draft: state.draft.copyWith(questions: list)));
  }

  void setPoints(QuestionRef ref, int points) {
    final value = points.clamp(1, 99);
    emit(state.copyWith(draft: state.draft.copyWith(questions: [for (final q in state.draft.questions) q.ref == ref ? q.withPoints(value) : q])));
  }

  Future<void> loadBanks() async {
    emit(state.copyWith(banks: Loadable.loading(state.banks.data)));
    try {
      final list = await _api.banks.listBanks();
      if (!isClosed) emit(state.copyWith(banks: Loadable.loaded(list)));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(banks: const Loadable.failed(_banksFailed)));
    }
  }

  void setBankFilter(int? bankId) {
    if (bankId == state.bankFilter) return;
    emit(state.copyWith(bankFilter: bankId));
    loadBankQuestions();
  }

  void setTypeFilter(ItemType? type) {
    if (type == state.typeFilter) return;
    emit(state.copyWith(typeFilter: type));
    loadBankQuestions();
  }

  /// One search box for banks (server search, debounced) and past assignments (filtered here).
  void setSearch(String query) {
    if (query == state.search) return;
    emit(state.copyWith(search: query));
    _searchTimer?.cancel();
    if (!state.bankQuestions.isIdle) _searchTimer = Timer(searchDelay, loadBankQuestions);
  }

  Future<void> loadBankQuestions() async {
    _searchTimer?.cancel();
    final req = ++_bankReq;
    emit(state.copyWith(bankQuestions: Loadable.loading(state.bankQuestions.data)));
    final q = state.search.trim();
    try {
      final list = await _api.banks.listQuestions(bankId: state.bankFilter, type: state.typeFilter, q: q.isEmpty ? null : q);
      if (!isClosed && req == _bankReq) emit(state.copyWith(bankQuestions: Loadable.loaded(list)));
    } catch (_) {
      if (!isClosed && req == _bankReq) emit(state.copyWith(bankQuestions: const Loadable.failed(_questionsFailed)));
    }
  }

  Future<void> loadPast() async {
    emit(state.copyWith(past: Loadable.loading(state.past.data)));
    try {
      final list = await _api.assignments.pastAssignments();
      if (isClosed) return;
      final keep = list.any((p) => p.id == state.pastId);
      emit(state.copyWith(past: Loadable.loaded(list), pastId: keep ? state.pastId : (list.isEmpty ? null : list.first.id)));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(past: const Loadable.failed(_pastFailed)));
    }
  }

  void selectPast(int id) => emit(state.copyWith(pastId: id));

  // ---------------------------------------------------------------------------
  // Step 3: settings
  // ---------------------------------------------------------------------------

  void setTitle(String value) => emit(
    state.copyWith(
      draft: state.draft.copyWith(title: value),
      errors: state.errors.copyWith(title: null),
    ),
  );

  void setInstructions(String value) => emit(state.copyWith(draft: state.draft.copyWith(instructions: value)));

  void pickDuePreset(DuePreset preset) {
    if (preset == DuePreset.custom) return;
    emit(
      state.copyWith(
        draft: state.draft.copyWith(dueDay: presetDay(preset, now()), duePreset: preset),
        errors: state.errors.copyWith(due: null, late: null),
      ),
    );
  }

  void pickDueDate(DateTime day) {
    final d = DateTime(day.year, day.month, day.day);
    emit(
      state.copyWith(
        draft: state.draft.copyWith(dueDay: d, duePreset: presetFor(d, now())),
        errors: state.errors.copyWith(due: null, late: null),
      ),
    );
  }

  void setDueTime(DueTime time) => emit(
    state.copyWith(
      draft: state.draft.copyWith(dueTime: time),
      errors: state.errors.copyWith(due: null),
    ),
  );

  void setOptions({bool? allowLate, bool? shuffle, bool? piloHints, bool? showAnswers}) => emit(
    state.copyWith(
      draft: state.draft.copyWith(allowLate: allowLate, shuffle: shuffle, piloHints: piloHints, showAnswers: showAnswers),
      errors: allowLate == false ? state.errors.copyWith(late: null) : null,
    ),
  );

  /// Practice, worksheet, test…; a test starts with Pilo's hints off.
  void setKind(AssignmentKind kind) {
    if (kind == state.draft.kind) return;
    emit(
      state.copyWith(
        draft: state.draft.copyWith(kind: kind, piloHints: kind == AssignmentKind.test ? false : null),
      ),
    );
  }

  /// The last day late work is accepted; null = any time.
  void setLateUntil(DateTime? day) => emit(
    state.copyWith(
      draft: state.draft.copyWith(lateUntilDay: day == null ? null : DateTime(day.year, day.month, day.day)),
      errors: state.errors.copyWith(late: null),
    ),
  );

  // ---------------------------------------------------------------------------
  // Validation and submit
  // ---------------------------------------------------------------------------

  /// Shows [step]'s inline errors; true when the step is complete.
  bool validate(AssignStep step) {
    final d = state.draft;
    var e = state.errors;
    bool ok;
    switch (step) {
      case AssignStep.classes:
        ok = d.classIds.isNotEmpty;
        e = e.copyWith(classes: !ok);
      case AssignStep.questions:
        ok = d.questions.isNotEmpty;
        e = e.copyWith(questions: !ok);
      case AssignStep.settings:
        final t = titleError(d), due = dueError(d, now()), late = lateError(d);
        ok = t == null && due == null && late == null;
        e = e.copyWith(title: t, due: due, late: late);
      case AssignStep.review || AssignStep.assigned:
        ok = true;
    }
    emit(state.copyWith(errors: ok ? e : e.copyWith(shake: e.shake + 1)));
    return ok;
  }

  /// Validates every step before [target]; returns the first that isn't complete, or null.
  AssignStep? validateBefore(AssignStep target) {
    for (final s in AssignStep.flow) {
      if (s.index >= target.index) break;
      if (!validate(s)) return s;
    }
    return null;
  }

  /// Assigns to every picked class. Returns the step to show when something is missing;
  /// otherwise null, with [NewAssignmentState.result] set on success or an inline error.
  Future<AssignStep?> assign() async {
    if (state.busy) return null;
    final failing = validateBefore(AssignStep.review);
    if (failing != null) return failing;
    emit(state.copyWith(assignStatus: SubmitStatus.busy, submitError: null));
    try {
      final created = await _api.assignments.createAssignments(state.draft.toInput(assign: true));
      if (isClosed) return null;
      _parked = null;
      emit(state.copyWith(assignStatus: SubmitStatus.success, result: created));
    } catch (e) {
      if (!isClosed) emit(state.copyWith(assignStatus: SubmitStatus.idle, submitError: _reason(e, _assignFailed)));
    }
    return null;
  }

  /// Saves a draft copy per class (needs classes, questions and a title; the due date is optional).
  Future<AssignStep?> saveDraft() async {
    if (state.busy) return null;
    if (!validate(AssignStep.classes)) return AssignStep.classes;
    if (!validate(AssignStep.questions)) return AssignStep.questions;
    final t = titleError(state.draft);
    if (t != null) {
      emit(
        state.copyWith(
          errors: state.errors.copyWith(title: t, shake: state.errors.shake + 1),
        ),
      );
      return AssignStep.settings;
    }
    emit(state.copyWith(draftStatus: SubmitStatus.busy, submitError: null));
    final d = state.draft;
    try {
      final created = await _api.assignments.createAssignments(d.copyWith(dueDay: dueError(d, now()) == null ? d.dueDay : null).toInput(assign: false));
      if (isClosed) return null;
      _parked = null;
      emit(state.copyWith(draftStatus: SubmitStatus.success, result: created));
    } catch (e) {
      if (!isClosed) emit(state.copyWith(draftStatus: SubmitStatus.idle, submitError: _reason(e, _draftFailed)));
    }
    return null;
  }

  /// "Also save as a paper": objective questions, short answers and long answers in sections
  /// A, B and C (empty ones left out).
  Future<void> saveAsPaper() async {
    if (state.paperSave != SubmitStatus.idle) return;
    emit(state.copyWith(paperSave: SubmitStatus.busy, paperSaveError: null));
    final d = state.draft;
    final first = state.pickedClasses.isEmpty ? null : state.pickedClasses.first;
    final notes = d.instructions.trim();
    try {
      await _api.papers.createPaper(
        NewPaperInput(
          title: d.title.trim(),
          classLabel: joinNames(state.pickedClassNames),
          subject: first == null || first.subject.isEmpty ? null : first.subject,
          targetMarks: d.totalMarks,
          instructions: notes.isEmpty ? null : notes,
          sections: paperSections(d.questions),
        ),
      );
      if (!isClosed) emit(state.copyWith(paperSave: SubmitStatus.success));
    } catch (e) {
      if (!isClosed) emit(state.copyWith(paperSave: SubmitStatus.idle, paperSaveError: _reason(e, _paperSaveFailed)));
    }
  }

  /// Server validation messages are shown as they are; anything else gets the step's own line.
  static String _reason(Object e, String fallback) {
    if (e is ApiException && e.statusCode != null && e.statusCode! >= 400 && e.statusCode! < 500 && e.message.trim().isNotEmpty) return e.message;
    return fallback;
  }

  @override
  Future<void> close() {
    _searchTimer?.cancel();
    final s = state;
    final finished = s.assignStatus == SubmitStatus.success || s.draftStatus == SubmitStatus.success;
    if (!finished && !s.draft.isEmpty) _parked = s.draft;
    return super.close();
  }
}
