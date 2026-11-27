import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'bank_logic.dart';
import 'banks_state.dart';
import 'question_inputs.dart';

export 'bank_logic.dart';
export 'banks_state.dart';
export 'editor_kind.dart';
export 'question_inputs.dart';

const loadBanksError = "Couldn't load your question banks. Check your connection and try again.";
const loadQuestionsError = "Couldn't load the questions in this bank. Check your connection and try again.";

/// A removal waiting for its Undo toast to expire. [commit] calls the API; [restore] puts it back.
class _Pending {
  _Pending({required this.commit, required this.restore});

  final Future<void> Function() commit;
  final void Function() restore;
  Timer? timer;
}

/// Loads the teacher's banks and the chosen bank's questions, and runs every change on them.
/// Deletes are optimistic and only reach the server once the Undo window passes.
class BanksCubit extends Cubit<BanksState> {
  BanksCubit({
    TarkloApi? api,
    int? initialBankId,
    this.searchDebounce = const Duration(milliseconds: 250),
    this.undoWindow = const Duration(seconds: 6),
    this.flashFor = const Duration(milliseconds: 1600),
  }) : api = api ?? TarkloApi.instance,
       _initialBankId = initialBankId,
       super(const BanksState());

  final TarkloApi api;
  final Duration searchDebounce;
  final Duration undoWindow;
  final Duration flashFor;
  final int? _initialBankId;

  Timer? _searchTimer;
  _Pending? _pending;

  /// Questions removed but not yet deleted on the server; hidden from reloads.
  final Set<QuestionRef> _hidden = {};
  final Set<int> _hiddenBanks = {};
  final List<Timer> _timers = [];

  void _emit(BanksState s) {
    if (!isClosed) emit(s);
  }

  // ---------------------------------------------------------------- loading

  Future<void> load() async {
    _emit(state.copyWith(status: LoadStatus.loading, error: null));
    final List<Bank> banks;
    try {
      banks = [
        for (final b in await api.banks.listBanks())
          if (!_hiddenBanks.contains(b.id)) b,
      ];
    } catch (_) {
      _emit(state.copyWith(status: LoadStatus.error, error: loadBanksError));
      return;
    }
    final want = state.selectedBankId ?? _initialBankId;
    final selected = banks.any((b) => b.id == want) ? want : (banks.isEmpty ? null : banks.first.id);
    _emit(state.copyWith(status: LoadStatus.loaded, banks: banks, selectedBankId: selected));
    if (selected != null) unawaited(_loadQuestions(selected));
    unawaited(loadDraftPapers());
  }

  Future<void> _loadQuestions(int bankId, {bool silent = false}) async {
    if (!silent) {
      _emit(state.copyWith(questionsLoading: {...state.questionsLoading, bankId}, questionsError: {...state.questionsError}..remove(bankId)));
    }
    try {
      final loaded = await api.banks.listQuestions(bankId: bankId);
      final qs = [
        for (final q in loaded)
          if (!_hidden.contains(q.ref)) q,
      ];
      _emit(
        state.copyWith(
          questions: {...state.questions, bankId: qs},
          questionsLoading: {...state.questionsLoading}..remove(bankId),
          banks: [for (final b in state.banks) b.id == bankId ? recountBank(b, qs) : b],
        ),
      );
    } catch (_) {
      _emit(state.copyWith(questionsLoading: {...state.questionsLoading}..remove(bankId), questionsError: silent ? null : {...state.questionsError, bankId: loadQuestionsError}));
    }
  }

  void retryQuestions() {
    final id = state.selectedBankId;
    if (id != null) unawaited(_loadQuestions(id));
  }

  Future<void> loadDraftPapers() async {
    _emit(state.copyWith(draftPapers: null, draftPapersFailed: false));
    try {
      final papers = await api.papers.listPapers(status: PaperStatus.draft);
      _emit(state.copyWith(draftPapers: papers));
    } catch (_) {
      _emit(state.copyWith(draftPapersFailed: true));
    }
  }

  // ---------------------------------------------------------------- choosing and filtering

  void selectBank(int id) {
    if (state.selectedBankId == id || state.bankById(id) == null) return;
    _emit(state.copyWith(selectedBankId: id, selected: {}, openRef: null, actionError: null));
    unawaited(_loadQuestions(id, silent: state.questions.containsKey(id)));
  }

  void setFilter(ItemType? type) => _emit(state.copyWith(filter: type));

  void setSort(BankSort sort) => _emit(state.copyWith(sort: sort));

  void toggleSelect(QuestionRef ref) {
    final next = {...state.selected};
    if (!next.remove(ref)) next.add(ref);
    _emit(state.copyWith(selected: next));
  }

  void clearSelection() => _emit(state.copyWith(selected: {}));

  void dismissError() => _emit(state.copyWith(actionError: null));

  void toggleOpen(QuestionSummary q) {
    final open = state.openRef == q.ref ? null : q.ref;
    _emit(state.copyWith(openRef: open));
    if (open != null && q.hasVariables && !q.isGroup && !state.details.containsKey(q.ref)) unawaited(loadDetails(q.ref));
  }

  /// Fetches the whole question, for its variables.
  Future<void> loadDetails(QuestionRef ref) async {
    if (state.detailsLoading.contains(ref)) return;
    _emit(state.copyWith(detailsLoading: {...state.detailsLoading, ref}, detailsFailed: {...state.detailsFailed}..remove(ref)));
    try {
      final full = await api.questions.get(ref);
      _emit(state.copyWith(details: {...state.details, ref: full}, detailsLoading: {...state.detailsLoading}..remove(ref)));
    } catch (_) {
      _emit(state.copyWith(detailsLoading: {...state.detailsLoading}..remove(ref), detailsFailed: {...state.detailsFailed, ref}));
    }
  }

  /// Filters as the teacher types, then asks the server which banks hold matching questions.
  /// When the chosen bank has none but another does, that bank opens.
  void search(String raw) {
    final query = normaliseQuery(raw);
    if (query == state.query) return;
    _searchTimer?.cancel();
    _emit(state.copyWith(query: query, searchHits: query.isEmpty ? null : state.searchHits));
    if (query.isEmpty) return;
    _searchTimer = Timer(searchDebounce, () => _runSearch(query));
  }

  Future<void> _runSearch(String query) async {
    Map<int, int> hits;
    try {
      final found = await api.banks.listQuestions(q: query);
      hits = {};
      for (final q in found) {
        if (_hidden.contains(q.ref)) continue;
        hits[q.bankId] = (hits[q.bankId] ?? 0) + 1;
      }
    } catch (_) {
      hits = {};
    }
    if (state.query != query) return;
    _emit(state.copyWith(searchHits: hits));
    final current = state.selectedBankId;
    if (current != null && state.hitsFor(current) > 0) return;
    for (final b in state.banks) {
      if (state.hitsFor(b.id) > 0) {
        selectBank(b.id);
        return;
      }
    }
  }

  // ---------------------------------------------------------------- banks

  /// Returns an error to show under the form, or null when the bank was made.
  Future<String?> createBank({required String name, String subject = '', String grade = '', List<String> tags = const []}) async {
    try {
      final bank = await api.banks.createBank(name: name.trim(), subject: _orNull(subject), grade: _orNull(grade), tags: tags);
      _emit(
        state.copyWith(
          banks: [bank, ...state.banks],
          questions: {...state.questions, bank.id: const []},
          selectedBankId: bank.id,
          selected: {},
          openRef: null,
          filter: null,
          freshBankId: bank.id,
          actionError: null,
        ),
      );
      _later(const Duration(milliseconds: 1200), () {
        if (state.freshBankId == bank.id) _emit(state.copyWith(freshBankId: null));
      });
      return null;
    } on ApiException catch (e) {
      return e.message;
    } catch (_) {
      return "Couldn't save the bank. Check your connection and try again.";
    }
  }

  /// Returns an error to show under the form, or null when it saved.
  Future<String?> updateBank(int id, BankPatch patch) async {
    try {
      final saved = await api.banks.updateBank(id, patch);
      final cached = state.questions[id];
      final kept = cached == null ? saved : recountBank(saved, cached, updatedAt: saved.updatedAt);
      _emit(state.copyWith(banks: [for (final b in state.banks) b.id == id ? kept : b]));
      return null;
    } on ApiException catch (e) {
      return e.message;
    } catch (_) {
      return "Couldn't save the bank. Check your connection and try again.";
    }
  }

  /// Takes the bank off the list now and deletes it when the Undo window passes.
  Future<void> deleteBank(int id) async {
    final index = state.banks.indexWhere((b) => b.id == id);
    if (index < 0) return;
    _commitPrevious();
    final bank = state.banks[index];
    final wasSelected = state.selectedBankId == id;
    _hiddenBanks.add(id);
    final rest = [...state.banks]..removeAt(index);
    _emit(
      state.copyWith(
        banks: rest,
        selectedBankId: wasSelected ? (rest.isEmpty ? null : rest[index.clamp(0, rest.length - 1)].id) : state.selectedBankId,
        selected: wasSelected ? {} : state.selected,
        openRef: wasSelected ? null : state.openRef,
      ),
    );
    final next = state.selectedBankId;
    if (wasSelected && next != null) unawaited(_loadQuestions(next, silent: state.questions.containsKey(next)));

    void restore() {
      _hiddenBanks.remove(id);
      final banks = [...state.banks]..insert(index.clamp(0, state.banks.length), bank);
      _emit(state.copyWith(banks: banks, selectedBankId: wasSelected ? id : state.selectedBankId, selected: wasSelected ? {} : state.selected));
    }

    _arm(
      _Pending(
        restore: restore,
        commit: () async {
          try {
            await api.banks.deleteBank(id);
            _hiddenBanks.remove(id);
          } catch (_) {
            restore();
            _emit(state.copyWith(actionError: "Couldn't delete ${bank.name}. Check your connection and try again."));
          }
        },
      ),
    );
  }

  // ---------------------------------------------------------------- questions

  /// Takes the questions off the chosen bank (after [leave], while their cards animate out) and
  /// deletes them when the Undo window passes. The Undo is armed before this returns.
  Future<void> deleteQuestions(List<QuestionRef> refs, {Duration leave = Duration.zero}) async {
    final bankId = state.selectedBankId;
    if (bankId == null || refs.isEmpty) return;
    _commitPrevious();
    final set = refs.toSet();
    _hidden.addAll(set);
    _emit(state.copyWith(leaving: {...state.leaving, ...set}));

    var removed = <(int, QuestionSummary)>[];
    var applied = false, cancelled = false;

    void restore() {
      _hidden.removeAll(set);
      if (!applied) {
        cancelled = true;
        _emit(state.copyWith(leaving: {...state.leaving}..removeAll(set)));
        return;
      }
      final now = [...(state.questions[bankId] ?? const <QuestionSummary>[])];
      for (final (i, q) in removed) {
        now.insert(i.clamp(0, now.length), q);
      }
      _setBankQuestions(bankId, now, added: [for (final r in removed) r.$2]);
      _flash(set);
    }

    _arm(
      _Pending(
        restore: restore,
        commit: () async {
          try {
            if (refs.length == 1) {
              await api.questions.delete(refs.single);
            } else {
              await api.banks.deleteQuestions(refs);
            }
            _hidden.removeAll(set);
          } catch (_) {
            restore();
            _emit(state.copyWith(actionError: "Couldn't delete ${refs.length == 1 ? 'the question' : 'the questions'}. Check your connection and try again."));
          }
        },
      ),
    );

    if (leave > Duration.zero) await Future<void>.delayed(leave);
    if (cancelled || isClosed) return;
    final before = state.questions[bankId] ?? const <QuestionSummary>[];
    removed = [
      for (var i = 0; i < before.length; i++)
        if (set.contains(before[i].ref)) (i, before[i]),
    ];
    applied = true;
    _setBankQuestions(
      bankId,
      [
        for (final q in before)
          if (!set.contains(q.ref)) q,
      ],
      removed: [for (final r in removed) r.$2],
    );
    _emit(state.copyWith(leaving: {...state.leaving}..removeAll(set), selected: {...state.selected}..removeAll(set), openRef: set.contains(state.openRef) ? null : state.openRef));
  }

  /// Moves questions from the chosen bank to [toBankId]. Returns false (and shows an inline
  /// error) when the server refused, after putting them back.
  Future<bool> moveQuestions(List<QuestionRef> refs, int toBankId) async {
    final fromId = state.selectedBankId;
    final to = state.bankById(toBankId);
    if (fromId == null || to == null || fromId == toBankId || refs.isEmpty) return false;
    _commitPrevious();
    final set = refs.toSet();
    final fromBefore = state.questions[fromId] ?? const <QuestionSummary>[];
    final toBefore = state.questions[toBankId];
    final banksBefore = state.banks;
    final moving = [
      for (final q in fromBefore)
        if (set.contains(q.ref)) q,
    ];
    _setBankQuestions(fromId, [
      for (final q in fromBefore)
        if (!set.contains(q.ref)) q,
    ], removed: moving);
    final arrived = [for (final q in moving) inBank(q, to)];
    if (toBefore != null) {
      _setBankQuestions(toBankId, [...arrived, ...toBefore], added: arrived);
    } else {
      _emit(
        state.copyWith(
          banks: [for (final b in state.banks) b.id == toBankId ? adjustBank(b, added: arrived, updatedAt: DateTime.now()) : b],
        ),
      );
    }
    _emit(state.copyWith(selected: {...state.selected}..removeAll(set), openRef: set.contains(state.openRef) ? null : state.openRef));
    try {
      await api.banks.moveQuestions(refs, toBankId: toBankId);
      unawaited(_reconcileBank(fromId));
      unawaited(_reconcileBank(toBankId));
      return true;
    } catch (_) {
      final questions = {...state.questions, fromId: fromBefore};
      if (toBefore != null) questions[toBankId] = toBefore;
      _emit(
        state.copyWith(
          questions: questions,
          banks: banksBefore,
          actionError: "Couldn't move ${refs.length == 1 ? 'the question' : 'the questions'}. Check your connection and try again.",
        ),
      );
      return false;
    }
  }

  /// Appends the questions to the last section of [paper]. Questions already on the paper are skipped.
  /// Returns null (and shows an inline error) when it didn't go through.
  Future<AddToPaperResult?> addToPaper(List<QuestionRef> refs, PaperSummary paper) async {
    if (refs.isEmpty) return null;
    try {
      final detail = await api.papers.getPaper(paper.id);
      final onPaper = {
        for (final s in detail.sections)
          for (final item in s.items) item.ref,
      };
      final toAdd = [
        for (final ref in refs)
          if (!onPaper.contains(ref)) ref,
      ];
      if (toAdd.isNotEmpty) {
        final sections = [for (final s in detail.sections) s.toInput()];
        if (sections.isEmpty) {
          sections.add(SectionInput(name: 'Section A', items: toAdd));
        } else {
          final last = sections.removeLast();
          sections.add(SectionInput(name: last.name, note: last.note, items: [...last.items, ...toAdd]));
        }
        await api.papers.updateSections(paper.id, sections);
      }
      _emit(state.copyWith(selected: {...state.selected}..removeAll(refs)));
      return AddToPaperResult(added: toAdd.length, alreadyThere: refs.length - toAdd.length);
    } catch (_) {
      _emit(state.copyWith(actionError: "Couldn't add to ${paper.title}. Check your connection and try again."));
      return null;
    }
  }

  /// A question saved in the editor: put it in its bank's list and flash it.
  void upsertQuestion(QuestionSummary q, {required bool created}) {
    final list = state.questions[q.bankId];
    final bank = state.bankById(q.bankId);
    if (bank == null) return;
    QuestionSummary? old;
    final next = <QuestionSummary>[];
    if (list != null) {
      for (final item in list) {
        if (item.ref == q.ref) {
          old = item;
          next.add(q);
        } else {
          next.add(item);
        }
      }
      if (old == null) next.insert(0, q);
      _setBankQuestions(q.bankId, next, added: [q], removed: [?old]);
    } else {
      _emit(
        state.copyWith(
          banks: [
            for (final b in state.banks) b.id == q.bankId ? adjustBank(b, added: [q], updatedAt: DateTime.now()) : b,
          ],
        ),
      );
    }
    final details = {...state.details}..remove(q.ref);
    _emit(state.copyWith(details: details, fresh: created ? {...state.fresh, q.ref} : state.fresh));
    _flash({q.ref});
  }

  /// Copies a question into the same bank; a group is copied with its parts. Returns false (with
  /// an inline error) when it failed.
  Future<bool> duplicate(QuestionSummary q) async {
    final bank = state.bankById(q.bankId);
    if (bank == null) return false;
    try {
      if (q.isGroup) {
        final made = await api.banks.createGroup(q.bankId, NewGroupInput(title: q.title, stimulus: q.stimulus, difficulty: q.difficulty, tags: q.tags));
        for (final part in [...q.children]..sort((a, b) => a.position.compareTo(b.position))) {
          final full = await api.questions.get(part.ref);
          await api.questions.create(q.bankId, copyInput(full, groupId: made.id));
        }
        final group = await api.banks.getGroup(made.id);
        upsertQuestion(groupSummary(group, bankName: bank.name), created: true);
      } else {
        final full = await api.questions.get(q.ref);
        final made = await api.questions.create(q.bankId, copyInput(full));
        upsertQuestion(summaryOf(made, bankName: bank.name), created: true);
      }
      return true;
    } catch (_) {
      _emit(state.copyWith(actionError: "Couldn't duplicate the question. Check your connection and try again."));
      return false;
    }
  }

  /// Makes a four-choice MCQ from an ordering question, in the same bank. Returns the new MCQ's
  /// ref (for Undo), or null with an inline error.
  Future<QuestionRef?> convertToMcq(QuestionSummary q) async {
    final bank = state.bankById(q.bankId);
    final input = orderingToMcq(q);
    if (bank == null || input == null) return null;
    try {
      final made = await api.questions.createMcq(q.bankId, input);
      upsertQuestion(summaryOf(made, bankName: bank.name), created: true);
      return made.ref;
    } on ApiException catch (e) {
      _emit(state.copyWith(actionError: "Couldn't make the MCQ: ${e.message}"));
      return null;
    } catch (_) {
      _emit(state.copyWith(actionError: "Couldn't make the MCQ. Check your connection and try again."));
      return null;
    }
  }

  /// Undoes something just made (a converted MCQ): takes it off the list and deletes it.
  Future<void> removeMade(QuestionRef ref, int bankId) async {
    final before = state.questions[bankId];
    final index = before?.indexWhere((q) => q.ref == ref) ?? -1;
    final removed = index < 0 ? null : before![index];
    if (before != null && removed != null) {
      _setBankQuestions(bankId, [...before]..removeAt(index), removed: [removed]);
      _emit(state.copyWith(selected: {...state.selected}..remove(ref), openRef: state.openRef == ref ? null : state.openRef));
    }
    try {
      await api.questions.delete(ref);
    } catch (_) {
      if (removed != null) {
        final now = [...(state.questions[bankId] ?? const <QuestionSummary>[])]..insert(index.clamp(0, state.questions[bankId]?.length ?? 0), removed);
        _setBankQuestions(bankId, now, added: [removed]);
      }
      _emit(state.copyWith(actionError: "Couldn't remove the MCQ. Check your connection and try again."));
    }
  }

  /// A part taken out of its group stands on its own in the bank again.
  void partReleased(QuestionSummary part) => upsertQuestion(withoutGroup(part), created: false);

  /// Reloads the chosen bank's list quietly (after a group changed on the server).
  Future<void> refreshSelected() async {
    final id = state.selectedBankId;
    if (id != null) await _loadQuestions(id, silent: true);
  }

  // ---------------------------------------------------------------- undo

  /// Puts back what the last delete took away.
  void undo() {
    final p = _pending;
    if (p == null) return;
    _pending = null;
    p.timer?.cancel();
    p.restore();
  }

  /// Sends a waiting delete to the server now (another toast replaced its Undo).
  Future<void> flushPending() async {
    final p = _pending;
    if (p == null) return;
    _pending = null;
    p.timer?.cancel();
    await p.commit();
  }

  /// The previous delete's Undo toast is being replaced: send it now.
  void _commitPrevious() {
    final p = _pending;
    if (p == null) return;
    _pending = null;
    p.timer?.cancel();
    unawaited(p.commit());
  }

  void _arm(_Pending p) {
    _pending = p;
    p.timer = Timer(undoWindow, () {
      if (_pending == p) unawaited(flushPending());
    });
  }

  // ---------------------------------------------------------------- helpers

  void _setBankQuestions(int bankId, List<QuestionSummary> qs, {List<QuestionSummary> added = const [], List<QuestionSummary> removed = const []}) {
    final now = DateTime.now();
    _emit(
      state.copyWith(
        questions: {...state.questions, bankId: qs},
        banks: [for (final b in state.banks) b.id == bankId ? recountBank(b, qs, updatedAt: added.isEmpty && removed.isEmpty ? null : now) : b],
      ),
    );
  }

  Future<void> _reconcileBank(int id) async {
    try {
      final fresh = await api.banks.getBank(id);
      final cached = state.questions[id];
      _emit(state.copyWith(banks: [for (final b in state.banks) b.id == id ? (cached == null ? fresh : recountBank(fresh, cached, updatedAt: fresh.updatedAt)) : b]));
    } catch (_) {
      // The optimistic counts stand until the next load.
    }
  }

  void _flash(Set<QuestionRef> refs) {
    _emit(state.copyWith(flash: {...state.flash, ...refs}));
    _later(flashFor, () => _emit(state.copyWith(flash: {...state.flash}..removeAll(refs))));
  }

  void _later(Duration d, void Function() run) {
    late final Timer t;
    t = Timer(d, () {
      _timers.remove(t);
      if (!isClosed) run();
    });
    _timers.add(t);
  }

  static String? _orNull(String s) => s.trim().isEmpty ? null : s.trim();

  @override
  Future<void> close() async {
    _searchTimer?.cancel();
    for (final t in _timers) {
      t.cancel();
    }
    // Leaving the screen ends the Undo window: send the waiting delete.
    final p = _pending;
    _pending = null;
    p?.timer?.cancel();
    if (p != null) unawaited(p.commit());
    return super.close();
  }
}
