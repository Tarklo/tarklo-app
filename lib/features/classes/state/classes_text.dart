// The words the Classes screens build in code: labels for model enums that live in lib/api, relative
// days, "5 min ago" and mark counts. They read the language showing now, so call them while drawing.

import 'package:intl/intl.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/tk_format.dart';

extension AttendanceStatusText on AttendanceStatus {
  String get text => switch (this) {
    AttendanceStatus.present => t.classes.labels.attendance.present,
    AttendanceStatus.late => t.classes.labels.attendance.late,
    AttendanceStatus.absent => t.classes.labels.attendance.absent,
  };
}

extension AssignmentKindText on AssignmentKind {
  String get text => switch (this) {
    AssignmentKind.practice => t.classes.labels.kind.practice,
    AssignmentKind.worksheet => t.classes.labels.kind.worksheet,
    AssignmentKind.test => t.classes.labels.kind.test,
    AssignmentKind.quiz => t.classes.labels.kind.quiz,
    AssignmentKind.practiceSet => t.classes.labels.kind.practiceSet,
  };
}

extension ItemTypeText on ItemType {
  String get text => switch (questionType) {
    null => t.classes.labels.type.group,
    QuestionType.mcq => t.classes.labels.type.mcq,
    QuestionType.msq => t.classes.labels.type.msq,
    QuestionType.nat => t.classes.labels.type.nat,
    QuestionType.subjective => t.classes.labels.type.subjective,
    QuestionType.fillBlank => t.classes.labels.type.fillBlank,
    QuestionType.match => t.classes.labels.type.match,
    QuestionType.ordering => t.classes.labels.type.ordering,
  };
}

extension PresetText on Preset {
  String get text => switch (this) {
    Preset.none => '',
    Preset.trueFalse => t.classes.labels.preset.trueFalse,
    Preset.assertionReason => t.classes.labels.preset.assertionReason,
    Preset.essay => t.classes.labels.preset.essay,
  };
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// "Today", "Tomorrow", "Yesterday", a weekday within the week ("Thu"), else "24 Nov".
String classesRelDay(DateTime d, {DateTime? now}) {
  final diff = _day(d).difference(_day(now ?? DateTime.now())).inDays;
  final f = t.classes.format.relDay;
  if (diff == 0) return f.today;
  if (diff == 1) return f.tomorrow;
  if (diff == -1) return f.yesterday;
  if (diff.abs() < 7) return DateFormat('EEE').format(d);
  return DateFormat('d MMM').format(d);
}

/// For a due date: "Due tomorrow, 17:00", "Due Thu 27 Nov". Never says "overdue".
String classesDue(DateTime? d, {DateTime? now}) {
  final f = t.classes.format.due;
  if (d == null) return f.none;
  final diff = _day(d).difference(_day(now ?? DateTime.now())).inDays;
  if (diff == 0) return f.todayAt(time: tkTime(d));
  if (diff == 1) return f.tomorrowAt(time: tkTime(d));
  if (diff == -1) return f.closedYesterday;
  return diff < 0 ? f.closed(date: tkDate(d)) : f.on(date: tkDate(d));
}

/// "12 min ago", "2 h ago", "Yesterday", "24 Nov".
String classesAgo(DateTime d, {DateTime? now}) {
  final n = now ?? DateTime.now();
  final diff = n.difference(d);
  final f = t.classes.format.ago;
  if (diff.inMinutes < 1) return f.now;
  if (diff.inMinutes < 60) return f.minutes(n: diff.inMinutes);
  if (diff.inHours < 24 && _day(d) == _day(n)) return f.hours(n: diff.inHours);
  return classesRelDay(d, now: n);
}

/// "1 mark" / "3 marks", with half marks shown as 1.5.
String classesMarks(num v) => t.classes.counts.mark(n: v == v.roundToDouble() ? v.toInt() : v);
