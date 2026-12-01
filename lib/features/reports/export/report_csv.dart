// CSV exports of the overview tables and of one student's report. Values are the server's,
// written as given.

import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../report_format.dart';

/// The overview as a spreadsheet: summary, weekly averages, chapters, question types,
/// the latest test's scores and the students who need a look. Headings are in the language showing
/// now; the file is UTF-8 with a byte-order mark, so spreadsheet apps read every script.
String overviewCsv(ReportOverview o, {required String scope}) {
  final c = t.reports.csv;
  final rows = <List<Object?>>[
    [c.title, scope],
    [c.period, c.range(from: isoDate(o.from), to: isoDate(o.to)), t.reports.period.weeks(n: o.weeks)],
    [],
    [c.summary],
    [c.measure, c.value, c.change],
    [c.average, o.average, o.averageChange],
    [c.onTimeRate, o.onTimeRate, o.onTimeChange],
    [c.answersMarked, o.answersMarked],
    [c.autoMarked, o.autoMarked],
    [c.toWatch, o.watchlist.length],
    [],
    [c.weekly],
    [c.weekStarting, t.reports.filters.allClasses, for (final k in o.classes) k.name],
    for (final w in o.weekly) [isoDate(w.weekStart), w.overall, for (final k in o.classes) _classAverage(w, k.id)],
    [],
    [c.chapters],
    [c.chapter, c.average, c.answers],
    for (final ch in o.chapters) [ch.name, ch.average, ch.answered],
    [],
    [c.byType],
    [c.type, c.average],
    for (final q in questionTypeOrder) [q.text, o.byType.of(q)],
  ];
  final test = o.latestTest;
  if (test != null) {
    rows.addAll([
      [],
      [c.latestTest, test.title, test.className, isoDate(test.dueAt)],
      [c.score],
      for (final s in test.scores) [s],
    ]);
  }
  rows.addAll([
    [],
    [c.needLook],
    [c.student, c.className, c.average, c.pointsDown, c.trend, c.weakestChapter],
    for (final s in o.watchlist) [s.student.name, s.className, s.average, s.drop, s.trend.map(_num).join(' / '), s.weakestChapter],
  ]);
  return toCsv(rows);
}

/// One student's report as a spreadsheet.
String studentCsv(StudentReport r, {required int weeks}) {
  final c = t.reports.csv;
  final h = r.handIns;
  return toCsv([
    [c.student, r.student.name],
    [c.className, r.classInfo.name, r.classInfo.subject],
    [c.rollNo, r.rollNo],
    [c.period, t.reports.period.weeks(n: weeks)],
    [],
    [c.average, r.average],
    [c.classAverage, r.classAverage],
    [c.change, r.averageChange],
    [c.handedIn, h.total],
    [c.onTime, h.onTime],
    [c.late, h.late],
    [c.missing, h.missing],
    if (r.standing != null) [c.standing, c.standingOf(rank: r.standing!.rank, total: r.standing!.of)],
    [],
    [c.work],
    [c.assignment, c.due, c.score, c.classAverage, c.status],
    for (final w in r.work) [w.title, w.dueAt == null ? '' : isoDate(w.dueAt!), w.percent, w.classAverage, statusLabel(w.status)],
    [],
    [c.chapters],
    [c.chapter, c.score, c.classAverage],
    for (final ch in r.chapters) [ch.name, ch.percent, ch.classAverage],
    [],
    [c.lostByType],
    [c.type, c.lost, c.possible],
    for (final l in r.lostMarks) [l.type.text, l.lost, l.possible],
  ]);
}

double? _classAverage(WeeklyAverage w, int classId) {
  for (final c in w.byClass) {
    if (c.classId == classId) return c.average;
  }
  return null;
}

/// Rows to RFC 4180 CSV with CRLF line ends.
String toCsv(List<List<Object?>> rows) => rows.map((r) => r.map(_cell).join(',')).join('\r\n');

String _num(num v) => v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);

String _cell(Object? v) {
  if (v == null) return '';
  if (v is num) return _num(v);
  var s = v.toString();
  // Keep spreadsheet apps from running a name that starts like a formula.
  if (s.isNotEmpty && '=+-@'.contains(s[0])) s = "'$s";
  if (s.contains(RegExp(r'[",\r\n]'))) s = '"${s.replaceAll('"', '""')}"';
  return s;
}
