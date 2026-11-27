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

/// `{{1}}` placeholders in a fill-in-the-blanks text.
final _blankPattern = RegExp(r'\{\{\s*(\d+)\s*\}\}');

/// A question's text for a list: blanks as "____".
String plainText(String text) => text.replaceAll(_blankPattern, '____');

/// One item in the running "In this assignment" list: a question, or a whole group (the
/// server expands a group into its parts, in order).
class PickedQuestion {
  const PickedQuestion({
    required this.ref,
    required this.text,
    required this.type,
    this.difficulty = Difficulty.none,
    this.bankName = '',
    required this.points,
    this.options = const [],
    this.source,
  });

  factory PickedQuestion.fromSummary(QuestionSummary q) => PickedQuestion(
    ref: q.ref,
    text: q.isGroup ? (q.title.trim().isNotEmpty ? q.title.trim() : q.stimulus.trim()) : plainText(q.text),
    type: q.type,
    difficulty: q.difficulty,
    bankName: q.bankName,
    points: q.isGroup || q.points >= 1 ? q.points : 1,
    options: q.options,
    source: q,
  );

  /// A question reused from a past assignment points back at its bank question.
  factory PickedQuestion.fromPast(PastQuestion q) =>
      PickedQuestion(ref: q.sourceRef, text: plainText(q.text), type: q.type, difficulty: q.difficulty, bankName: q.bankName, points: q.points < 1 ? 1 : q.points);

  final QuestionRef ref;
  final String text;

  /// A question type, or [ItemType.group].
  final ItemType type;
  final Difficulty difficulty;
  final String bankName;

  /// Points for this assignment (always sent for a question, so what the teacher sees is what
  /// is saved). A group's is the sum of its parts and can't be changed here.
  final int points;

  /// mcq/msq options when known (used by the student's-eye preview).
  final List<String> options;

  /// The bank item it came from, when known: blanks, lists, items and a group's parts.
  final QuestionSummary? source;

  bool get isGroup => type.isGroup;

  /// A group's parts, in order.
  List<QuestionSummary> get parts => isGroup ? (source?.children ?? const []) : const [];

  /// How many questions students get from this item.
  int get questionCount => isGroup ? parts.length : 1;

  /// This item's ref and, for a group, its parts' refs.
  Set<QuestionRef> get refs => {ref, for (final c in parts) c.ref};

  PickedQuestion withPoints(int value) =>
      isGroup ? this : PickedQuestion(ref: ref, text: text, type: type, difficulty: difficulty, bankName: bankName, points: value, options: options, source: source);

  AssignmentQuestionInput toInput() => AssignmentQuestionInput.fromRef(ref, points: isGroup ? null : points);
}

/// "Group · 3 parts · 6 marks".
String groupLine(PickedQuestion q) => 'Group · ${tkCount(q.parts.length, 'part', 'parts')} · ${tkMarksLabel(q.points)}';

/// [list] with [q] added; a group takes the place of any of its parts already picked on their
/// own. Null when [q] is already in, or is a part of a group that is in.
List<PickedQuestion>? withPicked(List<PickedQuestion> list, PickedQuestion q) {
  if (list.any((x) => x.refs.contains(q.ref))) return null;
  final parts = q.refs;
  return [
    for (final x in list)
      if (!parts.contains(x.ref)) x,
    q,
  ];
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
    this.kind = AssignmentKind.worksheet,
    this.lateUntilDay,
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
  final AssignmentKind kind;

  /// The last day late work is accepted (local midnight); null = any time.
  final DateTime? lateUntilDay;

  int get totalMarks => questions.fold(0, (n, q) => n + q.points);

  /// Questions students get, a group counting as its parts.
  int get questionCount => questions.fold(0, (n, q) => n + q.questionCount);

  /// Late hand-ins are accepted until the end of [lateUntilDay].
  DateTime? get lateUntil => !allowLate || lateUntilDay == null ? null : DateTime(lateUntilDay!.year, lateUntilDay!.month, lateUntilDay!.day, 23, 59);

  DateTime? get dueAt => dueDay == null ? null : DateTime(dueDay!.year, dueDay!.month, dueDay!.day, dueTime.hour, dueTime.minute);

  bool contains(QuestionRef ref) => questions.any((q) => q.ref == ref);

  /// The picked group [ref] is a part of, if any.
  PickedQuestion? groupHolding(QuestionRef ref) {
    for (final q in questions) {
      if (q.isGroup && q.ref != ref && q.refs.contains(ref)) return q;
    }
    return null;
  }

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
    AssignmentKind? kind,
    Object? lateUntilDay = _keep,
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
    kind: kind ?? this.kind,
    lateUntilDay: identical(lateUntilDay, _keep) ? this.lateUntilDay : lateUntilDay as DateTime?,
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
      questions: [for (final q in questions) q.toInput()],
      kind: kind,
      lateUntil: lateUntil,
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
const lateBeforeDue = 'Late work has to be accepted until after the due date.';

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

/// The late-work deadline can't come before the due date.
String? lateError(AssignmentDraft d) {
  final late = d.lateUntil, due = d.dueAt;
  if (late == null || due == null) return null;
  return late.isBefore(due) ? lateBeforeDue : null;
}

/// Where someone landing mid-flow (a reload, a shared link) should be sent.
AssignStep firstIncompleteStep(AssignmentDraft d, DateTime now) {
  if (d.classIds.isEmpty) return AssignStep.classes;
  if (d.questions.isEmpty) return AssignStep.questions;
  if (titleError(d) != null || dueError(d, now) != null || lateError(d) != null) return AssignStep.settings;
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

/// How a type reads in a count: "5 MCQ", "4 numerical", "1 fill in the blanks".
String _mixNoun(QuestionType t) => switch (t) {
  QuestionType.mcq || QuestionType.msq => t.label,
  QuestionType.nat => 'numerical',
  QuestionType.subjective => 'written',
  QuestionType.fillBlank => 'fill in the blanks',
  QuestionType.match => 'match the following',
  QuestionType.ordering => 'put in order',
};

/// "5 MCQ, 4 numerical, 3 written, 1 group of 3 parts".
String typeMixLine(List<PickedQuestion> questions) {
  final parts = <String>[];
  for (final t in QuestionType.values) {
    final n = questions.where((q) => q.type == t).length;
    if (n == 0) continue;
    parts.add('$n ${_mixNoun(t)}');
  }
  final groups = [
    for (final q in questions)
      if (q.isGroup) q,
  ];
  if (groups.isNotEmpty) {
    final n = groups.fold(0, (s, g) => s + g.questionCount);
    parts.add('${tkCount(groups.length, 'group', 'groups')} of ${tkCount(n, 'part', 'parts')}');
  }
  return parts.join(', ');
}

/// "Late work accepted · shuffled for each student · answers shown after it closes".
String optionsLine(AssignmentDraft d) {
  final late = d.lateUntil;
  final parts = [
    if (d.allowLate) late == null ? 'late work accepted' : 'late work accepted until ${tkDate(late)}',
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

/// The line under the kind chips.
String kindHelp(AssignmentKind kind) => switch (kind) {
  AssignmentKind.practice => 'Low stakes, for practising at home.',
  AssignmentKind.worksheet => 'Classwork or homework.',
  AssignmentKind.test => "Pilo's hints start off for a test.",
  AssignmentKind.quiz => 'A short check on one topic.',
  AssignmentKind.practiceSet => 'Extra practice on something a student asked about.',
};

/// Which paper section an item goes in: 0 objective (MCQ, MSQ, blanks), 1 short answers
/// (numerical, match, ordering), 2 long answers (written, groups).
int paperSectionOf(ItemType type) => switch (type) {
  QuestionType.mcq || QuestionType.msq || QuestionType.fillBlank => 0,
  QuestionType.nat || QuestionType.match || QuestionType.ordering => 1,
  QuestionType.subjective || GroupItemType.group => 2,
};

/// The picked items as paper sections A, B, C…, leaving out empty ones.
List<SectionInput> paperSections(List<PickedQuestion> questions) {
  const notes = ['Objective', 'Short answers', 'Long answers'];
  final out = <SectionInput>[];
  for (var i = 0; i < notes.length; i++) {
    final refs = [
      for (final q in questions)
        if (paperSectionOf(q.type) == i) q.ref,
    ];
    if (refs.isEmpty) continue;
    out.add(SectionInput(name: 'Section ${String.fromCharCode(65 + out.length)}', note: notes[i], items: refs));
  }
  return out;
}
