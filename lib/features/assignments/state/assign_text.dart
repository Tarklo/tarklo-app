// The words the New assignment flow builds in code: names for model enums that live in lib/api,
// and counts ("3 questions", "1.5 marks"). They read the language showing now, so call them while
// drawing.

import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// A question type's short name: "MCQ", "Numerical", "Group".
String typeLabel(ItemType type) => switch (type.questionType) {
  null => t.assignments.labels.type.group,
  QuestionType.mcq => t.assignments.labels.type.mcq,
  QuestionType.msq => t.assignments.labels.type.msq,
  QuestionType.nat => t.assignments.labels.type.nat,
  QuestionType.subjective => t.assignments.labels.type.subjective,
  QuestionType.fillBlank => t.assignments.labels.type.fillBlank,
  QuestionType.match => t.assignments.labels.type.match,
  QuestionType.ordering => t.assignments.labels.type.ordering,
};

/// "Easy", "Medium", "Hard"; empty when a question has no difficulty.
String difficultyLabel(Difficulty d) => switch (d) {
  Difficulty.easy => t.assignments.labels.difficulty.easy,
  Difficulty.medium => t.assignments.labels.difficulty.medium,
  Difficulty.hard => t.assignments.labels.difficulty.hard,
  Difficulty.none => '',
};

/// "Practice", "Worksheet", "Test", "Quiz", "Practice set".
String kindLabel(AssignmentKind kind) => switch (kind) {
  AssignmentKind.practice => t.assignments.kinds.practice,
  AssignmentKind.worksheet => t.assignments.kinds.worksheet,
  AssignmentKind.test => t.assignments.kinds.test,
  AssignmentKind.quiz => t.assignments.kinds.quiz,
  AssignmentKind.practiceSet => t.assignments.kinds.practiceSet,
};

String _shown(num v) => v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);

/// "1 mark" / "3 marks", with half marks shown as 1.5.
String marksText(num v) => marksLine(v)(_shown(v));

/// The marks line with its number left to the caller, to set the number in its own style (see
/// `around`).
String Function(String value) marksLine(num v) =>
    (value) => t.assignments.counts.marks(n: v, value: value);

/// "1 question" / "12 questions".
String questionsText(int n) => questionsLine(n)('$n');

String Function(String value) questionsLine(int n) =>
    (value) => t.assignments.counts.questions(n: n, value: value);

/// "1 student" / "30 students".
String studentsText(int n) => studentsLine(n)('$n');

String Function(String value) studentsLine(int n) =>
    (value) => t.assignments.counts.students(n: n, value: value);

/// "1 part" / "3 parts".
String partsText(int n) => t.assignments.counts.parts(n: n, value: n);

/// "1 group" / "2 groups".
String groupsText(int n) => t.assignments.counts.groups(n: n, value: n);
