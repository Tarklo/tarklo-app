// CSV exports of the overview tables and of one student's report. Values are the server's,
// written as given.

import 'package:tarklo/api/api.dart';

import '../report_format.dart';

/// The overview as a spreadsheet: summary, weekly averages, chapters, question types,
/// the latest test's scores and the students who need a look.
String overviewCsv(ReportOverview o, {required String scope}) {
  final rows = <List<Object?>>[
    ['Tarklo report', scope],
    ['Period', '${isoDate(o.from)} to ${isoDate(o.to)}', '${o.weeks} weeks'],
    [],
    ['Summary'],
    ['Measure', 'Value', 'Change vs last month (pts)'],
    ['Average (%)', o.average, o.averageChange],
    ['Handed in on time (%)', o.onTimeRate, o.onTimeChange],
    ['Answers marked', o.answersMarked],
    ['Marked automatically', o.autoMarked],
    ['Students to watch', o.watchlist.length],
    [],
    ['Weekly average (%)'],
    ['Week starting', 'All classes', for (final c in o.classes) c.name],
    for (final w in o.weekly) [isoDate(w.weekStart), w.overall, for (final c in o.classes) _classAverage(w, c.id)],
    [],
    ['Chapters'],
    ['Chapter', 'Average (%)', 'Answers'],
    for (final c in o.chapters) [c.name, c.average, c.answered],
    [],
    ['Average by question type'],
    ['Type', 'Average (%)'],
    for (final t in questionTypeOrder) [t.label, o.byType.of(t)],
  ];
  final test = o.latestTest;
  if (test != null) {
    rows.addAll([
      [],
      ['Latest test', test.title, test.className, isoDate(test.dueAt)],
      ['Score (%)'],
      for (final s in test.scores) [s],
    ]);
  }
  rows.addAll([
    [],
    ['Students who need a look'],
    ['Student', 'Class', 'Average (%)', 'Points down', 'Trend (%)', 'Weakest chapter'],
    for (final s in o.watchlist) [s.student.name, s.className, s.average, s.drop, s.trend.map(_num).join(' / '), s.weakestChapter],
  ]);
  return toCsv(rows);
}

/// One student's report as a spreadsheet.
String studentCsv(StudentReport r, {required int weeks}) {
  final h = r.handIns;
  return toCsv([
    ['Student', r.student.name],
    ['Class', r.classInfo.name, r.classInfo.subject],
    ['Roll no', r.rollNo],
    ['Period', '$weeks weeks'],
    [],
    ['Average (%)', r.average],
    ['Class average (%)', r.classAverage],
    ['Change vs last month (pts)', r.averageChange],
    ['Handed in', h.total],
    ['On time', h.onTime],
    ['Late', h.late],
    ['Missing', h.missing],
    if (r.standing != null) ['Standing', '${r.standing!.rank} of ${r.standing!.of}'],
    [],
    ['Work'],
    ['Assignment', 'Due', 'Score (%)', 'Class average (%)', 'Status'],
    for (final w in r.work) [w.title, w.dueAt == null ? '' : isoDate(w.dueAt!), w.percent, w.classAverage, statusLabel(w.status)],
    [],
    ['Chapters'],
    ['Chapter', 'Score (%)', 'Class average (%)'],
    for (final c in r.chapters) [c.name, c.percent, c.classAverage],
    [],
    ['Marks lost by question type'],
    ['Type', 'Lost', 'Possible'],
    for (final l in r.lostMarks) [l.type.label, l.lost, l.possible],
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
