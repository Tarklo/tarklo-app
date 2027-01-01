// Pure helpers for the Classes screen: URL building, grouping, labels, marks maths and CSV.

import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/tk_format.dart';

/// The tabs of a class, with their `tab=` query values.
enum ClassTab {
  stream('stream'),
  assignments('assignments'),
  students('students'),
  attendance('attendance'),
  marks('marks'),
  materials('materials');

  const ClassTab(this.wire);

  final String wire;

  static ClassTab fromWire(String? wire) => values.firstWhere((t) => t.wire == wire, orElse: () => stream);
}

/// `/classes?class=4&tab=assignments&assignment=9`. Stream is the default tab and is left out;
/// [assignmentId] only travels with the Assignments tab.
String classesLocation({int? classId, ClassTab tab = ClassTab.stream, int? assignmentId}) {
  final query = <String, String>{
    if (classId != null) 'class': '$classId',
    if (classId != null && tab != ClassTab.stream) 'tab': tab.wire,
    if (classId != null && tab == ClassTab.assignments && assignmentId != null) 'assignment': '$assignmentId',
  };
  return Uri(path: '/classes', queryParameters: query.isEmpty ? null : query).toString();
}

/// "K4X92Q" → "K4X 92Q".
String splitJoinCode(String code) => code.length == 6 ? '${code.substring(0, 3)} ${code.substring(3)}' : code;

/// "4 MCQ, 3 numerical, 1 written, 2 blanks, 1 group".
String typeMixLabel(TypeMix mix) {
  final parts = [
    if (mix.mcq > 0) t.classes.typeMix.mcq(n: mix.mcq),
    if (mix.msq > 0) t.classes.typeMix.msq(n: mix.msq),
    if (mix.nat > 0) t.classes.typeMix.nat(n: mix.nat),
    if (mix.subjective > 0) t.classes.typeMix.subjective(n: mix.subjective),
    if (mix.fillBlank > 0) t.classes.typeMix.fillBlank(n: mix.fillBlank),
    if (mix.match > 0) t.classes.typeMix.match(n: mix.match),
    if (mix.ordering > 0) t.classes.typeMix.ordering(n: mix.ordering),
    if (mix.group > 0) t.classes.typeMix.group(n: mix.group),
  ];
  return parts.isEmpty ? t.classes.typeMix.none : parts.join(', ');
}

enum AssignmentGroup {
  toMark,
  comingUp,
  done,
  drafts;

  String get label => switch (this) {
    toMark => t.classes.labels.group.toMark,
    comingUp => t.classes.labels.group.comingUp,
    done => t.classes.labels.group.done,
    drafts => t.classes.labels.group.drafts,
  };
}

/// To mark (oldest due first), Coming up (soonest first), Done (latest first), then Drafts.
/// Empty groups are left out.
List<(AssignmentGroup, List<AssignmentSummary>)> groupAssignments(List<AssignmentSummary> items) {
  final far = DateTime(9999);
  int byDue(AssignmentSummary a, AssignmentSummary b) => (a.dueAt ?? far).compareTo(b.dueAt ?? far);
  final toMark = items.where((a) => a.status == AssignmentStatus.toMark).toList()..sort(byDue);
  final comingUp = items.where((a) => a.status == AssignmentStatus.comingUp).toList()..sort(byDue);
  final done = items.where((a) => a.status == AssignmentStatus.done).toList()..sort((a, b) => byDue(b, a));
  final drafts = items.where((a) => a.status == AssignmentStatus.draft).toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  return [
    if (toMark.isNotEmpty) (AssignmentGroup.toMark, toMark),
    if (comingUp.isNotEmpty) (AssignmentGroup.comingUp, comingUp),
    if (done.isNotEmpty) (AssignmentGroup.done, done),
    if (drafts.isNotEmpty) (AssignmentGroup.drafts, drafts),
  ];
}

/// Students who haven't handed in yet.
int notHandedIn(AssignmentSummary a) => math.max(0, a.studentCount - a.handedIn);

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// "Due today", "Due tomorrow", "Due in 3 days" for work that is coming up.
String dueInLabel(DateTime? due, {DateTime? now}) {
  final f = t.classes.format.due;
  if (due == null) return f.none;
  final days = _day(due).difference(_day(now ?? DateTime.now())).inDays;
  if (days <= 0) return f.today;
  if (days == 1) return f.tomorrow;
  return f.inDays(days: days);
}

/// Pinned posts first, then newest first.
List<Post> sortPosts(Iterable<Post> posts) => posts.toList()
  ..sort((a, b) {
    if (a.pinned != b.pinned) return a.pinned ? -1 : 1;
    return b.createdAt.compareTo(a.createdAt);
  });

/// The assignment Folio offers to nudge about: the soonest one coming up that some students
/// haven't handed in.
AssignmentSummary? nudgeTarget(List<AssignmentSummary> items) {
  final open = items.where((a) => a.status == AssignmentStatus.comingUp && a.dueAt != null && a.studentCount > 0 && notHandedIn(a) > 0).toList()
    ..sort((a, b) => a.dueAt!.compareTo(b.dueAt!));
  return open.isEmpty ? null : open.first;
}

/// Rounds to the nearest half mark.
double roundHalf(double v) => (v * 2).round() / 2;

/// A starting mark from the ticked marking points: equal weight per point, in half marks.
double scoreFromCriteria({required int met, required int total, required int points}) {
  if (total <= 0 || points <= 0) return 0;
  return roundHalf(points * met.clamp(0, total) / total).clamp(0, points.toDouble()).toDouble();
}

/// Students whose marks are complete but not yet released.
int releasableCount(AssignmentDetail d) =>
    d.students.where((s) => s.score != null && !s.released && s.toMark == 0 && (s.status == SubmissionStatus.handedIn || s.status == SubmissionStatus.late)).length;

/// Students matching [query] by name, roll number or email.
List<ClassStudent> filterStudents(List<ClassStudent> students, String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return students;
  return students.where((s) => s.student.name.toLowerCase().contains(q) || s.rollNo.toLowerCase().contains(q) || s.email.toLowerCase().contains(q)).toList();
}

/// Splits [text] into runs, marking the ones that match [query] (case-insensitive).
List<(String, bool)> highlightParts(String text, String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return [(text, false)];
  final lower = text.toLowerCase();
  final out = <(String, bool)>[];
  var i = 0;
  while (i < text.length) {
    final hit = lower.indexOf(q, i);
    if (hit < 0) {
      out.add((text.substring(i), false));
      break;
    }
    if (hit > i) out.add((text.substring(i, hit), false));
    out.add((text.substring(hit, hit + q.length), true));
    i = hit + q.length;
  }
  return out;
}

/// What a marks-grid cell shows.
enum MarksCellKind { score, toMark, missing, notIn }

MarksCellKind cellKind(MarksCell c) {
  if (c.score != null) return MarksCellKind.score;
  return switch (c.status) {
    SubmissionStatus.missing => MarksCellKind.missing,
    SubmissionStatus.none => MarksCellKind.notIn,
    _ => MarksCellKind.toMark,
  };
}

/// The cell's percent (0–100), from the server or worked out from the score.
double? cellPercent(MarksCell c, int points) {
  if (c.percent != null) return c.percent;
  if (c.score == null || points <= 0) return null;
  return c.score! / points * 100;
}

/// Mean of a column, in percent or in marks; null when nothing is marked.
double? columnAverage(MarksGrid grid, int column, {required bool percent}) {
  if (column < 0 || column >= grid.assignments.length) return null;
  final points = grid.assignments[column].points;
  final values = <double>[
    for (final row in grid.rows)
      if (column < row.cells.length) ?(percent ? cellPercent(row.cells[column], points) : row.cells[column].score),
  ];
  if (values.isEmpty) return null;
  return values.reduce((a, b) => a + b) / values.length;
}

String _num(double v) => v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);

/// One CSV field, quoted when it holds a comma, quote or line break.
String csvField(String v) => RegExp(r'[",\r\n]').hasMatch(v) ? '"${v.replaceAll('"', '""')}"' : v;

/// The marks grid as CSV: roll no, student, one column per assignment, average; then the class average.
String marksCsv(MarksGrid grid, {required bool percent}) {
  String cell(MarksCell c, int points) => switch (cellKind(c)) {
    MarksCellKind.score => percent ? _num(roundTo1(cellPercent(c, points) ?? 0)) : _num(c.score!),
    MarksCellKind.toMark => t.classes.csv.toMark,
    MarksCellKind.missing => t.classes.csv.missing,
    MarksCellKind.notIn => '',
  };
  final csv = t.classes.csv;
  final unit = percent ? '%' : csv.unitMarks;
  final header = [csv.rollNo, csv.student, for (final a in grid.assignments) percent ? '${a.title} (%)' : csv.columnMarks(title: a.title, points: a.points), csv.average];
  final lines = <List<String>>[
    header,
    for (final row in grid.rows)
      [
        row.rollNo,
        row.student.name,
        for (var i = 0; i < grid.assignments.length; i++) i < row.cells.length ? cell(row.cells[i], grid.assignments[i].points) : '',
        row.average == null ? '' : _num(roundTo1(row.average!)),
      ],
    [
      '',
      csv.classAverage(unit: unit),
      for (var i = 0; i < grid.assignments.length; i++) _avgText(columnAverage(grid, i, percent: percent)),
      grid.classAverage == null ? '' : _num(roundTo1(grid.classAverage!)),
    ],
  ];
  return '${lines.map((l) => l.map(csvField).join(',')).join('\r\n')}\r\n'; // i18n-ignore
}

String _avgText(double? v) => v == null ? '' : _num(roundTo1(v));

double roundTo1(double v) => (v * 10).round() / 10;

/// "10 B" → "10-b-marks.csv".
String marksFileName(String className) {
  final slug = className.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-').replaceAll(RegExp(r'^-+|-+$'), '');
  return '${slug.isEmpty ? 'class' : slug}-marks.csv'; // i18n-ignore
}

/// First name for chips and toasts.
String firstName(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  return parts.isEmpty || parts.first.isEmpty ? name : parts.first;
}

/// Due presets for assigning a draft: tomorrow, in 3 days and in a week, each at 17:00.
List<(String, DateTime)> duePresets({DateTime? now}) {
  final n = now ?? DateTime.now();
  DateTime at(int days) => DateTime(n.year, n.month, n.day + days, 17);
  return [(t.classes.format.preset.tomorrow, at(1)), (t.classes.format.preset.in3Days, at(3)), (t.classes.format.preset.inAWeek, at(7))];
}

// ---- Attendance ----

/// The session segment's label: "Today · 10:00" (with a session), "Today", "Tue" within the last
/// week, else "Tue, 24 Nov".
String attendanceDayLabel(AttendanceDay day, {DateTime? now}) {
  final today = _day(now ?? DateTime.now());
  final d = _day(day.date);
  final diff = today.difference(d).inDays;
  final session = day.session;
  if (diff == 0) return session == null ? t.classes.format.relDay.today : t.classes.format.todayAt(time: tkTime(session.startsAt.toLocal()));
  if (diff > 0 && diff < 7) return DateFormat('EEE').format(d);
  return tkDate(d);
}

bool sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

/// Counts worked out from the rows (after an optimistic change).
AttendanceCounts countAttendance(List<AttendanceRow> rows) {
  var p = 0, l = 0, a = 0, u = 0;
  for (final r in rows) {
    switch (r.status) {
      case AttendanceStatus.present:
        p++;
      case AttendanceStatus.late:
        l++;
      case AttendanceStatus.absent:
        a++;
      case null:
        u++;
    }
  }
  return AttendanceCounts(present: p, late: l, absent: a, unmarked: u);
}

/// [sheet] with [overrides] (student id → status) laid over its rows, counts recomputed.
AttendanceSheet overlayAttendance(AttendanceSheet sheet, Map<String, AttendanceStatus> overrides) {
  if (overrides.isEmpty) return sheet;
  final rows = [
    for (final r in sheet.rows)
      if (overrides[r.student.id] case final s?) AttendanceRow(student: r.student, rollNo: r.rollNo, status: s, monthRate: r.monthRate, last5: r.last5) else r,
  ];
  return AttendanceSheet(date: sheet.date, session: sheet.session, counts: countAttendance(rows), rows: rows);
}

// ---- Assignments ----

/// "Late work until Fri, 27 Nov, 17:00", "Late work accepted", or null when late work is off.
String? lateWorkLabel(AssignmentDetail d) {
  if (!d.allowLate) return null;
  final until = d.lateUntil;
  if (until == null) return t.classes.format.lateWork.accepted;
  final local = until.toLocal();
  return t.classes.format.lateWork.until(date: tkDate(local), time: tkTime(local));
}
