// The words and numbers on the Today page, worked out from HomeToday. Pure functions, so
// every empty and edge state can be tested without pumping widgets.

import 'dart:math' as math;

import '../../../api/api.dart';
import '../../../ui/tk_format.dart';

enum DayPart { morning, afternoon, evening }

/// 05:00–11:59 morning, 12:00–16:59 afternoon, otherwise evening (late marking included).
DayPart dayPartOf(int hour) {
  if (hour >= 5 && hour < 12) return DayPart.morning;
  if (hour >= 12 && hour < 17) return DayPart.afternoon;
  return DayPart.evening;
}

/// "Evening, Meera." — or just "Evening." when there is no name to use.
String greetingLine(DayPart part, String firstName) {
  final word = switch (part) {
    DayPart.morning => 'Morning',
    DayPart.afternoon => 'Afternoon',
    DayPart.evening => 'Evening',
  };
  final name = firstName.trim();
  return name.isEmpty ? '$word.' : '$word, $name.';
}

/// The first word of a display name; the part before "@" when the server fell back to an email.
String firstNameOf(String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) return '';
  final first = trimmed.split(RegExp(r'\s+')).first;
  return first.contains('@') ? first.split('@').first : first;
}

/// The greeting's second line as (lead-in, words under the marigold highlighter).
(String, String) deskLine(HomeToday today) {
  if (today.counts.classes == 0) return ("Let's ", 'get you set up.');
  if (openTasks(today.tasks) == 0) return ('The desk ', 'is clear.');
  return ("Let's ", 'clear the desk.');
}

int openTasks(HomeTasks t) => math.max(0, t.total - t.done);

/// (headline, line under it) beside the progress ring. Progress that ends: the evening is yours.
(String, String) progressCopy(HomeTasks t) {
  if (t.total <= 0) return ('Nothing on today', 'No marking or classes waiting. The evening is yours.');
  final done = math.min(t.done, t.total);
  final headline = '$done of ${t.total} done today';
  if (openTasks(t) == 0) return (headline, 'Nothing else is waiting. The evening is yours.');
  return (headline, '${minutesLeftLine(t.minutesLeft)} Then the evening is yours.');
}

/// "About 40 minutes left.", "About 1 h 20 min left."
String minutesLeftLine(int minutes) {
  if (minutes <= 0) return 'Only a few minutes left.';
  if (minutes == 1) return 'About 1 minute left.';
  if (minutes < 60) return 'About $minutes minutes left.';
  final h = minutes ~/ 60, m = minutes % 60;
  if (m == 0) return 'About $h ${h == 1 ? 'hour' : 'hours'} left.';
  return 'About $h h $m min left.';
}

// ---- Next up ----

String nextUpOverline(NextUp n) => n.estimateMinutes > 0 ? 'Up next · ${tkAbout(n.estimateMinutes)}' : 'Up next';

/// "Mark 9 written answers", or the hand-ins when nothing written is waiting.
String nextUpTitle(NextUp n) => n.writtenToMark > 0 ? 'Mark ${tkCount(n.writtenToMark, 'written answer', 'written answers')}' : 'Mark ${tkCount(n.toMark, 'hand-in', 'hand-ins')}';

/// "Ohm's law practice set · 10 B".
String nextUpContext(NextUp n) => [n.title.trim(), n.className.trim()].where((s) => s.isNotEmpty).join(' · ');

/// "9 hand-ins are waiting for you." — empty when the count is zero.
String nextUpWaiting(NextUp n) => switch (n.toMark) {
  <= 0 => '',
  1 => '1 hand-in is waiting for you.',
  final k => '$k hand-ins are waiting for you.',
};

/// The marking screen for this batch.
String markingRoute(NextUp n) => '/classes?class=${n.classId}&tab=assignments&assignment=${n.assignmentId}';

// ---- Zuro ----

String zuroQuestion(DayPart part) => part == DayPart.evening ? 'What should we make tonight?' : 'What should we make today?';

/// Up to three things to ask Zuro, drawn from the teacher's own day, then sensible defaults.
List<String> zuroSuggestions(HomeToday today) {
  final out = <String>[];
  void add(String s) {
    final t = s.trim();
    if (t.isNotEmpty && !out.contains(t)) out.add(t);
  }

  final needs = today.needsYou;
  if (needs != null && needs.chapter.trim().isNotEmpty) {
    add(needs.className.trim().isEmpty ? 'A 10-minute recap on ${needs.chapter.trim()}' : 'A 10-minute recap on ${needs.chapter.trim()} for ${needs.className.trim()}');
  }
  final next = today.nextUp;
  if (next != null && next.title.trim().isNotEmpty) add('Feedback drafts for ${next.title.trim()}');
  final sessions = today.tomorrow.sessions;
  if (sessions.isNotEmpty && sessions.first.title.trim().isNotEmpty) add('A warm-up quiz for ${sessions.first.title.trim()}');
  if (needs != null && needs.students.isNotEmpty) {
    final name = firstNameOf(needs.students.first.name);
    if (name.isNotEmpty) add('Report card for $name');
  }
  for (final s in const ['A 10-question practice set', 'A unit test from my banks', 'Report cards for a class']) {
    add(s);
  }
  return out.take(3).toList();
}

// ---- Tomorrow ----

bool sessionReady(Session s) => s.material.trim().isNotEmpty;

/// "3 classes, all ready", "3 classes, 2 ready", "2 classes to prepare", "No classes tomorrow".
String tomorrowHeadline(List<Session> sessions) {
  if (sessions.isEmpty) return 'No classes tomorrow';
  final n = sessions.length;
  final ready = sessions.where(sessionReady).length;
  final classes = tkCount(n, 'class', 'classes');
  if (ready == n) return n == 1 ? '1 class, ready' : '$classes, all ready';
  if (ready == 0) return '$classes to prepare';
  return '$classes, $ready ready';
}

/// "10 B · Physics".
String sessionLabel(Session s) => [s.className.trim(), s.subject.trim()].where((x) => x.isNotEmpty).join(' · ');

// ---- Doubts from Pilo ----

/// "6 students in 10 B asked about Q3", "Diya in 9 A asked about Q2", "4 open doubts from your
/// students", or "No open doubts". Phrased from the class and question only.
String doubtsHeadline(HomeDoubts d) {
  if (d.open <= 0) return 'No open doubts';
  final g = d.topGroup;
  if (g == null) return '${tkCount(d.open, 'open doubt', 'open doubts')} from your students';
  final cls = g.classInfo.name.trim();
  final n = g.students.isNotEmpty ? g.students.length : g.count;
  final who = n == 1 && g.students.isNotEmpty ? firstNameOf(g.students.first.name) : tkCount(n, 'student', 'students');
  final inClass = cls.isEmpty ? who : '$who in $cls';
  final where = g.where;
  if (where == null) return n == 1 ? '$inClass has a doubt' : '$inClass have doubts';
  return where.position > 0
      ? '$inClass asked about Q${where.position}'
      : '$inClass asked about ${where.assignmentTitle.trim().isEmpty ? 'the same question' : where.assignmentTitle.trim()}';
}

/// "Aarav, Sana, Dev, Ishaan".
String doubtsNames(HomeDoubts d) => d.students.map((s) => firstNameOf(s.name)).where((s) => s.isNotEmpty).join(', ');

/// The meter's label: "6 of 14 open doubts are on Lens practice, Q3", or "14 open doubts".
String doubtsMeterLabel(HomeDoubts d) {
  final g = d.topGroup;
  final total = tkCount(d.open, 'open doubt', 'open doubts');
  if (g == null || g.count >= d.open) {
    final title = g?.where?.assignmentTitle.trim() ?? '';
    return title.isEmpty ? total : '$total, on $title';
  }
  final where = g.where;
  final place = where == null
      ? 'from ${g.classInfo.name.trim()}'
      : 'on ${[where.assignmentTitle.trim(), if (where.position > 0) 'Q${where.position}'].where((x) => x.isNotEmpty).join(', ')}';
  return '${g.count} of $total are $place';
}

/// How much of the bar the top question fills (all of it with no group).
double doubtsShare(HomeDoubts d) {
  final g = d.topGroup;
  if (d.open <= 0) return 0;
  if (g == null) return 1;
  return (g.count / d.open).clamp(0.0, 1.0);
}

// ---- Given back ----

int weekAutoMarked(HomeWeek w) => w.days.fold(0, (sum, d) => sum + math.max(0, d.autoMarked));

/// The line under the big number.
String givenBackLine(HomeWeek w) {
  final auto = weekAutoMarked(w);
  if (auto == 0) return 'Objective answers are marked for you as they come in. The time adds up here.';
  final answers = tkCount(auto, 'answer', 'answers');
  if (w.estimatedMinutesSaved >= 180) return 'One whole evening, from $answers marked for you.';
  return 'From $answers marked for you.';
}

/// One column of the week chart, Monday to Sunday.
class WeekBar {
  const WeekBar({required this.date, required this.label, required this.value, required this.isToday, required this.isFuture});

  final DateTime date;

  /// "M" … "S", or "Today".
  final String label;

  /// Answers auto-marked that day.
  final int value;
  final bool isToday;

  /// Days after today have no bar yet.
  final bool isFuture;
}

/// Monday to Sunday of [today]'s week, with each day's auto-marked count (0 when the server sent none).
List<WeekBar> weekBars(HomeWeek w, DateTime today) {
  final day = DateTime(today.year, today.month, today.day);
  final monday = DateTime(day.year, day.month, day.day - (day.weekday - DateTime.monday));
  String key(DateTime d) => '${d.year}-${d.month}-${d.day}';
  final counts = <String, int>{};
  for (final d in w.days) {
    counts.update(key(d.date), (v) => v + d.autoMarked, ifAbsent: () => d.autoMarked);
  }
  const letters = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  return [
    for (var i = 0; i < 7; i++)
      () {
        final date = DateTime(monday.year, monday.month, monday.day + i);
        final isToday = date == day;
        return WeekBar(date: date, label: isToday ? 'Today' : letters[i], value: math.max(0, counts[key(date)] ?? 0), isToday: isToday, isFuture: date.isAfter(day));
      }(),
  ];
}
