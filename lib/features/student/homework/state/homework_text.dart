// The words the Homework screens build in code: names for model enums that live in lib/api, counts
// ("3 questions", "1.5 marks") and "about 15 min". They read the language showing now, so call them
// while drawing.

import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// "Practice", "Worksheet", "Test", "Quiz", "Practice set".
String kindText(AssignmentKind kind) => switch (kind) {
  AssignmentKind.practice => t.student.homework.kinds.practice,
  AssignmentKind.worksheet => t.student.homework.kinds.worksheet,
  AssignmentKind.test => t.student.homework.kinds.test,
  AssignmentKind.quiz => t.student.homework.kinds.quiz,
  AssignmentKind.practiceSet => t.student.homework.kinds.practiceSet,
};

/// "1 question" / "4 questions".
String questionsText(int n) => t.student.homework.counts.questions(n: n);

/// "1 mark" / "3 marks", with half marks shown as 1.5.
String marksText(num v) => t.student.homework.counts.marks(n: v == v.roundToDouble() ? v.toInt() : double.parse(v.toStringAsFixed(1)));

/// "1 thing" / "3 things".
String thingsText(int n) => t.student.homework.counts.things(n: n);

/// "about 15 min", "about 1 h 20 min".
String aboutText(int minutes) {
  final f = t.student.homework.counts;
  if (minutes < 60) return f.aboutMinutes(n: minutes);
  final h = minutes ~/ 60, m = minutes % 60;
  return m == 0 ? f.aboutHours(h: h) : f.aboutHoursMinutes(h: h, m: m);
}
