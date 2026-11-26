import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'answer_logic.dart';
import 'classes_logic.dart';
import 'load_status.dart';

/// The teacher's unsaved mark for one answer.
class AnswerDraft {
  const AnswerDraft({this.score, this.criteria = const {}, this.feedback = '', this.scoreTouched = false});

  /// What the server has; an unmarked answer with an auto-marked part starts from that part.
  factory AnswerDraft.of(MarkingAnswer a) => AnswerDraft(score: startingScore(a), criteria: a.criteriaMet.toSet(), feedback: a.feedback, scoreTouched: a.score != null);

  final double? score;
  final Set<int> criteria;
  final String feedback;

  /// Once the stepper is used, ticking points no longer moves the mark.
  final bool scoreTouched;

  AnswerDraft copyWith({double? score, Set<int>? criteria, String? feedback, bool? scoreTouched}) =>
      AnswerDraft(score: score ?? this.score, criteria: criteria ?? this.criteria, feedback: feedback ?? this.feedback, scoreTouched: scoreTouched ?? this.scoreTouched);

  /// Differs from what the server has.
  bool differsFrom(MarkingAnswer a) {
    if (score != a.score || feedback.trim() != a.feedback.trim()) return true;
    final met = a.criteriaMet.toSet();
    return met.length != criteria.length || !met.containsAll(criteria);
  }
}

enum SaveStatus { idle, saving, saved }

class MarkingState {
  const MarkingState({
    this.status = LoadStatus.loading,
    this.error,
    this.questions = const [],
    this.answers = const [],
    this.selectedQuestionId,
    this.drafts = const {},
    this.saving = const {},
    this.saveErrors = const {},
    this.savedCount = 0,
  });

  final LoadStatus status;
  final String? error;

  /// By position.
  final List<MarkingQuestion> questions;

  /// Every handed-in answer: unmarked first, then by roll number.
  final List<MarkingAnswer> answers;
  final int? selectedQuestionId;
  final Map<int, AnswerDraft> drafts;
  final Map<int, SaveStatus> saving;
  final Map<int, String> saveErrors;

  /// Marks saved since the drawer opened.
  final int savedCount;

  MarkingQuestion? get selected {
    for (final q in questions) {
      if (q.questionId == selectedQuestionId) return q;
    }
    return null;
  }

  List<MarkingAnswer> get selectedAnswers => answers.where((a) => a.questionId == selectedQuestionId).toList();

  /// One student's answers, by question.
  Map<int, MarkingAnswer> answersOf(String studentId) => {
    for (final a in answers)
      if (a.student.id == studentId) a.questionId: a,
  };

  /// "Q1", "Q3a", … by question id.
  Map<int, String> get labels => questionLabels(questions);

  /// Answers the teacher marks (written, or keeping method marks) still waiting for a mark.
  int get toMarkPending => questions.where(teacherMarks).fold(0, (n, q) => n + q.pending);

  int get toMarkTotal => questions.where(teacherMarks).fold(0, (n, q) => n + q.total);

  AnswerDraft draftFor(MarkingAnswer a) => drafts[a.answerId] ?? AnswerDraft.of(a);

  MarkingState copyWith({
    LoadStatus? status,
    String? error,
    List<MarkingQuestion>? questions,
    List<MarkingAnswer>? answers,
    int? selectedQuestionId,
    Map<int, AnswerDraft>? drafts,
    Map<int, SaveStatus>? saving,
    Map<int, String>? saveErrors,
    int? savedCount,
  }) => MarkingState(
    status: status ?? this.status,
    error: (status ?? this.status) == LoadStatus.error ? (error ?? this.error) : null,
    questions: questions ?? this.questions,
    answers: answers ?? this.answers,
    selectedQuestionId: selectedQuestionId ?? this.selectedQuestionId,
    drafts: drafts ?? this.drafts,
    saving: saving ?? this.saving,
    saveErrors: saveErrors ?? this.saveErrors,
    savedCount: savedCount ?? this.savedCount,
  );
}

/// The "Mark with Zuro" drawer: pick a question, mark each written answer against its points.
/// Zuro's suggestions are not connected yet, so every mark is the teacher's.
class MarkingCubit extends Cubit<MarkingState> {
  MarkingCubit({required this.assignmentId, TarkloApi? api, this.successHold = const Duration(milliseconds: 1600)}) : _api = api ?? TarkloApi.instance, super(const MarkingState());

  final int assignmentId;
  final TarkloApi _api;

  /// How long Save shows its mint tick.
  final Duration successHold;
  final Map<int, Timer> _timers = {};

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final sheet = await _api.assignments.marking(assignmentId);
      final questions = [...sheet.questions]..sort((a, b) => a.position.compareTo(b.position));
      if (isClosed) return;
      emit(state.copyWith(status: LoadStatus.loaded, questions: questions, answers: sheet.answers, selectedQuestionId: pickQuestion(questions)?.questionId));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.error, error: "Couldn't load the answers. Check your connection and try again."));
    }
  }

  /// The first question the teacher marks with answers waiting, else any with answers waiting, else
  /// the first the teacher marks, else the first.
  static MarkingQuestion? pickQuestion(List<MarkingQuestion> questions) {
    for (final q in questions) {
      if (teacherMarks(q) && q.pending > 0) return q;
    }
    for (final q in questions) {
      if (q.pending > 0) return q;
    }
    for (final q in questions) {
      if (teacherMarks(q)) return q;
    }
    return questions.isEmpty ? null : questions.first;
  }

  void selectQuestion(int questionId) => emit(state.copyWith(selectedQuestionId: questionId));

  void setScore(MarkingAnswer a, double score) => _edit(a, (d) => d.copyWith(score: score, scoreTouched: true));

  /// Ticks or unticks a marking point. Until the stepper is used, the mark follows the ticks.
  void toggleCriterion(MarkingAnswer a, int index) {
    final q = _question(a.questionId);
    _edit(a, (d) {
      final criteria = {...d.criteria};
      criteria.contains(index) ? criteria.remove(index) : criteria.add(index);
      if (d.scoreTouched || q == null) return d.copyWith(criteria: criteria);
      return d.copyWith(
        criteria: criteria,
        score: scoreFromCriteria(met: criteria.length, total: q.criteria.length, points: q.points),
      );
    });
  }

  void setFeedback(MarkingAnswer a, String feedback) => _edit(a, (d) => d.copyWith(feedback: feedback));

  Future<void> save(MarkingAnswer a) async {
    final draft = state.draftFor(a);
    final score = draft.score;
    if (score == null || state.saving[a.answerId] == SaveStatus.saving) return;
    _timers.remove(a.answerId)?.cancel();
    emit(state.copyWith(saving: {...state.saving, a.answerId: SaveStatus.saving}, saveErrors: {...state.saveErrors}..remove(a.answerId)));
    try {
      final saved = await _api.assignments.mark(a.answerId, MarkInput(score: score, criteriaMet: draft.criteria.toList()..sort(), feedback: draft.feedback.trim()));
      if (isClosed) return;
      final wasMarked = _answer(a.answerId)?.isMarked ?? a.isMarked;
      final questions = [
        for (final q in state.questions)
          if (q.questionId == saved.questionId && !wasMarked) withPending(q, (q.pending - 1).clamp(0, q.total)) else q,
      ];
      emit(
        state.copyWith(
          answers: [for (final x in state.answers) x.answerId == saved.answerId ? saved : x],
          questions: questions,
          drafts: {...state.drafts, saved.answerId: AnswerDraft.of(saved)},
          saving: {...state.saving, a.answerId: SaveStatus.saved},
          savedCount: state.savedCount + 1,
        ),
      );
      _timers[a.answerId] = Timer(successHold, () {
        if (!isClosed) emit(state.copyWith(saving: {...state.saving}..remove(a.answerId)));
      });
    } on ApiException catch (e) {
      _failSave(a, e.message);
    } catch (_) {
      _failSave(a, "Couldn't save the mark. Try again.");
    }
  }

  @override
  Future<void> close() {
    for (final t in _timers.values) {
      t.cancel();
    }
    return super.close();
  }

  void _failSave(MarkingAnswer a, String message) {
    if (isClosed) return;
    emit(state.copyWith(saving: {...state.saving}..remove(a.answerId), saveErrors: {...state.saveErrors, a.answerId: message}));
  }

  void _edit(MarkingAnswer a, AnswerDraft Function(AnswerDraft d) change) {
    final next = change(state.draftFor(a));
    emit(state.copyWith(drafts: {...state.drafts, a.answerId: next}, saveErrors: {...state.saveErrors}..remove(a.answerId)));
  }

  /// [q] with a new [pending] count, every other field kept.
  static MarkingQuestion withPending(MarkingQuestion q, int pending) => MarkingQuestion.fromJson({...q.toJson(), 'pending': pending});

  MarkingQuestion? _question(int id) {
    for (final q in state.questions) {
      if (q.questionId == id) return q;
    }
    return null;
  }

  MarkingAnswer? _answer(int id) {
    for (final a in state.answers) {
      if (a.answerId == id) return a;
    }
    return null;
  }
}
