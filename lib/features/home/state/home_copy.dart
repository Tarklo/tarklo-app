// The words and numbers on the Today page, worked out from HomeToday. Pure functions, so
// every empty and edge state can be tested without pumping widgets.

import 'dart:math' as math;

import '../../../api/api.dart';
import '../../../i18n/app_locale.dart';

enum DayPart { morning, afternoon, evening }

/// 05:00–11:59 morning, 12:00–16:59 afternoon, otherwise evening (late marking included).
DayPart dayPartOf(int hour) {
  if (hour >= 5 && hour < 12) return DayPart.morning;
  if (hour >= 12 && hour < 17) return DayPart.afternoon;
  return DayPart.evening;
}

/// "Evening, Meera." — or just "Evening." when there is no name to use.
String greetingLine(DayPart part, String firstName) {
  final g = t.home.greeting;
  final word = switch (part) {
    DayPart.morning => g.morning,
    DayPart.afternoon => g.afternoon,
    DayPart.evening => g.evening,
  };
  final name = firstName.trim();
  return name.isEmpty ? g.plain(part: word) : g.named(part: word, name: name);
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
  final g = t.home.greeting;
  if (today.counts.classes == 0) return ('${g.deskSetup.lead} ', g.deskSetup.marked);
  if (openTasks(today.tasks) == 0) return ('${g.deskClear.lead} ', g.deskClear.marked);
  return ('${g.deskBusy.lead} ', g.deskBusy.marked);
}

int openTasks(HomeTasks tasks) => math.max(0, tasks.total - tasks.done);

/// (headline, line under it) beside the progress ring. Progress that ends: the evening is yours.
(String, String) progressCopy(HomeTasks tasks) {
  final p = t.home.progress;
  if (tasks.total <= 0) return (p.nothingTitle, p.nothingLine);
  final done = math.min(tasks.done, tasks.total);
  final headline = p.doneToday(done: done, total: tasks.total);
  if (openTasks(tasks) == 0) return (headline, p.allDone);
  return (headline, p.thenEvening(left: minutesLeftLine(tasks.minutesLeft)));
}

/// "About 40 minutes left.", "About 1 h 20 min left."
String minutesLeftLine(int minutes) {
  final left = t.home.progress.left;
  if (minutes <= 0) return left.fewMinutes;
  if (minutes < 60) return left.minutes(n: minutes);
  final h = minutes ~/ 60, m = minutes % 60;
  if (m == 0) return left.hours(n: h);
  return left.hoursMinutes(h: h, m: m);
}

/// "about 15 min", "about 1 h 20 min".
String aboutMinutes(int minutes) {
  final f = t.home.format.about;
  if (minutes < 60) return f.minutes(n: minutes);
  final h = minutes ~/ 60, m = minutes % 60;
  return m == 0 ? f.hours(h: h) : f.hoursMinutes(h: h, m: m);
}

/// "4h 20m" for compact durations.
String durationShort(int minutes) {
  final f = t.home.format.duration;
  final h = minutes ~/ 60, m = minutes % 60;
  if (h == 0) return f.minutes(m: m);
  return m == 0 ? f.hours(h: h) : f.hoursMinutes(h: h, m: m);
}

// ---- Next up ----

String nextUpOverline(NextUp n) => n.estimateMinutes > 0 ? t.home.nextUp.overlineAbout(about: aboutMinutes(n.estimateMinutes)) : t.home.nextUp.overline;

/// "Mark 9 written answers", or the hand-ins when nothing written is waiting.
String nextUpTitle(NextUp n) => n.writtenToMark > 0 ? t.home.nextUp.markWritten(n: n.writtenToMark) : t.home.nextUp.markHandIns(n: n.toMark);

/// "Ohm's law practice set · 10 B".
String nextUpContext(NextUp n) => [n.title.trim(), n.className.trim()].where((s) => s.isNotEmpty).join(' · ');

/// "9 hand-ins are waiting for you." — empty when the count is zero.
String nextUpWaiting(NextUp n) => n.toMark <= 0 ? '' : t.home.nextUp.waiting(n: n.toMark);

/// The marking screen for this batch.
String markingRoute(NextUp n) => '/classes?class=${n.classId}&tab=assignments&assignment=${n.assignmentId}';

// ---- Folio ----

String folioQuestion(DayPart part) => part == DayPart.evening ? t.home.folio.questionTonight : t.home.folio.questionToday;

/// Up to three things to ask Folio, drawn from the teacher's own day, then sensible defaults.
List<String> folioSuggestions(HomeToday today) {
  final out = <String>[];
  void add(String s) {
    final line = s.trim();
    if (line.isNotEmpty && !out.contains(line)) out.add(line);
  }

  final z = t.home.folio.suggest;
  final needs = today.needsYou;
  if (needs != null && needs.chapter.trim().isNotEmpty) {
    add(needs.className.trim().isEmpty ? z.recap(chapter: needs.chapter.trim()) : z.recapFor(chapter: needs.chapter.trim(), className: needs.className.trim()));
  }
  final next = today.nextUp;
  if (next != null && next.title.trim().isNotEmpty) add(z.feedback(title: next.title.trim()));
  final sessions = today.tomorrow.sessions;
  if (sessions.isNotEmpty && sessions.first.title.trim().isNotEmpty) add(z.warmUp(title: sessions.first.title.trim()));
  if (needs != null && needs.students.isNotEmpty) {
    final name = firstNameOf(needs.students.first.name);
    if (name.isNotEmpty) add(z.reportCard(name: name));
  }
  for (final s in z.defaults) {
    add(s);
  }
  return out.take(3).toList();
}

// ---- Tomorrow ----

bool sessionReady(Session s) => s.material.trim().isNotEmpty;

/// "3 classes, all ready", "3 classes, 2 ready", "2 classes to prepare", "No classes tomorrow".
String tomorrowHeadline(List<Session> sessions) {
  final h = t.home.tomorrow.headline;
  if (sessions.isEmpty) return h.none;
  final n = sessions.length;
  final ready = sessions.where(sessionReady).length;
  if (ready == n) return h.allReady(n: n);
  if (ready == 0) return h.toPrepare(n: n);
  return h.someReady(n: n, ready: ready);
}

/// "10 B · Physics".
String sessionLabel(Session s) => [s.className.trim(), s.subject.trim()].where((x) => x.isNotEmpty).join(' · ');

// ---- Doubts from Doodle ----

/// "6 students in 10 B asked about Q3", "Diya in 9 A asked about Q2", "4 open doubts from your
/// students", or "No open doubts". Phrased from the class and question only.
String doubtsHeadline(HomeDoubts d) {
  final h = t.home.doubts.headline;
  if (d.open <= 0) return h.none;
  final g = d.topGroup;
  if (g == null) return h.fromStudents(n: d.open);
  final cls = g.classInfo.name.trim();
  final n = g.students.isNotEmpty ? g.students.length : g.count;
  final who = n == 1 && g.students.isNotEmpty ? h.whoName(name: firstNameOf(g.students.first.name)) : h.whoCount(n: n);
  final inClass = cls.isEmpty ? who : h.inClass(who: who, className: cls);
  final where = g.where;
  if (where == null) return n == 1 ? h.hasOne(who: inClass) : h.hasMany(who: inClass);
  return where.position > 0
      ? h.askedQ(who: inClass, q: where.position)
      : h.askedTitle(who: inClass, title: where.assignmentTitle.trim().isEmpty ? h.sameQuestion : where.assignmentTitle.trim());
}

/// "Aarav, Sana, Dev, Ishaan".
String doubtsNames(HomeDoubts d) => d.students.take(4).map((s) => firstNameOf(s.name)).where((s) => s.isNotEmpty).join(', ');

/// The meter's label: "6 of 14 open doubts are on Lens practice, Q3", or "14 open doubts".
String doubtsMeterLabel(HomeDoubts d) {
  final m = t.home.doubts.meter;
  final g = d.topGroup;
  final total = m.total(n: d.open);
  if (g == null || g.count >= d.open) {
    final title = g?.where?.assignmentTitle.trim() ?? '';
    return title.isEmpty ? total : m.onTitle(total: total, title: title);
  }
  final where = g.where;
  if (where == null) return m.fromClass(n: g.count, total: total, className: g.classInfo.name.trim());
  final place = [where.assignmentTitle.trim(), if (where.position > 0) 'Q${where.position}'].where((x) => x.isNotEmpty).join(', ');
  return m.onPlace(n: g.count, total: total, place: place);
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
  final g = t.home.givenBack;
  final auto = weekAutoMarked(w);
  if (auto == 0) return g.none;
  if (w.estimatedMinutesSaved >= 180) return g.evening(n: auto);
  return g.from(n: auto);
}

/// One column of the week chart, Monday to Sunday.
class WeekBar {
  const WeekBar({required this.date, required this.label, required this.value, required this.isToday, required this.isFuture});

  final DateTime date;

  /// "M" … "S", or "Today" (each in the language showing now).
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
  final letters = t.home.givenBack.letters;
  return [
    for (var i = 0; i < 7; i++)
      () {
        final date = DateTime(monday.year, monday.month, monday.day + i);
        final isToday = date == day;
        return WeekBar(date: date, label: isToday ? t.home.givenBack.today : letters[i], value: math.max(0, counts[key(date)] ?? 0), isToday: isToday, isFuture: date.isAfter(day));
      }(),
  ];
}
