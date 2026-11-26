import 'dart:collection';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../api/api.dart';
import 'papers_state.dart' show LoadStatus;

enum AddSource { banks, past }

const _keep = Object();

class AddQuestionsState {
  const AddQuestionsState({
    this.source = AddSource.banks,
    this.status = LoadStatus.loading,
    this.error,
    this.banks = const [],
    this.questions = const [],
    this.pastStatus = LoadStatus.loading,
    this.pastError,
    this.past,
    this.bankId,
    this.type,
    this.difficulty,
    this.query = '',
    this.assignmentId,
    this.picked = const {},
  });

  final AddSource source;

  /// Banks and every question in them.
  final LoadStatus status;
  final String? error;
  final List<Bank> banks;
  final List<QuestionSummary> questions;

  /// Past assignments, loaded the first time their tab opens.
  final LoadStatus pastStatus;
  final String? pastError;
  final List<PastAssignment>? past;

  /// Filters. Null means all.
  final int? bankId;
  final ItemType? type;
  final Difficulty? difficulty;
  final String query;
  final int? assignmentId;

  /// Chosen questions in the order they were picked.
  final Map<QuestionRef, QuestionSummary> picked;

  int get pickedMarks => picked.values.fold(0, (n, q) => n + q.points);

  AddQuestionsState copyWith({
    AddSource? source,
    LoadStatus? status,
    Object? error = _keep,
    List<Bank>? banks,
    List<QuestionSummary>? questions,
    LoadStatus? pastStatus,
    Object? pastError = _keep,
    Object? past = _keep,
    Object? bankId = _keep,
    Object? type = _keep,
    Object? difficulty = _keep,
    String? query,
    Object? assignmentId = _keep,
    Map<QuestionRef, QuestionSummary>? picked,
  }) => AddQuestionsState(
    source: source ?? this.source,
    status: status ?? this.status,
    error: identical(error, _keep) ? this.error : error as String?,
    banks: banks ?? this.banks,
    questions: questions ?? this.questions,
    pastStatus: pastStatus ?? this.pastStatus,
    pastError: identical(pastError, _keep) ? this.pastError : pastError as String?,
    past: identical(past, _keep) ? this.past : past as List<PastAssignment>?,
    bankId: identical(bankId, _keep) ? this.bankId : bankId as int?,
    type: identical(type, _keep) ? this.type : type as ItemType?,
    difficulty: identical(difficulty, _keep) ? this.difficulty : difficulty as Difficulty?,
    query: query ?? this.query,
    assignmentId: identical(assignmentId, _keep) ? this.assignmentId : assignmentId as int?,
    picked: picked ?? this.picked,
  );
}

bool _matches(String text, String query) => query.isEmpty || text.toLowerCase().contains(query.toLowerCase());

/// Everything a search can find in a question: a group's title, stimulus and parts too.
String _searchable(QuestionSummary q) => [q.text, q.title, q.stimulus, for (final c in q.children) c.text].join('\n');

/// Bank questions after the bank, type, difficulty and search filters.
List<QuestionSummary> filterBankQuestions(AddQuestionsState s) => [
  for (final q in s.questions)
    if ((s.bankId == null || q.bankId == s.bankId) &&
        (s.type == null || q.type == s.type) &&
        (s.difficulty == null || q.difficulty == s.difficulty) &&
        _matches(_searchable(q), s.query.trim()))
      q,
];

/// Past assignments after the assignment filter, each with its questions after the type,
/// difficulty and search filters. Assignments left with no questions are dropped.
List<({PastAssignment assignment, List<PastQuestion> questions})> filterPast(AddQuestionsState s) => [
  for (final a in s.past ?? const <PastAssignment>[])
    if (s.assignmentId == null || a.id == s.assignmentId)
      (
        assignment: a,
        questions: [
          for (final q in a.questions)
            if ((s.type == null || q.type == s.type) && (s.difficulty == null || q.difficulty == s.difficulty) && _matches(q.text, s.query.trim())) q,
        ],
      ),
].where((g) => g.questions.isNotEmpty).toList();

/// The add drawer: question banks and past assignments to pick from.
class AddQuestionsCubit extends Cubit<AddQuestionsState> {
  AddQuestionsCubit({TarkloApi? api}) : _api = api ?? TarkloApi.instance, super(const AddQuestionsState());

  final TarkloApi _api;

  /// The bank question behind each ref (group parts included), for picking from past assignments.
  Map<QuestionRef, QuestionSummary> _byRef = const {};

  QuestionSummary? source(PastQuestion q) => _byRef[q.sourceRef];

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading, error: null));
    try {
      final results = await Future.wait([_api.banks.listBanks(), _api.banks.listQuestions()]);
      if (isClosed) return;
      final questions = results[1] as List<QuestionSummary>;
      _byRef = {
        for (final q in questions) ...{q.ref: q, for (final c in q.children) c.ref: c},
      };
      emit(state.copyWith(status: LoadStatus.loaded, banks: results[0] as List<Bank>, questions: questions));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.error, error: "Couldn't load your question banks. Check your connection and try again."));
    }
  }

  Future<void> loadPast() async {
    emit(state.copyWith(pastStatus: LoadStatus.loading, pastError: null));
    try {
      final past = await _api.assignments.pastAssignments();
      if (!isClosed) emit(state.copyWith(pastStatus: LoadStatus.loaded, past: past));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(pastStatus: LoadStatus.error, pastError: "Couldn't load past assignments. Check your connection and try again."));
    }
  }

  void setSource(AddSource source) {
    if (source == state.source) return;
    emit(state.copyWith(source: source));
    if (source == AddSource.past && state.past == null && state.pastStatus != LoadStatus.error) loadPast();
  }

  void setBank(int? id) => emit(state.copyWith(bankId: id));
  void setType(ItemType? type) => emit(state.copyWith(type: type));
  void setDifficulty(Difficulty? d) => emit(state.copyWith(difficulty: d));
  void setQuery(String q) => emit(state.copyWith(query: q));
  void setAssignment(int? id) => emit(state.copyWith(assignmentId: id));

  void toggle(QuestionSummary q) {
    final picked = LinkedHashMap<QuestionRef, QuestionSummary>.of(state.picked);
    if (picked.remove(q.ref) == null) picked[q.ref] = q;
    emit(state.copyWith(picked: picked));
  }
}
