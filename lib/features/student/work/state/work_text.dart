// The words the work screens build in code: names for model enums that live in lib/api, counts
// ("3 questions", "1.5 marks"), the question type a student reads and due phrases. They read the
// language showing now, so call them while drawing.

import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/tk_format.dart';

/// "Practice", "Worksheet", "Test", "Quiz", "Practice set".
String kindText(AssignmentKind kind) => switch (kind) {
  AssignmentKind.practice => t.student.work.kinds.practice,
  AssignmentKind.worksheet => t.student.work.kinds.worksheet,
  AssignmentKind.test => t.student.work.kinds.test,
  AssignmentKind.quiz => t.student.work.kinds.quiz,
  AssignmentKind.practiceSet => t.student.work.kinds.practiceSet,
};

/// "1 question" / "4 questions".
String questionsText(int n) => t.student.work.counts.questions(n: n);

/// "1 mark" / "3 marks", with half marks shown as 1.5.
String marksText(num v) => t.student.work.counts.marks(n: v == v.roundToDouble() ? v.toInt() : double.parse(v.toStringAsFixed(1)));

/// "1 word" / "120 words".
String wordsText(int n) => t.student.work.counts.words(n: n);

/// "Ms Iyer", or "your teacher" ("Your teacher" when [capital]) when the server has no name.
String teacherFallback({bool capital = false}) => capital ? t.student.work.teacher.fallbackCap : t.student.work.teacher.fallback;

/// For a due date: "Due tomorrow, 17:00", "Due Thu, 27 Nov". Never says "overdue".
String dueText(DateTime? d, {DateTime? now}) {
  DateTime day(DateTime x) => DateTime(x.year, x.month, x.day);
  final f = t.student.work.format.due;
  if (d == null) return f.none;
  final diff = day(d).difference(day(now ?? DateTime.now())).inDays;
  if (diff == 0) return f.todayAt(time: tkTime(d));
  if (diff == 1) return f.tomorrowAt(time: tkTime(d));
  if (diff == -1) return f.closedYesterday;
  return diff < 0 ? f.closed(date: tkDate(d)) : f.on(date: tkDate(d));
}
