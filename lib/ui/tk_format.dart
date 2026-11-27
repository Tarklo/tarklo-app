// Dates and times in Tarklo's voice: "Tue, 24 Nov", "09:30", "Tomorrow", "about 15 min".

import 'package:intl/intl.dart';

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// "Tue, 24 Nov".
String tkDate(DateTime d) => DateFormat('EEE, d MMM').format(d);

/// "Tuesday, 24 November".
String tkLongDate(DateTime d) => DateFormat('EEEE, d MMMM').format(d);

/// "09:30".
String tkTime(DateTime d) => DateFormat('HH:mm').format(d);

/// "Today", "Tomorrow", "Yesterday", a weekday within the week ("Thu"), else "24 Nov".
String tkRelDay(DateTime d, {DateTime? now}) {
  final today = _day(now ?? DateTime.now());
  final diff = _day(d).difference(today).inDays;
  if (diff == 0) return 'Today';
  if (diff == 1) return 'Tomorrow';
  if (diff == -1) return 'Yesterday';
  if (diff.abs() < 7) return DateFormat('EEE').format(d);
  return DateFormat('d MMM').format(d);
}

/// For a due date: "Due tomorrow, 17:00", "Due Thu 27 Nov". Never says "overdue".
String tkDue(DateTime? d, {DateTime? now}) {
  if (d == null) return 'No due date';
  final rel = tkRelDay(d, now: now);
  final time = tkTime(d);
  return switch (rel) {
    'Today' => 'Due today, $time',
    'Tomorrow' => 'Due tomorrow, $time',
    'Yesterday' => 'Closed yesterday',
    _ => _day(d).isBefore(_day(now ?? DateTime.now())) ? 'Closed ${tkDate(d)}' : 'Due ${tkDate(d)}',
  };
}

/// "12 min ago", "2 h ago", "Yesterday", "24 Nov".
String tkAgo(DateTime d, {DateTime? now}) {
  final n = now ?? DateTime.now();
  final diff = n.difference(d);
  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
  if (diff.inHours < 24 && _day(d) == _day(n)) return '${diff.inHours} h ago';
  return tkRelDay(d, now: n);
}

/// "about 15 min", "about 1 h 20 min".
String tkAbout(int minutes) {
  if (minutes < 60) return 'about $minutes min';
  final h = minutes ~/ 60, m = minutes % 60;
  return m == 0 ? 'about $h h' : 'about $h h $m min';
}

/// "4h 20m" for compact durations.
String tkDuration(int minutes) {
  final h = minutes ~/ 60, m = minutes % 60;
  if (h == 0) return '${m}m';
  return m == 0 ? '${h}h' : '${h}h ${m}m';
}

/// "1 mark" / "3 marks", with half marks shown as 1.5.
String tkMarksLabel(num v) {
  final s = v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);
  return '$s ${v == 1 ? 'mark' : 'marks'}';
}

/// "1 question" / "4 questions" — pass the singular and the plural.
String tkCount(int n, String one, String many) => '$n ${n == 1 ? one : many}';
