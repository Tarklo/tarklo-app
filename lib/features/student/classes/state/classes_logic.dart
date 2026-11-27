// Pure helpers for the student's Classes screen: tabs and the URL, subject looks, counts,
// classwork order and status, the timetable summary and the join code.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

const loadClassesError = "Couldn't load your classes. Check your connection and try again.";
const noClassForCode = 'No class with that code. Check it with your teacher.';
const codeTooShort = 'Type all 6 letters of the code.';

/// The class page's tabs, as they appear in `?tab=`.
enum StudentClassTab {
  stream('stream', 'Stream', LucideIcons.messagesSquare),
  classwork('classwork', 'Classwork', LucideIcons.clipboardList),
  materials('materials', 'Materials', LucideIcons.folderOpen),
  people('people', 'People', LucideIcons.users);

  const StudentClassTab(this.wire, this.label, this.icon);

  final String wire;
  final String label;
  final IconData icon;

  static StudentClassTab fromWire(String? wire) => values.firstWhere((t) => t.wire == wire, orElse: () => stream);
}

/// `/student/classes?class=4&tab=materials`. Stream is the default tab and stays out of the URL.
String studentClassesLocation({int? classId, StudentClassTab tab = StudentClassTab.stream, String? code}) {
  final q = <String, String>{
    if (classId != null) 'class': '$classId',
    if (classId != null && tab != StudentClassTab.stream) 'tab': tab.wire,
    if (code != null && code.isNotEmpty) 'code': code,
  };
  return Uri(path: '/student/classes', queryParameters: q.isEmpty ? null : q).toString();
}

/// A subject's icon and pen.
class SubjectLook {
  const SubjectLook(this.icon, this.tone);

  final IconData icon;
  final TkTone tone;
}

/// Physics is cobalt, maths mint, chemistry coral (the wireframe's pens); other subjects get a
/// fitting icon and a pen that stays the same for the same subject. Marigold stays with Pilo.
SubjectLook subjectLook(String subject) {
  final s = subject.trim().toLowerCase();
  bool has(List<String> words) => words.any(s.contains);
  if (has(['physic'])) return const SubjectLook(LucideIcons.zap, TkTone.cobalt);
  if (has(['math', 'algebra', 'geometry'])) return const SubjectLook(LucideIcons.sigma, TkTone.mint);
  if (has(['chem'])) return const SubjectLook(LucideIcons.flaskConical, TkTone.coral);
  if (has(['bio', 'life science'])) return const SubjectLook(LucideIcons.leaf, TkTone.mint);
  if (has(['science', 'evs'])) return const SubjectLook(LucideIcons.flaskConical, TkTone.cobalt);
  if (has(['history', 'civics', 'social', 'politic'])) return const SubjectLook(LucideIcons.landmark, TkTone.coral);
  if (has(['geo'])) return const SubjectLook(LucideIcons.earth, TkTone.mint);
  if (has(['computer', 'coding', 'programming', 'informatics', ' it'])) return const SubjectLook(LucideIcons.code, TkTone.cobalt);
  if (has(['account', 'econom', 'commerce', 'business'])) return const SubjectLook(LucideIcons.calculator, TkTone.mint);
  if (has(['music'])) return const SubjectLook(LucideIcons.music, TkTone.coral);
  if (has(['art', 'drawing'])) return const SubjectLook(LucideIcons.palette, TkTone.coral);
  if (has(['sport', 'physical education', ' pe'])) return const SubjectLook(LucideIcons.dumbbell, TkTone.mint);
  if (has(['english', 'hindi', 'tamil', 'marathi', 'sanskrit', 'french', 'german', 'language', 'literature'])) {
    return const SubjectLook(LucideIcons.languages, TkTone.cobalt);
  }
  const pens = [TkTone.cobalt, TkTone.mint, TkTone.coral];
  var h = 0;
  for (final c in s.codeUnits) {
    h = (h * 31 + c) & 0x7fffffff;
  }
  return SubjectLook(LucideIcons.bookOpen, pens[h % pens.length]);
}

/// "Physics · 10 B", or just the class name when it has no subject.
String classTitle(String name, String subject) {
  final n = name.trim(), s = subject.trim();
  if (s.isEmpty || n.toLowerCase().contains(s.toLowerCase())) return n;
  return '$s · $n';
}

String teacherOf(ClassSummary k) => k.teacherName.trim().isNotEmpty ? k.teacherName.trim() : k.teacher.name;

/// Work the student can still start or carry on with.
bool isOpenWork(StudentAssignment a) => a.status == StudentAssignmentStatus.todo || a.status == StudentAssignmentStatus.inProgress;

int toDoCount(List<StudentAssignment> all, int classId) => all.where((a) => a.classId == classId && isOpenWork(a)).length;

/// "2 to do" or "All done".
String toDoLabel(int n) => n == 0 ? 'All done' : '$n to do';

int _byDue(StudentAssignment a, StudentAssignment b) {
  final x = a.dueAt, y = b.dueAt;
  if (x == null && y == null) return a.title.compareTo(b.title);
  if (x == null) return 1;
  if (y == null) return -1;
  return x.compareTo(y);
}

/// The class's open work, soonest first.
List<StudentAssignment> comingUp(List<StudentAssignment> all, int classId) => all.where((a) => a.classId == classId && isOpenWork(a)).toList()..sort(_byDue);

/// Every piece of the class's work: open work soonest first, then the rest newest first.
List<StudentAssignment> classworkFor(List<StudentAssignment> all, int classId) {
  final mine = all.where((a) => a.classId == classId).toList();
  final open = mine.where(isOpenWork).toList()..sort(_byDue);
  final rest = mine.where((a) => !isOpenWork(a)).toList()..sort((a, b) => _byDue(b, a));
  return [...open, ...rest];
}

/// "Worksheet · 10 questions · 20 marks".
String classworkMeta(StudentAssignment a) =>
    [a.kind.label, if (a.questionCount > 0) tkCount(a.questionCount, 'question', 'questions'), if (a.points > 0) tkMarksLabel(a.points)].join(' · ');

/// How a piece of work stands for the student. Calm words only: never "overdue".
class WorkStatus {
  const WorkStatus(this.label, this.icon, this.tone, {this.mono = false, this.note});

  final String label;
  final IconData icon;
  final TkTone tone;
  final bool mono;

  /// A line under the title (what they can still do with missed work).
  final String? note;
}

WorkStatus workStatus(StudentAssignment a, {DateTime? now}) {
  final n = now ?? DateTime.now();
  switch (a.status) {
    case StudentAssignmentStatus.todo:
      return const WorkStatus('To do', LucideIcons.circle, TkTone.cobalt);
    case StudentAssignmentStatus.inProgress:
      final of = a.questionCount > 0 ? ' · ${a.answered} of ${a.questionCount}' : '';
      return WorkStatus('Started$of', LucideIcons.penLine, TkTone.cobalt);
    case StudentAssignmentStatus.handedIn:
      return const WorkStatus('Waiting for marks', LucideIcons.clock, TkTone.neutral);
    case StudentAssignmentStatus.late:
      return const WorkStatus('Handed in late', LucideIcons.clock, TkTone.neutral);
    case StudentAssignmentStatus.missing:
      final until = a.lateUntil;
      final note = until != null && until.isAfter(n) ? 'You can still hand it in until ${tkDate(until)}.' : null;
      return WorkStatus('Missed', LucideIcons.calendar, TkTone.neutral, note: note);
    case StudentAssignmentStatus.marked:
      final score = a.score;
      return WorkStatus(score == null ? 'Marked' : '${tkMarks(score)} / ${tkMarks(a.points)}', LucideIcons.check, TkTone.mint, mono: score != null);
  }
}

/// The due column: "Today, 23:59" for work due today, else "Thu, 3 Dec".
String dueShort(DateTime? due, {DateTime? now}) {
  if (due == null) return 'No due date';
  final rel = tkRelDay(due, now: now);
  if (rel == 'Today') return 'Today, ${tkTime(due)}';
  if (rel == 'Tomorrow') return 'Tomorrow, ${tkTime(due)}';
  return tkDate(due);
}

/// "Ohm's law practice is waiting, due today." — the line under "You're in 10 B".
String waitingLine(List<StudentAssignment> waiting, String teacher, {DateTime? now}) {
  if (waiting.isEmpty) {
    return teacher.isEmpty ? 'Nothing is waiting yet. New homework shows up here.' : 'Nothing is waiting yet. Homework from $teacher shows up here.';
  }
  final first = waiting.first;
  final due = first.dueAt == null ? '' : ', ${_lowerFirst(tkDue(first.dueAt, now: now))}';
  final more = waiting.length > 1 ? ' ${waiting.length - 1} more after that.' : '';
  return '${first.title} is waiting$due.$more';
}

String _lowerFirst(String s) => s.isEmpty ? s : '${s[0].toLowerCase()}${s.substring(1)}';

/// Upper-case letters and digits only, at most 6.
String normaliseCode(String raw) {
  final clean = raw.toUpperCase().replaceAll(RegExp('[^A-Z0-9]'), '');
  return clean.length > 6 ? clean.substring(0, 6) : clean;
}

/// Pinned first, then newest first (the server's order, kept if it changes).
List<Post> pinnedFirst(List<Post> posts) {
  final list = [...posts];
  list.sort((a, b) {
    if (a.pinned != b.pinned) return a.pinned ? -1 : 1;
    return b.createdAt.compareTo(a.createdAt);
  });
  return list;
}

/// "08:10" today, else "Yesterday", "Mon" or "24 Nov".
String postWhen(DateTime d, {DateTime? now}) {
  final local = d.toLocal();
  final rel = tkRelDay(local, now: now);
  return rel == 'Today' ? tkTime(local) : rel;
}

/// Teachers keep their full name; classmates show by first name only.
String commenterName(UserRef author, ClassSummary k, {String? meId}) {
  if (meId != null && author.id == meId) return 'You';
  final teacherIds = {k.teacher.id, for (final c in k.coTeachers) c.user.id};
  if (teacherIds.contains(author.id)) return author.name;
  final first = author.name.trim().split(RegExp(r'\s+')).first;
  return first.isEmpty ? author.name : first;
}

/// One line of the timetable: "Mon, Wed, Fri" at "10:00".
class TimetableRow {
  const TimetableRow(this.label, this.time);

  final String label;
  final String time;

  @override
  bool operator ==(Object other) => other is TimetableRow && other.label == label && other.time == time;

  @override
  int get hashCode => Object.hash(label, time);

  @override
  String toString() => '$label $time';
}

const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

/// The class's sessions folded into a week: sessions at the same time of day share a row
/// ("Mon, Wed, Fri · 10:00"); a lone session keeps its title ("Lab · Thu · 12:00").
List<TimetableRow> timetableFor(List<Session> sessions, int classId) {
  final byTime = <String, List<Session>>{};
  for (final s in sessions.where((s) => s.classId == classId)) {
    byTime.putIfAbsent(tkTime(s.startsAt.toLocal()), () => []).add(s);
  }
  final rows = <(int, String, TimetableRow)>[];
  byTime.forEach((time, list) {
    final weekdays = {for (final s in list) s.startsAt.toLocal().weekday}.toList()..sort();
    final days = weekdays.map((w) => _days[w - 1]).join(', ');
    final title = list.first.title.trim();
    final label = list.length == 1 && title.isNotEmpty ? '$title · $days' : days;
    rows.add((weekdays.first, time, TimetableRow(label, time)));
  });
  rows.sort((a, b) => a.$1 != b.$1 ? a.$1.compareTo(b.$1) : a.$2.compareTo(b.$2));
  return [for (final r in rows) r.$3];
}

/// "PDF · 2.4 MB · Mon", "Video · Ms Iyer · Yesterday", "Link · example.org · 24 Nov".
String materialMeta(ClassMaterial m, {DateTime? now}) {
  final when = tkRelDay(m.createdAt.toLocal(), now: now);
  switch (m.kind) {
    case MaterialKind.file:
      final u = m.upload;
      final type = u == null ? 'File' : (u.isPdf ? 'PDF' : (u.isImage ? 'Image' : 'File'));
      return [type, if (u != null && u.sizeBytes > 0) fileSize(u.sizeBytes), when].join(' · ');
    case MaterialKind.video:
      return ['Video', if (m.author.name.isNotEmpty) m.author.name, when].join(' · ');
    case MaterialKind.link:
      final host = Uri.tryParse(m.url)?.host ?? '';
      return ['Link', if (host.isNotEmpty) host.replaceFirst(RegExp(r'^www\.'), ''), when].join(' · ');
  }
}

IconData materialIcon(MaterialKind k) => switch (k) {
  MaterialKind.file => LucideIcons.fileText,
  MaterialKind.video => LucideIcons.play,
  MaterialKind.link => LucideIcons.link,
};

/// "820 KB", "2.4 MB".
String fileSize(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).round()} KB';
  final mb = bytes / (1024 * 1024);
  return '${mb >= 10 ? mb.round() : mb.toStringAsFixed(1)} MB';
}

/// The material a post's attachment names, matched by title or file name.
ClassMaterial? materialNamed(List<ClassMaterial> materials, String name) {
  final n = name.trim().toLowerCase();
  if (n.isEmpty) return null;
  for (final m in materials) {
    if (m.title.trim().toLowerCase() == n || (m.upload?.name.trim().toLowerCase() ?? '') == n) return m;
  }
  return null;
}
