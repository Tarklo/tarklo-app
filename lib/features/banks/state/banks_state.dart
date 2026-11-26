import 'dart:math' as math;

import 'package:tarklo/api/api.dart';

import '../data/question_editor_api.dart';
import 'bank_logic.dart';

enum LoadStatus { loading, error, loaded }

const _unset = Object();

/// Everything the Question banks screen shows. Question lists are cached per bank.
class BanksState {
  const BanksState({
    this.status = LoadStatus.loading,
    this.error,
    this.banks = const [],
    this.selectedBankId,
    this.questions = const {},
    this.questionsLoading = const {},
    this.questionsError = const {},
    this.filter,
    this.sort = BankSort.newest,
    this.query = '',
    this.searchHits,
    this.selected = const {},
    this.openRef,
    this.flash = const {},
    this.fresh = const {},
    this.leaving = const {},
    this.details = const {},
    this.detailsLoading = const {},
    this.detailsFailed = const {},
    this.draftPapers,
    this.draftPapersFailed = false,
    this.actionError,
    this.freshBankId,
  });

  final LoadStatus status;

  /// Why the banks couldn't load.
  final String? error;

  /// Most recently updated first, as the server sends them; new banks go on top.
  final List<Bank> banks;
  final int? selectedBankId;
  final Map<int, List<QuestionSummary>> questions;
  final Set<int> questionsLoading;
  final Map<int, String> questionsError;

  /// The type tab; null is All.
  final QuestionType? filter;
  final BankSort sort;

  /// Normalised (trimmed, lower case).
  final String query;

  /// Server search hits per bank for [query]; null before the first answer.
  final Map<int, int>? searchHits;
  final Set<QuestionRef> selected;
  final QuestionRef? openRef;

  /// Cards that just changed and flash mint once.
  final Set<QuestionRef> flash;

  /// Made in this visit; they carry a "New" badge.
  final Set<QuestionRef> fresh;

  /// Cards animating out before they are removed.
  final Set<QuestionRef> leaving;

  /// Full questions fetched for their variables.
  final Map<QuestionRef, QuestionDraft> details;
  final Set<QuestionRef> detailsLoading;
  final Set<QuestionRef> detailsFailed;

  /// The teacher's draft papers for "Add to a paper"; null while loading.
  final List<PaperSummary>? draftPapers;
  final bool draftPapersFailed;

  /// An action that didn't go through and was rolled back. Shown inline in the detail pane.
  final String? actionError;

  /// The bank just created, which rises in with a cobalt halo.
  final int? freshBankId;

  Bank? get selectedBank {
    final id = selectedBankId;
    if (id == null) return null;
    for (final b in banks) {
      if (b.id == id) return b;
    }
    return null;
  }

  Bank? bankById(int id) {
    for (final b in banks) {
      if (b.id == id) return b;
    }
    return null;
  }

  List<QuestionSummary>? get selectedQuestions => selectedBankId == null ? null : questions[selectedBankId];

  bool get selectedLoading => selectedBankId != null && questionsLoading.contains(selectedBankId) && !questions.containsKey(selectedBankId);

  String? get selectedError => selectedBankId == null || questions.containsKey(selectedBankId) ? null : questionsError[selectedBankId];

  List<QuestionSummary> get visible => visibleQuestions(selectedQuestions ?? const [], type: filter, query: query, sort: sort);

  int get totalQuestions => banks.fold<int>(0, (n, b) => n + b.questionCount);

  /// How many questions in [bankId] match the search.
  int hitsFor(int bankId) {
    if (query.isEmpty) return 0;
    final cached = questions[bankId];
    final local = cached == null ? 0 : cached.where((q) => questionMatches(q, query)).length;
    return math.max(local, searchHits?[bankId] ?? 0);
  }

  List<Bank> get visibleBanks => query.isEmpty
      ? banks
      : [
          for (final b in banks)
            if (bankMatches(b, query) || hitsFor(b.id) > 0) b,
        ];

  BanksState copyWith({
    LoadStatus? status,
    Object? error = _unset,
    List<Bank>? banks,
    Object? selectedBankId = _unset,
    Map<int, List<QuestionSummary>>? questions,
    Set<int>? questionsLoading,
    Map<int, String>? questionsError,
    Object? filter = _unset,
    BankSort? sort,
    String? query,
    Object? searchHits = _unset,
    Set<QuestionRef>? selected,
    Object? openRef = _unset,
    Set<QuestionRef>? flash,
    Set<QuestionRef>? fresh,
    Set<QuestionRef>? leaving,
    Map<QuestionRef, QuestionDraft>? details,
    Set<QuestionRef>? detailsLoading,
    Set<QuestionRef>? detailsFailed,
    Object? draftPapers = _unset,
    bool? draftPapersFailed,
    Object? actionError = _unset,
    Object? freshBankId = _unset,
  }) => BanksState(
    status: status ?? this.status,
    error: identical(error, _unset) ? this.error : error as String?,
    banks: banks ?? this.banks,
    selectedBankId: identical(selectedBankId, _unset) ? this.selectedBankId : selectedBankId as int?,
    questions: questions ?? this.questions,
    questionsLoading: questionsLoading ?? this.questionsLoading,
    questionsError: questionsError ?? this.questionsError,
    filter: identical(filter, _unset) ? this.filter : filter as QuestionType?,
    sort: sort ?? this.sort,
    query: query ?? this.query,
    searchHits: identical(searchHits, _unset) ? this.searchHits : searchHits as Map<int, int>?,
    selected: selected ?? this.selected,
    openRef: identical(openRef, _unset) ? this.openRef : openRef as QuestionRef?,
    flash: flash ?? this.flash,
    fresh: fresh ?? this.fresh,
    leaving: leaving ?? this.leaving,
    details: details ?? this.details,
    detailsLoading: detailsLoading ?? this.detailsLoading,
    detailsFailed: detailsFailed ?? this.detailsFailed,
    draftPapers: identical(draftPapers, _unset) ? this.draftPapers : draftPapers as List<PaperSummary>?,
    draftPapersFailed: draftPapersFailed ?? this.draftPapersFailed,
    actionError: identical(actionError, _unset) ? this.actionError : actionError as String?,
    freshBankId: identical(freshBankId, _unset) ? this.freshBankId : freshBankId as int?,
  );
}

/// What "Add to a paper" did.
class AddToPaperResult {
  const AddToPaperResult({required this.added, required this.alreadyThere});

  final int added;
  final int alreadyThere;
}
