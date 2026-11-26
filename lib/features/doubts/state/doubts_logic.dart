// Pure helpers for the Doubts screen: labels, the summary line, and how the server's groups
// change when the teacher answers some of their doubts. Kept free of Flutter so they're easy
// to test.

import 'package:tarklo/api/api.dart';

/// "Aarav" from "Aarav Shah".
String firstName(String name) {
  final t = name.trim();
  if (t.isEmpty) return 'the student';
  return t.split(RegExp(r'\s+')).first;
}

/// "Aarav", "Aarav and Sana", "Aarav, Sana and Dev", "Aarav, Sana, Dev and 3 more".
String namesList(List<String> names, {int max = 4}) {
  final n = [for (final s in names) firstName(s)];
  if (n.isEmpty) return '';
  if (n.length == 1) return n.first;
  if (n.length <= max) return '${n.sublist(0, n.length - 1).join(', ')} and ${n.last}';
  return '${n.take(max - 1).join(', ')} and ${n.length - (max - 1)} more';
}

/// "Ohm's law practice · Q3", or "Not in an assignment".
String whereLabel(DoubtWhere? where) {
  if (where == null) return 'Not in an assignment';
  final title = where.assignmentTitle.trim().isEmpty ? 'Assignment' : where.assignmentTitle.trim();
  return where.position > 0 ? '$title · Q${where.position}' : title;
}

/// The first line of the marigold block, written from the server's counts and groups. It is a
/// plain count, not Zuro's read: Zuro's summary needs the Zuro service.
String summaryHeadline({required int open, required List<DoubtGroup> groups}) {
  if (open == 0) return 'All caught up. New doubts from students land here.';
  final doubts = open == 1 ? '1 open doubt' : '$open open doubts';
  final places = groups.length == 1 ? '1 place' : '${groups.length} places';
  final top = groups.isEmpty ? null : groups.first;
  if (top == null) return '$doubts.';
  if (top.where != null && top.students.length > 1) {
    return '$doubts, in $places. The most: ${top.students.length} students in ${top.classInfo.name} on ${whereLabel(top.where)}.';
  }
  return '$doubts, in $places.';
}

/// What a group's "N" counts: the students in it (a student may have asked twice).
int groupPeople(DoubtGroup g) => g.students.isEmpty ? g.count : g.students.length;

/// The doubt again with a new status, as the server will have it after an answer.
Doubt withStatus(Doubt d, DoubtStatus status, {DateTime? at}) => Doubt(
  id: d.id,
  kind: d.kind,
  status: status,
  student: d.student,
  classInfo: d.classInfo,
  where: d.where,
  text: d.text,
  language: d.language,
  textEnglish: d.textEnglish,
  piloNote: d.piloNote,
  shareChat: d.shareChat,
  piloChatId: d.piloChatId,
  messages: d.messages,
  createdAt: d.createdAt,
  lastMessageAt: at ?? d.lastMessageAt,
  answeredAt: status == DoubtStatus.answered ? (d.answeredAt ?? at) : d.answeredAt,
);

/// The groups once [answered] doubts have left the open list. Counts and students are worked out
/// again from what's left ([stillOpen] is the open list after the change); empty groups go, and
/// the rest keep the server's order (most doubts first).
List<DoubtGroup> groupsWithout(List<DoubtGroup> groups, Set<int> answered, List<Doubt> stillOpen) {
  final byId = {for (final d in stillOpen) d.id: d};
  final out = <DoubtGroup>[];
  for (final g in groups) {
    final ids = [
      for (final id in g.doubtIds)
        if (!answered.contains(id)) id,
    ];
    if (ids.isEmpty) continue;
    if (ids.length == g.doubtIds.length) {
      out.add(g);
      continue;
    }
    final seen = <String>{};
    final students = <UserRef>[];
    for (final id in ids) {
      final s = byId[id]?.student;
      if (s != null && seen.add(s.id)) students.add(s);
    }
    out.add(DoubtGroup(key: g.key, classInfo: g.classInfo, where: g.where, count: ids.length, students: students, doubtIds: ids));
  }
  final indexed = out.asMap().entries.toList()
    ..sort((a, b) {
      final c = b.value.count.compareTo(a.value.count);
      return c != 0 ? c : a.key.compareTo(b.key);
    });
  return [for (final e in indexed) e.value];
}

/// "/doubts", "/doubts?class=3&doubt=12".
String doubtsRoute({int? classId, int? doubtId}) {
  final q = <String, String>{'class': ?classId?.toString(), 'doubt': ?doubtId?.toString()};
  return Uri(path: '/doubts', queryParameters: q.isEmpty ? null : q).toString();
}

/// The label a doubt's kind gets in the inbox; null for a plain doubt.
String? kindLabel(DoubtKind kind) => switch (kind) {
  DoubtKind.doubt => null,
  DoubtKind.extension => 'Asks for more time',
  DoubtKind.markQuery => 'Asks about a mark',
};

/// The status word for the Answered tab.
String statusLabel(DoubtStatus s) => switch (s) {
  DoubtStatus.answered => 'Answered',
  DoubtStatus.inClass => 'In class',
  DoubtStatus.solved => 'Solved',
  DoubtStatus.withdrawn => 'Withdrawn',
  DoubtStatus.open => 'Open',
};
