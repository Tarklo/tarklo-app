// The words Today builds in code: "Due today, 23:59", "5 min ago", "3 questions". They read the
// language showing now, so call them while drawing.

import 'package:intl/intl.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/tk_format.dart';

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// "Today", "Tomorrow", "Yesterday", a weekday within the week ("Thu"), else "24 Nov".
String todayRelDay(DateTime d, {DateTime? now}) {
  final diff = _day(d).difference(_day(now ?? DateTime.now())).inDays;
  final f = t.student.today.format.relDay;
  if (diff == 0) return f.today;
  if (diff == 1) return f.tomorrow;
  if (diff == -1) return f.yesterday;
  if (diff.abs() < 7) return DateFormat('EEE').format(d);
  return DateFormat('d MMM').format(d);
}

/// For a due date: "Due tomorrow, 17:00", "Due Thu, 27 Nov". Never says "overdue".
String todayDue(DateTime? d, {DateTime? now}) {
  final f = t.student.today.format.due;
  if (d == null) return f.none;
  final diff = _day(d).difference(_day(now ?? DateTime.now())).inDays;
  if (diff == 0) return f.todayAt(time: tkTime(d));
  if (diff == 1) return f.tomorrowAt(time: tkTime(d));
  if (diff == -1) return f.closedYesterday;
  return diff < 0 ? f.closed(date: tkDate(d)) : f.on(date: tkDate(d));
}

/// "12 min ago", "2 h ago", "Yesterday", "24 Nov".
String todayAgo(DateTime d, {DateTime? now}) {
  final n = now ?? DateTime.now();
  final diff = n.difference(d);
  final f = t.student.today.format.ago;
  if (diff.inMinutes < 1) return f.now;
  if (diff.inMinutes < 60) return f.minutes(n: diff.inMinutes);
  if (diff.inHours < 24 && _day(d) == _day(n)) return f.hours(n: diff.inHours);
  return todayRelDay(d, now: n);
}

/// "1 question" / "4 questions".
String questionsText(int n) => t.student.today.counts.questions(n: n);
