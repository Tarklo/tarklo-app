// Dates and times in Tarklo's voice: "Tue, 24 Nov", "09:30", "Tomorrow", "about 15 min". The words come
// from the translations (common.format) in the language showing now, so call these while drawing; dates
// and weekday names follow the language through intl.

import 'package:intl/intl.dart';
import 'package:tarklo/i18n/strings.g.dart';

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// "Tue, 24 Nov".
String tkDate(DateTime d) => DateFormat('EEE, d MMM').format(d);

/// "Tuesday, 24 November".
String tkLongDate(DateTime d) => DateFormat('EEEE, d MMMM').format(d);

/// "09:30".
String tkTime(DateTime d) => DateFormat('HH:mm').format(d);

/// "Today", "Tomorrow", "Yesterday", a weekday within the week ("Thu"), else "24 Nov".
String tkRelDay(DateTime d, {DateTime? now}) {
  final diff = _day(d).difference(_day(now ?? DateTime.now())).inDays;
  final f = t.common.format.relDay;
  if (diff == 0) return f.today;
  if (diff == 1) return f.tomorrow;
  if (diff == -1) return f.yesterday;
  if (diff.abs() < 7) return DateFormat('EEE').format(d);
  return DateFormat('d MMM').format(d);
}

/// For a due date: "Due tomorrow, 17:00", "Due Thu 27 Nov". Never says "overdue".
String tkDue(DateTime? d, {DateTime? now}) {
  final f = t.common.format.due;
  if (d == null) return f.none;
  final diff = _day(d).difference(_day(now ?? DateTime.now())).inDays;
  if (diff == 0) return f.todayAt(time: tkTime(d));
  if (diff == 1) return f.tomorrowAt(time: tkTime(d));
  if (diff == -1) return f.closedYesterday;
  return diff < 0 ? f.closed(date: tkDate(d)) : f.on(date: tkDate(d));
}

/// "12 min ago", "2 h ago", "Yesterday", "24 Nov".
String tkAgo(DateTime d, {DateTime? now}) {
  final n = now ?? DateTime.now();
  final diff = n.difference(d);
  final f = t.common.format.ago;
  if (diff.inMinutes < 1) return f.now;
  if (diff.inMinutes < 60) return f.minutes(n: diff.inMinutes);
  if (diff.inHours < 24 && _day(d) == _day(n)) return f.hours(n: diff.inHours);
  return tkRelDay(d, now: n);
}

/// "about 15 min", "about 1 h 20 min".
String tkAbout(int minutes) {
  final f = t.common.format.about;
  if (minutes < 60) return f.minutes(n: minutes);
  final h = minutes ~/ 60, m = minutes % 60;
  return m == 0 ? f.hours(h: h) : f.hoursMinutes(h: h, m: m);
}

/// "4h 20m" for compact durations.
String tkDuration(int minutes) {
  final f = t.common.format.duration;
  final h = minutes ~/ 60, m = minutes % 60;
  if (h == 0) return f.minutes(m: m);
  return m == 0 ? f.hours(h: h) : f.hoursMinutes(h: h, m: m);
}

/// "1 mark" / "3 marks", with half marks shown as 1.5.
String tkMarksLabel(num v) => t.common.format.marks(n: v == v.roundToDouble() ? v.toInt() : double.parse(v.toStringAsFixed(1)));

/// "1 question" / "4 questions": pass the singular and the plural, already in the language showing
/// (from the page's own translations).
String tkCount(int n, String one, String many) => '$n ${n == 1 ? one : many}';
