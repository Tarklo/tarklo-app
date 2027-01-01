// The assignment being set, step by step, and the pure rules around it (validation,
// due-date presets, the lines the footer and review show). No Flutter here, so it is
// easy to test.

import 'package:intl/intl.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/tk_format.dart';

import 'assign_text.dart';

/// The routed steps: `/assignments/new/<route>`.
enum AssignStep {
  classes('class'),
  questions('questions'),
  settings('settings'),
  review('review'),
  assigned('assigned');

  const AssignStep(this.route);

  final String route;

  /// The step's name in the stepper.
  String get label => switch (this) {
    classes => t.assignments.steps.classes,
    questions => t.assignments.steps.questions,
    settings => t.assignments.steps.settings,
    review => t.assignments.steps.review,
    assigned => t.assignments.steps.assigned,
  };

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
  morning(9, 0),
  afternoon(17, 0),
  night(23, 59);

  const DueTime(this.hour, this.minute);

  final int hour;
  final int minute;

  /// "9:00 am", "5:00 pm", "11:59 pm" in the language showing.
  String get label => switch (this) {
    morning => t.assignments.due.times.morning,
    afternoon => t.assignments.due.times.afternoon,
    night => t.assignments.due.times.night,
  };
}

/// The date chips under the due date. [custom] is a date from the picker.
enum DuePreset {
  tomorrow,
  monday,
  week,
  custom;

  String get label => switch (this) {
    tomorrow => t.assignments.due.presets.tomorrow,
    monday => t.assignments.due.presets.monday,
    week => t.assignments.due.presets.week,
    custom => t.assignments.due.presets.custom,
  };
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
String groupLine(PickedQuestion q) => t.assignments.pick.groupLine(parts: partsText(q.parts.length), marks: marksText(q.points));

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
    this.doodleHints = false,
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
  final bool doodleHints;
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
    bool? doodleHints,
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
    doodleHints: doodleHints ?? this.doodleHints,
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
      doodleHints: doodleHints,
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

String get classesError => t.assignments.errors.classes;
String get questionsError => t.assignments.errors.questions;
String get titleMissing => t.assignments.errors.title;
String get dueMissing => t.assignments.errors.dueMissing;
String get duePassed => t.assignments.errors.duePassed;
String get lateBeforeDue => t.assignments.errors.lateBeforeDue;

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
  0 => t.assignments.footer.assign,
  1 => t.assignments.footer.assignTo(name: classNames.first),
  final n => t.assignments.footer.assignToMany(count: n),
};

/// "10 B", "10 B and 10 A", "10 B, 10 A and 9 C". [and] is the joining word; saved text (a paper's
/// class label) passes English, text shown on screen leaves it to the language.
String joinNames(List<String> names, {String? and}) {
  if (names.isEmpty) return '';
  if (names.length == 1) return names.first;
  final head = names.sublist(0, names.length - 1).join(', ');
  return '$head ${and ?? t.assignments.summary.and} ${names.last}';
}

/// "5 MCQ, 4 numerical, 3 written, 1 group of 3 parts".
String typeMixLine(List<PickedQuestion> questions) {
  final m = t.assignments.summary.mix;
  final parts = <String>[];
  for (final type in QuestionType.values) {
    final n = questions.where((q) => q.type == type).length;
    if (n == 0) continue;
    parts.add(switch (type) {
      QuestionType.mcq => m.mcq(n: n),
      QuestionType.msq => m.msq(n: n),
      QuestionType.nat => m.nat(n: n),
      QuestionType.subjective => m.subjective(n: n),
      QuestionType.fillBlank => m.fillBlank(n: n),
      QuestionType.match => m.match(n: n),
      QuestionType.ordering => m.ordering(n: n),
    });
  }
  final groups = [
    for (final q in questions)
      if (q.isGroup) q,
  ];
  if (groups.isNotEmpty) {
    final n = groups.fold(0, (s, g) => s + g.questionCount);
    parts.add(m.groups(groups: groupsText(groups.length), parts: partsText(n)));
  }
  return parts.join(', ');
}

/// "Late work accepted · shuffled for each student · answers shown after it closes".
String optionsLine(AssignmentDraft d) {
  final o = t.assignments.summary.options;
  final late = d.lateUntil;
  final parts = [if (d.allowLate) late == null ? o.late : o.lateUntil(date: tkDate(late)), if (d.shuffle) o.shuffle, if (d.doodleHints) o.doodle, if (d.showAnswers) o.answers];
  if (parts.isEmpty) return o.none;
  final line = parts.join(' · ');
  return '${line[0].toUpperCase()}${line.substring(1)}';
}

/// "11:59 pm".
String timeLabel(DateTime d) => DateFormat('h:mm a').format(d).toLowerCase();

/// "Fri, 27 Nov, 11:59 pm".
String dueLine(DateTime d) => '${tkDate(d)}, ${timeLabel(d)}';

/// The calm student wording: "Due today", "Due tomorrow", "Due Thursday", else "Due Fri, 4 Dec".
String studentDue(DateTime due, DateTime now) {
  final d = t.assignments.summary.due;
  final days = _day(due).difference(_day(now)).inDays;
  if (days <= 0) return d.today;
  if (days == 1) return d.tomorrow;
  if (days < 7) return d.day(day: DateFormat('EEEE').format(due));
  return d.on(date: tkDate(due));
}

/// "1 question" / "12 questions".
String questionCount(int n) => questionsText(n);

/// The line under the kind chips.
String kindHelp(AssignmentKind kind) => switch (kind) {
  AssignmentKind.practice => t.assignments.kinds.help.practice,
  AssignmentKind.worksheet => t.assignments.kinds.help.worksheet,
  AssignmentKind.test => t.assignments.kinds.help.test,
  AssignmentKind.quiz => t.assignments.kinds.help.quiz,
  AssignmentKind.practiceSet => t.assignments.kinds.help.practiceSet,
};

/// Which paper section an item goes in: 0 objective (MCQ, MSQ, blanks), 1 short answers
/// (numerical, match, ordering), 2 long answers (written, groups).
int paperSectionOf(ItemType type) => switch (type) {
  QuestionType.mcq || QuestionType.msq || QuestionType.fillBlank => 0,
  QuestionType.nat || QuestionType.match || QuestionType.ordering => 1,
  QuestionType.subjective || GroupItemType.group => 2,
};

/// The picked items as paper sections A, B, C…, leaving out empty ones. The names are saved with
/// the paper, so they stay English like every other saved default.
List<SectionInput> paperSections(List<PickedQuestion> questions) {
  const notes = ['Objective', 'Short answers', 'Long answers']; // i18n-ignore
  final out = <SectionInput>[];
  for (var i = 0; i < notes.length; i++) {
    final refs = [
      for (final q in questions)
        if (paperSectionOf(q.type) == i) q.ref,
    ];
    if (refs.isEmpty) continue;
    out.add(SectionInput(name: 'Section ${String.fromCharCode(65 + out.length)}', note: notes[i], items: refs)); // i18n-ignore
  }
  return out;
}
