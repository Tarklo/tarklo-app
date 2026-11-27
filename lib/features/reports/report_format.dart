// Pure helpers for the Reports screen: periods, labels, binning and routes.
// Every metric comes from the server (CONTRACT §5); these only shape it for display.

import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:tarklo/api/api.dart';

/// One choice in the period menu.
class ReportPeriod {
  const ReportPeriod(this.weeks, this.label);

  final int weeks;
  final String label;

  String get hint => '$weeks weeks';
}

const reportPeriods = [ReportPeriod(4, 'Last month'), ReportPeriod(8, 'Last 2 months'), ReportPeriod(12, 'This term'), ReportPeriod(26, 'Last 6 months')];

const defaultWeeks = 12;

/// Server-accepted periods; anything else falls back to [defaultWeeks].
int normaliseWeeks(int? weeks) => reportPeriods.any((p) => p.weeks == weeks) ? weeks! : defaultWeeks;

/// "This term".
String periodLabel(int weeks) => reportPeriods.firstWhere((p) => p.weeks == weeks, orElse: () => ReportPeriod(weeks, 'Last $weeks weeks')).label;

/// "this term", for running text.
String periodPhrase(int weeks) => periodLabel(weeks).toLowerCase();

/// "1 Sep – 26 Nov".
String dateRange(DateTime from, DateTime to) {
  final f = DateFormat('d MMM');
  return '${f.format(from)} – ${f.format(to)}';
}

/// "2026-11-24", for files.
String isoDate(DateTime d) => DateFormat('yyyy-MM-dd').format(d);

/// "24 Nov".
String shortDate(DateTime d) => DateFormat('d MMM').format(d);

/// A change in percentage points: "+3 pts", "-2 pts", "No change".
String changeText(double change) {
  final r = change.round();
  if (r == 0) return 'No change';
  return '${r > 0 ? '+' : '-'}${r.abs()} ${r.abs() == 1 ? 'pt' : 'pts'}';
}

/// "Kabir" from "Kabir Mehta".
String firstName(String name) {
  final t = name.trim();
  if (t.isEmpty) return 'This student';
  return t.split(RegExp(r'\s+')).first;
}

/// "Kabir's".
String possessive(String name) => name.endsWith('s') ? "$name'" : "$name's";

/// "1st", "2nd", "23rd".
String ordinal(int n) {
  final mod100 = n % 100;
  if (mod100 >= 11 && mod100 <= 13) return '${n}th';
  return switch (n % 10) {
    1 => '${n}st',
    2 => '${n}nd',
    3 => '${n}rd',
    _ => '${n}th',
  };
}

/// Standing as the wireframe words it: "Top 20%" or "Lower 30%", in tens.
String standingLabel(Standing s) {
  if (s.of <= 0) return '–';
  final fromTop = s.rank / s.of * 100;
  if (fromTop <= 50) return 'Top ${math.max(10, (fromTop / 10 - 1e-9).ceil() * 10)}%';
  final fromBottom = (s.of - s.rank + 1) / s.of * 100;
  return 'Lower ${math.max(10, (fromBottom / 10 - 1e-9).ceil() * 10)}%';
}

/// Counts per 10-point band: index 0 = 0–9, …, index 9 = 90–100.
List<int> histogramBins(List<double> scores) {
  final bins = List<int>.filled(10, 0);
  for (final s in scores) {
    bins[(s.clamp(0, 100) ~/ 10).clamp(0, 9)]++;
  }
  return bins;
}

/// Mean of a list, or null when empty. Only used for the latest test's scores, which the
/// server sends raw.
double? meanOf(List<double> values) => values.isEmpty ? null : values.reduce((a, b) => a + b) / values.length;

/// The y range for a percent chart: [lo]–100 by default, widened in steps of 10 so every
/// value fits, never below 0.
({double lo, double hi}) percentRange(Iterable<double?> values, {double lo = 40, double hi = 100}) {
  var min = lo;
  for (final v in values) {
    if (v != null && v < min) min = v;
  }
  final low = math.max(0.0, (min / 10).floor() * 10.0);
  return (lo: math.min(lo, low), hi: hi);
}

/// Gridline values for [lo]–[hi]: every 20 points (every 10 when the range is narrow).
List<double> gridValues(double lo, double hi) {
  final step = hi - lo > 50 ? 20.0 : 10.0;
  final start = (lo / step).ceil() * step;
  return [for (var v = start; v <= hi + .001; v += step) v];
}

/// Which x labels to draw so neighbours stay at least [minGap] apart. Always keeps the last.
List<int> labelIndices(int count, double width, {double minGap = 52}) {
  if (count <= 0) return const [];
  if (count == 1) return const [0];
  final step = width / (count - 1);
  final stride = math.max(1, (minGap / math.max(step, 1)).ceil());
  final out = <int>[];
  for (var i = count - 1; i >= 0; i -= stride) {
    out.add(i);
  }
  return out.reversed.toList();
}

/// A lowercase, dash-separated piece of a file name.
String slug(String s) {
  final out = s.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-').replaceAll(RegExp(r'^-+|-+$'), '');
  return out.isEmpty ? 'report' : out;
}

/// The route for a reports selection. Weeks are only written when they differ from the default.
String reportsRoute({int? classId, String? studentId, int weeks = defaultWeeks}) {
  final q = <String, String>{
    if (classId != null) 'class': '$classId',
    if (studentId != null && studentId.isNotEmpty) 'student': studentId,
    if (weeks != defaultWeeks) 'weeks': '$weeks',
  };
  return Uri(path: '/reports', queryParameters: q.isEmpty ? null : q).toString();
}

/// True when nothing has been marked in the period, so the class view shows its empty state.
bool overviewIsEmpty(ReportOverview o) =>
    o.average == null && o.answersMarked == 0 && o.chapters.isEmpty && o.latestTest == null && o.watchlist.isEmpty && o.weekly.every((w) => w.overall == null);

/// Label for a submission status in the assignment list.
String statusLabel(SubmissionStatus s) => switch (s) {
  SubmissionStatus.handedIn => 'On time',
  SubmissionStatus.late => 'Late',
  SubmissionStatus.missing => 'Missing',
  SubmissionStatus.none => 'Not due yet',
};

/// Display order of the question types.
const questionTypeOrder = [QuestionType.mcq, QuestionType.msq, QuestionType.nat, QuestionType.subjective];
