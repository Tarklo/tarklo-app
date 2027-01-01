// Pure helpers for the student's Progress page: labels for the four numbers, the 8-week
// activity grid, where marks are lost, and the goal line. Progress is always against the
// student's own past: nothing here compares them with anyone else.

import 'package:material_ui/material_ui.dart';
import 'dart:math' as math;

import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

/// A chapter below this percent is a weak one and offers practice with Doodle.
const weakBelow = 66.0;

bool isWeakChapter(double? percent) => percent != null && percent < weakBelow;

/// A score at or above this percent is a good one.
const goodFrom = 80.0;

/// The fill for a score bar or ring: mint when good, marigold when middling, coral when weak.
/// Student screens never paint a score in the action colour, which is marigold there too.
Color scoreColor(TarkloColors tk, double percent) => percent >= goodFrom ? tk.mint : (percent >= weakBelow ? tk.marigold : tk.coral);

/// The filter label for a class: its subject, or its name when it has none. When two classes
/// share a subject, the class name follows ("Physics · 10 B").
String subjectLabel(ClassRef c, List<ClassRef> all) {
  final subject = c.subject.trim();
  if (subject.isEmpty) return c.name;
  final twins = all.where((o) => o.subject.trim().toLowerCase() == subject.toLowerCase()).length;
  return twins > 1 ? '$subject · ${c.name}' : subject;
}

/// "Up 6 points on the 3 months before", "Down 2 points…", "Same as…", or null without data.
String? averageChangeLabel(double? change) {
  if (change == null) return null;
  final n = change.round();
  final f = t.student.progress.numbers;
  if (n == 0) return f.changeSame;
  return n > 0 ? f.changeUp(n: n) : f.changeDown(n: n.abs());
}

/// "9 / 10" or "–" when nothing was due.
String onTimeValue(OnTimeStats s) => s.total == 0 ? '–' : '${s.onTime} / ${s.total}';

/// The line under the on-time number. Missed work is "Missed", never "overdue".
String onTimeNote(OnTimeStats s) {
  final f = t.student.progress.numbers;
  if (s.total == 0) return f.onTimeNone;
  if (s.missed > 0) return f.onTimeMissed(n: s.missed);
  if (s.onTime == s.total) return f.onTimeAll;
  return f.onTimeLate(n: s.total - s.onTime);
}

String daysLabel(int n) => t.student.progress.numbers.days(n: n);

/// The line under the streak.
String streakNote(Streak s) {
  final f = t.student.progress.numbers;
  if (s.current == 0 && s.best == 0) return f.streakNone;
  if (s.current >= s.best) return s.current == 0 ? f.streakToday : f.streakBest;
  return f.streakBestDays(days: daysLabel(s.best));
}

// ---- Activity grid ----

class ActivityCell {
  const ActivityCell({required this.date, required this.count, required this.level, this.inRange = true});

  final DateTime date;
  final int count;

  /// 0 (nothing) to 3 (a lot), against the student's own busiest day.
  final int level;

  /// False for days outside the 56 the server reports (shown as an empty slot).
  final bool inRange;
}

/// 0 for nothing, then 1–3 in thirds of the student's own busiest day.
int activityLevel(int count, int max) {
  if (count <= 0 || max <= 0) return 0;
  return (1 + ((count - 1) * 3) ~/ max).clamp(1, 3);
}

/// Eight week columns (Monday first, oldest week first) ending with the week of [today].
/// Days after today are left out (null); days before the server's range are empty slots.
List<List<ActivityCell?>> activityWeeks(List<ActivityDay> activity, DateTime today, {int weeks = 8}) {
  DateTime day(DateTime d) => DateTime(d.year, d.month, d.day);
  final end = day(today);
  final counts = <DateTime, int>{};
  for (final a in activity) {
    final d = day(a.date);
    counts[d] = (counts[d] ?? 0) + a.count;
  }
  final max = counts.values.fold<int>(0, math.max);
  final firstInRange = end.subtract(const Duration(days: 55));
  final monday = end.subtract(Duration(days: end.weekday - 1));
  final start = DateTime(monday.year, monday.month, monday.day - 7 * (weeks - 1));
  return [
    for (var w = 0; w < weeks; w++)
      [
        for (var d = 0; d < 7; d++)
          () {
            final date = DateTime(start.year, start.month, start.day + w * 7 + d);
            if (date.isAfter(end)) return null;
            final count = counts[date] ?? 0;
            return ActivityCell(date: date, count: count, level: activityLevel(count, max), inRange: !date.isBefore(firstInRange));
          }(),
      ],
  ];
}

/// "Tue, 24 Nov · 3 things done" for a cell's tooltip.
String activityTip(ActivityCell c) {
  final f = t.student.progress.activity;
  final what = c.count == 0 ? f.nothing : f.things(n: c.count);
  return '${tkDate(c.date)} · $what';
}

// ---- Where marks are lost ----

class LostShare {
  const LostShare({required this.type, required this.lost, required this.possible, required this.share});

  final QuestionType type;
  final double lost;
  final double possible;

  /// Percent of all lost marks (whole numbers that add up to 100).
  final int share;
}

/// Each question type's part of the marks lost, biggest first. Types with nothing lost drop out.
/// Shares are rounded so they add up to 100 (largest remainder).
List<LostShare> lostShares(List<LostMarks> lost) {
  final rows = lost.where((l) => l.lost > 0).toList();
  final total = rows.fold<double>(0, (a, l) => a + l.lost);
  if (total <= 0) return const [];
  final raw = [for (final l in rows) l.lost / total * 100];
  final floors = [for (final r in raw) r.floor()];
  var left = 100 - floors.fold<int>(0, (a, b) => a + b);
  final order = List.generate(rows.length, (i) => i)..sort((a, b) => (raw[b] - floors[b]).compareTo(raw[a] - floors[a]));
  for (final i in order) {
    if (left <= 0) break;
    floors[i]++;
    left--;
  }
  final out = [for (var i = 0; i < rows.length; i++) LostShare(type: rows[i].type, lost: rows[i].lost, possible: rows[i].possible, share: floors[i])];
  out.sort((a, b) => b.share != a.share ? b.share.compareTo(a.share) : b.lost.compareTo(a.lost));
  return out;
}

String timesLabel(int n) => t.student.progress.lost.times(n: n);

/// A question type's short name for the marks-lost list ("Numerical").
String lostTypeLabel(QuestionType type) {
  final f = t.student.progress.lost.types;
  return switch (type) {
    QuestionType.mcq => f.mcq,
    QuestionType.msq => f.msq,
    QuestionType.nat => f.nat,
    QuestionType.fillBlank => f.fillBlank,
    QuestionType.match => f.match,
    QuestionType.ordering => f.ordering,
    QuestionType.subjective => f.subjective,
  };
}

// ---- Goal ----

const goalMin = 40, goalMax = 100, goalStep = 5;

/// A first goal a little above where the student is: the next step of 5, at least 60.
int suggestedGoal(double? average) {
  if (average == null) return 75;
  final next = ((average / goalStep).floor() + 1) * goalStep;
  return next.clamp(60, goalMax);
}

/// The line under the goal bar.
String goalNote(double? average, int target, {String? subject}) {
  final f = t.student.progress.goal;
  if (average == null) return f.marksLater;
  final at = average.round();
  if (at >= target) return subject == null ? f.reached(at: at) : f.reachedIn(at: at, subject: subject);
  final gap = target - at;
  return subject == null ? f.toGo(n: gap, at: at) : f.toGoIn(n: gap, at: at, subject: subject);
}

/// A short x-axis label for a piece of work.
String shortTitle(String title, {int max = 12}) => title.length <= max ? title : '${title.substring(0, max - 1).trimRight()}…';
