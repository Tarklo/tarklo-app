// The words the student's Classes screens build in code: names for model enums that live in lib/api,
// relative days, due phrases and counts. They read the language showing now, so call them while
// drawing.

import 'package:intl/intl.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/tk_format.dart';

/// "Practice", "Worksheet", "Test", "Quiz", "Practice set".
String kindText(AssignmentKind kind) => switch (kind) {
  AssignmentKind.practice => t.student.classes.kinds.practice,
  AssignmentKind.worksheet => t.student.classes.kinds.worksheet,
  AssignmentKind.test => t.student.classes.kinds.test,
  AssignmentKind.quiz => t.student.classes.kinds.quiz,
  AssignmentKind.practiceSet => t.student.classes.kinds.practiceSet,
};

/// "1 question" / "4 questions".
String questionsText(int n) => t.student.classes.counts.questions(n: n);

/// "1 mark" / "3 marks", with half marks shown as 1.5.
String marksText(num v) => t.student.classes.counts.marks(n: v == v.roundToDouble() ? v.toInt() : double.parse(v.toStringAsFixed(1)));

/// How many days [d] is from today: 0 today, 1 tomorrow, -1 yesterday.
int dayDiff(DateTime d, {DateTime? now}) {
  DateTime day(DateTime x) => DateTime(x.year, x.month, x.day);
  return day(d).difference(day(now ?? DateTime.now())).inDays;
}

/// "Today", "Tomorrow", "Yesterday", a weekday within the week ("Thu"), else "24 Nov".
String relDayText(DateTime d, {DateTime? now}) {
  final diff = dayDiff(d, now: now);
  final f = t.student.classes.format.relDay;
  if (diff == 0) return f.today;
  if (diff == 1) return f.tomorrow;
  if (diff == -1) return f.yesterday;
  if (diff.abs() < 7) return DateFormat('EEE').format(d);
  return DateFormat('d MMM').format(d);
}

/// For a due date: "Due tomorrow, 17:00", "Due Thu, 27 Nov". Never says "overdue".
String dueText(DateTime? d, {DateTime? now}) {
  final f = t.student.classes.format.due;
  if (d == null) return f.none;
  final diff = dayDiff(d, now: now);
  if (diff == 0) return f.todayAt(time: tkTime(d));
  if (diff == 1) return f.tomorrowAt(time: tkTime(d));
  if (diff == -1) return f.closedYesterday;
  return diff < 0 ? f.closed(date: tkDate(d)) : f.on(date: tkDate(d));
}

/// [s] with its first letter lower-cased (English: "Due today" reads on after a comma as "due today").
String lowerFirst(String s) => s.isEmpty ? s : '${s[0].toLowerCase()}${s.substring(1)}';
