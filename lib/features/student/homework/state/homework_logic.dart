// Pure rules for the student's Homework page: tabs, due groups, the week strip, selection and the
// URL. Kept apart from the widgets so they can be tested.

import '../../../../api/api.dart';
import '../../../../i18n/app_locale.dart';

/// The three lists. Missed work is never called "overdue".
enum HomeworkTab {
  todo('todo'),
  done('done'),
  missed('missed');

  const HomeworkTab(this.wire);

  final String wire;

  /// The tab's name in the language showing now.
  String get label => switch (this) {
    todo => t.student.homework.tabs.todo,
    done => t.student.homework.tabs.done,
    missed => t.student.homework.tabs.missed,
  };

  static HomeworkTab? fromWire(String? wire) {
    for (final t in values) {
      if (t.wire == wire) return t;
    }
    return null;
  }
}

/// Which list a piece of homework belongs to.
HomeworkTab tabOf(StudentAssignment a) => switch (a.status) {
  StudentAssignmentStatus.todo || StudentAssignmentStatus.inProgress => HomeworkTab.todo,
  StudentAssignmentStatus.handedIn || StudentAssignmentStatus.late || StudentAssignmentStatus.marked => HomeworkTab.done,
  StudentAssignmentStatus.missing => HomeworkTab.missed,
};

/// To-do work by when it's due.
enum DueGroup {
  today,
  thisWeek,
  later;

  /// The group's name in the language showing now.
  String get label => switch (this) {
    today => t.student.homework.groups.today,
    thisWeek => t.student.homework.groups.thisWeek,
    later => t.student.homework.groups.later,
  };
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Monday of [now]'s week, at midnight.
DateTime mondayOf(DateTime now) {
  final d = _day(now);
  return d.subtract(Duration(days: d.weekday - DateTime.monday));
}

/// Today, the rest of this week (to Sunday), or later (and work with no due date).
DueGroup dueGroupOf(DateTime? due, DateTime now) {
  if (due == null) return DueGroup.later;
  final local = due.toLocal();
  final today = _day(now);
  if (!_day(local).isAfter(today)) return DueGroup.today;
  final nextMonday = mondayOf(now).add(const Duration(days: 7));
  return local.isBefore(nextMonday) ? DueGroup.thisWeek : DueGroup.later;
}

int _byDueAsc(StudentAssignment a, StudentAssignment b) {
  final x = a.dueAt, y = b.dueAt;
  if (x == null && y == null) return a.id.compareTo(b.id);
  if (x == null) return 1;
  if (y == null) return -1;
  return x.compareTo(y);
}

/// [items] in [tab] (and [classId] when set): to-do soonest first; done and missed latest first.
List<StudentAssignment> itemsIn(List<StudentAssignment> items, HomeworkTab tab, {int? classId}) {
  final out = [
    for (final a in items)
      if (tabOf(a) == tab && (classId == null || a.classId == classId)) a,
  ];
  out.sort(tab == HomeworkTab.todo ? _byDueAsc : (a, b) => _byDueAsc(b, a));
  return out;
}

/// How many pieces each tab holds, after the class filter.
Map<HomeworkTab, int> tabCounts(List<StudentAssignment> items, {int? classId}) => {for (final t in HomeworkTab.values) t: itemsIn(items, t, classId: classId).length};

/// To-do work grouped Today / This week / Later, empty groups left out. Order inside a group is kept.
List<(DueGroup, List<StudentAssignment>)> groupTodo(List<StudentAssignment> todo, DateTime now) => [
  for (final g in DueGroup.values)
    if (todo.any((a) => dueGroupOf(a.dueAt, now) == g))
      (
        g,
        [
          for (final a in todo)
            if (dueGroupOf(a.dueAt, now) == g) a,
        ],
      ),
];

/// One day in the week strip with the work due on it.
class WeekDay {
  const WeekDay({required this.date, required this.isToday, required this.items});

  final DateTime date;
  final bool isToday;
  final List<StudentAssignment> items;
}

/// Monday to Sunday of this week, each with the work still open or missed that falls due on it.
List<WeekDay> weekStrip(List<StudentAssignment> items, DateTime now, {int? classId}) {
  final monday = mondayOf(now);
  final today = _day(now);
  return [
    for (var i = 0; i < 7; i++)
      () {
        final date = DateTime(monday.year, monday.month, monday.day + i);
        final due = [
          for (final a in items)
            if (a.dueAt != null && _day(a.dueAt!.toLocal()) == date && tabOf(a) != HomeworkTab.done && (classId == null || a.classId == classId)) a,
        ]..sort(_byDueAsc);
        return WeekDay(date: date, isToday: date == today, items: due);
      }(),
  ];
}

/// Missed work can still be handed in when the teacher accepts late work and its late deadline (if any)
/// hasn't passed.
bool canStillHandIn(StudentAssignment a, DateTime now) => a.status == StudentAssignmentStatus.missing && a.allowLate && (a.lateUntil == null || now.isBefore(a.lateUntil!));

/// The tab to show: the URL's, else the tab of the assignment in the URL, else To do.
HomeworkTab effectiveTab(List<StudentAssignment> items, {String? tab, int? assignmentId}) {
  final fromUrl = HomeworkTab.fromWire(tab);
  if (fromUrl != null) return fromUrl;
  if (assignmentId != null) {
    for (final a in items) {
      if (a.id == assignmentId) return tabOf(a);
    }
  }
  return HomeworkTab.todo;
}

/// The URL's class when the student is in it, else all classes.
int? effectiveClass(List<HomeworkClass> classes, int? classId) => classes.any((c) => c.id == classId) ? classId : null;

/// The chosen piece: the URL's when it is in the visible list, else the first one when [fallbackToFirst].
StudentAssignment? selectedIn(List<StudentAssignment> visible, int? assignmentId, {required bool fallbackToFirst}) {
  for (final a in visible) {
    if (a.id == assignmentId) return a;
  }
  return fallbackToFirst && visible.isNotEmpty ? visible.first : null;
}

/// `/student/homework?assignment=&tab=&class=`, leaving out what is unset (To do is the default tab).
String homeworkLocation({int? assignmentId, HomeworkTab? tab, int? classId}) {
  final q = <String, String>{
    if (assignmentId != null) 'assignment': '$assignmentId',
    if (tab != null && tab != HomeworkTab.todo) 'tab': tab.wire,
    if (classId != null) 'class': '$classId',
  };
  return Uri(path: '/student/homework', queryParameters: q.isEmpty ? null : q).toString();
}

/// One class in the filter: its id and the short name the student knows it by.
class HomeworkClass {
  const HomeworkClass({required this.id, required this.label});

  final int id;
  final String label;

  @override
  bool operator ==(Object other) => other is HomeworkClass && other.id == id && other.label == label;

  @override
  int get hashCode => Object.hash(id, label);
}

/// The filter's classes: by subject ("Physics") unless two share a subject, then by class name.
/// Classes the student left but still has homework from are added from the homework itself.
List<HomeworkClass> filterClasses(List<ClassSummary> classes, List<StudentAssignment> items) {
  final rows = <int, (String subject, String name)>{for (final c in classes) c.id: (c.subject.trim(), c.name)};
  for (final a in items) {
    rows.putIfAbsent(a.classId, () => (a.classSubject.trim(), a.className));
  }
  final subjects = <String, int>{};
  for (final r in rows.values) {
    if (r.$1.isNotEmpty) subjects[r.$1] = (subjects[r.$1] ?? 0) + 1;
  }
  final out = [for (final e in rows.entries) HomeworkClass(id: e.key, label: e.value.$1.isNotEmpty && subjects[e.value.$1] == 1 ? e.value.$1 : e.value.$2)]
    ..sort((a, b) => a.label.toLowerCase().compareTo(b.label.toLowerCase()));
  return out;
}
