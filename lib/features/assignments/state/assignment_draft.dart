// The assignment being set, step by step, and the pure rules around it (validation,
// due-date presets, the lines the footer and review show). No Flutter here, so it is
// easy to test.

import 'package:intl/intl.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/tk_format.dart';

/// The routed steps: `/assignments/new/<route>`.
enum AssignStep {
  classes('class', 'Class'),
  questions('questions', 'Questions'),
  settings('settings', 'Settings'),
  review('review', 'Review'),
  assigned('assigned', 'Assigned');

  const AssignStep(this.route, this.label);

  final String route;
  final String label;

  /// The four steps shown in the stepper.
  static const flow = [classes, questions, settings, review];

  static AssignStep? fromRoute(String? route) {
    for (final s in values) {
      if (s.route == route) return s;
    }
    return null;
  }

  AssignStep get next => values[(index + 1).clamp(0, values.length - 1)];

  AssignStep get previous => values[(index - 1).clamp(0, values.length - 1)];
}

/// The time chips under the due date.
enum DueTime {
  morning(9, 0, '9:00 am'),
  afternoon(17, 0, '5:00 pm'),
  night(23, 59, '11:59 pm');

  const DueTime(this.hour, this.minute, this.label);

  final int hour;
  final int minute;
  final String label;
}

/// The date chips under the due date. [custom] is a date from the picker.
enum DuePreset {
  tomorrow('Tomorrow'),
  monday('Monday'),
  week('In a week'),
  custom('Pick a date');

  const DuePreset(this.label);

  final String label;
}

/// One question in the running "In this assignment" list.
class PickedQuestion {
  const PickedQuestion({
    required this.ref,
    required this.text,
    required this.type,
    this.difficulty = Difficulty.none,
    this.bankName = '',
    required this.points,
    this.options = const [],
  });

  factory PickedQuestion.fromSummary(QuestionSummary q) =>
      PickedQuestion(ref: q.ref, text: q.text, type: q.type, difficulty: q.difficulty, bankName: q.bankName, points: q.points < 1 ? 1 : q.points, options: q.options);

  /// A question reused from a past assignment points back at its bank question.
  factory PickedQuestion.fromPast(PastQuestion q) =>
      PickedQuestion(ref: q.sourceRef, text: q.text, type: q.type, difficulty: q.difficulty, bankName: q.bankName, points: q.points < 1 ? 1 : q.points);

  final QuestionRef ref;
  final String text;
  final QuestionType type;
  final Difficulty difficulty;
  final String bankName;

  /// Points for this assignment (always sent, so what the teacher sees is what is saved).
  final int points;

  /// mcq/msq options when known (used by the student's-eye preview).
  final List<String> options;

  PickedQuestion withPoints(int value) => PickedQuestion(ref: ref, text: text, type: type, difficulty: difficulty, bankName: bankName, points: value, options: options);
}

const _keep = Object();

class AssignmentDraft {
  const AssignmentDraft({
    this.classIds = const [],
    this.questions = const [],
    this.sourcePaperId,
    this.title = '',
    this.instructions = '',
    this.dueDay,
    this.duePreset = DuePreset.tomorrow,
    this.dueTime = DueTime.night,
    this.allowLate = true,
    this.shuffle = true,
    this.piloHints = false,
    this.showAnswers = true,
  });

  /// A new draft: due tomorrow at 11:59 pm, the API's default switches.
  factory AssignmentDraft.fresh(DateTime now, {List<int> classIds = const []}) => AssignmentDraft(classIds: classIds, dueDay: presetDay(DuePreset.tomorrow, now));

  final List<int> classIds;
  final List<PickedQuestion> questions;
  final int? sourcePaperId;
  final String title;
  final String instructions;

  /// The due day (local midnight); combined with [dueTime].
  final DateTime? dueDay;
  final DuePreset duePreset;
  final DueTime dueTime;
  final bool allowLate;
  final bool shuffle;
  final bool piloHints;
  final bool showAnswers;

  int get totalMarks => questions.fold(0, (n, q) => n + q.points);

  DateTime? get dueAt => dueDay == null ? null : DateTime(dueDay!.year, dueDay!.month, dueDay!.day, dueTime.hour, dueTime.minute);

  bool contains(QuestionRef ref) => questions.any((q) => q.ref == ref);

  /// Nothing worth keeping yet.
  bool get isEmpty => questions.isEmpty && title.trim().isEmpty && instructions.trim().isEmpty;

  AssignmentDraft copyWith({
    List<int>? classIds,
    List<PickedQuestion>? questions,
    Object? sourcePaperId = _keep,
    String? title,
    String? instructions,
    Object? dueDay = _keep,
    DuePreset? duePreset,
    DueTime? dueTime,
    bool? allowLate,
    bool? shuffle,
    bool? piloHints,
    bool? showAnswers,
  }) => AssignmentDraft(
    classIds: classIds ?? this.classIds,
    questions: questions ?? this.questions,
    sourcePaperId: identical(sourcePaperId, _keep) ? this.sourcePaperId : sourcePaperId as int?,
    title: title ?? this.title,
    instructions: instructions ?? this.instructions,
    dueDay: identical(dueDay, _keep) ? this.dueDay : dueDay as DateTime?,
    duePreset: duePreset ?? this.duePreset,
    dueTime: dueTime ?? this.dueTime,
    allowLate: allowLate ?? this.allowLate,
    shuffle: shuffle ?? this.shuffle,
    piloHints: piloHints ?? this.piloHints,
    showAnswers: showAnswers ?? this.showAnswers,
  );

  /// The `POST /assignments` body. [assign] false saves a draft.
  NewAssignmentInput toInput({required bool assign}) {
    final notes = instructions.trim();
    return NewAssignmentInput(
      classIds: classIds,
      title: title.trim(),
      instructions: notes.isEmpty ? null : notes,
      dueAt: dueAt,
      allowLate: allowLate,
      shuffle: shuffle,
      piloHints: piloHints,
      showAnswers: showAnswers,
      sourcePaperId: sourcePaperId,
      assign: assign,
      questions: [for (final q in questions) AssignmentQuestionInput.fromRef(q.ref, points: q.points)],
    );
  }
}

// ---------------------------------------------------------------------------
// Rules
// ---------------------------------------------------------------------------

const classesError = 'Pick at least one class.';
const questionsError = 'Add at least one question.';
const titleMissing = 'Give the assignment a title.';
const dueMissing = 'Pick a due date.';
const duePassed = "Pick a due date that hasn't passed.";

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// The day a preset chip stands for. "Monday" is the next Monday after today.
DateTime presetDay(DuePreset preset, DateTime now) {
  final today = _day(now);
  final add = switch (preset) {
    DuePreset.tomorrow || DuePreset.custom => 1,
    DuePreset.monday => (DateTime.monday - today.weekday + 7) % 7 == 0 ? 7 : (DateTime.monday - today.weekday + 7) % 7,
    DuePreset.week => 7,
  };
  return DateTime(today.year, today.month, today.day + add);
}

/// The chip that matches [day], or [DuePreset.custom].
DuePreset presetFor(DateTime day, DateTime now) {
  for (final p in const [DuePreset.tomorrow, DuePreset.monday, DuePreset.week]) {
    if (presetDay(p, now) == _day(day)) return p;
  }
  return DuePreset.custom;
}

String? titleError(AssignmentDraft d) => d.title.trim().isEmpty ? titleMissing : null;

String? dueError(AssignmentDraft d, DateTime now) {
  final due = d.dueAt;
  if (due == null) return dueMissing;
  if (!due.isAfter(now)) return duePassed;
  return null;
}

/// Where someone landing mid-flow (a reload, a shared link) should be sent.
AssignStep firstIncompleteStep(AssignmentDraft d, DateTime now) {
  if (d.classIds.isEmpty) return AssignStep.classes;
  if (d.questions.isEmpty) return AssignStep.questions;
  if (titleError(d) != null || dueError(d, now) != null) return AssignStep.settings;
  return AssignStep.review;
}

/// "Assign to 10 B" or "Assign to 3 classes".
String assignLabel(List<String> classNames) => switch (classNames.length) {
  0 => 'Assign',
  1 => 'Assign to ${classNames.first}',
  final n => 'Assign to $n classes',
};

/// "10 B", "10 B and 10 A", "10 B, 10 A and 9 C".
String joinNames(List<String> names) {
  if (names.isEmpty) return '';
  if (names.length == 1) return names.first;
  return '${names.sublist(0, names.length - 1).join(', ')} and ${names.last}';
}

/// "5 MCQ, 4 numerical, 3 written".
String typeMixLine(List<PickedQuestion> questions) {
  final parts = <String>[];
  for (final t in QuestionType.values) {
    final n = questions.where((q) => q.type == t).length;
    if (n == 0) continue;
    parts.add('$n ${t.isObjective && t != QuestionType.nat ? t.label : t.label.toLowerCase()}');
  }
  return parts.join(', ');
}

/// "Late work accepted · shuffled for each student · answers shown after it closes".
String optionsLine(AssignmentDraft d) {
  final parts = [
    if (d.allowLate) 'late work accepted',
    if (d.shuffle) 'shuffled for each student',
    if (d.piloHints) 'Pilo hints on',
    if (d.showAnswers) 'answers shown after it closes',
  ];
  if (parts.isEmpty) return 'None';
  final line = parts.join(' · ');
  return '${line[0].toUpperCase()}${line.substring(1)}';
}

/// "11:59 pm".
String timeLabel(DateTime d) => DateFormat('h:mm a').format(d).toLowerCase();

/// "Fri, 27 Nov, 11:59 pm".
String dueLine(DateTime d) => '${tkDate(d)}, ${timeLabel(d)}';

/// The calm student wording: "Due today", "Due tomorrow", "Due Thursday", else "Due Fri, 4 Dec".
String studentDue(DateTime due, DateTime now) {
  final days = _day(due).difference(_day(now)).inDays;
  if (days <= 0) return 'Due today';
  if (days == 1) return 'Due tomorrow';
  if (days < 7) return 'Due ${DateFormat('EEEE').format(due)}';
  return 'Due ${tkDate(due)}';
}

/// "1 question" / "12 questions".
String questionCount(int n) => tkCount(n, 'question', 'questions');
