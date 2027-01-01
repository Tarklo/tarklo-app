// Pure helpers for the Doubts screen: labels, the summary line, and how the server's groups
// change when the teacher answers some of their doubts. Kept free of Flutter so they're easy
// to test.

import 'package:intl/intl.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// "Aarav" from "Aarav Shah".
String firstName(String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) return t.doubts.labels.theStudent;
  return trimmed.split(RegExp(r'\s+')).first;
}

/// "Aarav", "Aarav and Sana", "Aarav, Sana and Dev", "Aarav, Sana, Dev and 3 more".
String namesList(List<String> names, {int max = 4}) {
  final n = [for (final s in names) firstName(s)];
  if (n.isEmpty) return '';
  if (n.length == 1) return n.first;
  final l = t.doubts.labels;
  if (n.length <= max) return l.namesAnd(names: n.sublist(0, n.length - 1).join(', '), last: n.last);
  return l.namesMore(names: n.take(max - 1).join(', '), n: n.length - (max - 1));
}

/// "Ohm's law practice · Q3", or "Not in an assignment".
String whereLabel(DoubtWhere? where) {
  if (where == null) return t.doubts.labels.noAssignment;
  final title = where.assignmentTitle.trim().isEmpty ? t.doubts.labels.assignment : where.assignmentTitle.trim();
  return where.position > 0 ? '$title · Q${where.position}' : title;
}

/// The first line of the marigold block, written from the server's counts and groups. It is a
/// plain count, not Folio's read: Folio's summary needs the Folio service.
String summaryHeadline({required int open, required List<DoubtGroup> groups}) {
  final s = t.doubts.summary;
  if (open == 0) return s.caughtUp;
  final doubts = s.open(n: open);
  final places = s.places(n: groups.length);
  final top = groups.isEmpty ? null : groups.first;
  if (top == null) return s.count(doubts: doubts);
  if (top.where != null && top.students.length > 1) {
    return s.mostIn(doubts: doubts, places: places, n: top.students.length, className: top.classInfo.name, where: whereLabel(top.where));
  }
  return s.inPlaces(doubts: doubts, places: places);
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
  doodleNote: d.doodleNote,
  shareChat: d.shareChat,
  doodleChatId: d.doodleChatId,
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
  DoubtKind.extension => t.doubts.labels.kind.extension,
  DoubtKind.markQuery => t.doubts.labels.kind.markQuery,
};

/// The status word for the Answered tab.
String statusLabel(DoubtStatus s) => switch (s) {
  DoubtStatus.answered => t.doubts.labels.status.answered,
  DoubtStatus.inClass => t.doubts.labels.status.inClass,
  DoubtStatus.solved => t.doubts.labels.status.solved,
  DoubtStatus.withdrawn => t.doubts.labels.status.withdrawn,
  DoubtStatus.open => t.doubts.labels.status.open,
};

/// "about 15 min", "about 1 h 20 min".
String doubtsAbout(int minutes) {
  final f = t.doubts.format.about;
  if (minutes < 60) return f.minutes(n: minutes);
  final h = minutes ~/ 60, m = minutes % 60;
  return m == 0 ? f.hours(h: h) : f.hoursMinutes(h: h, m: m);
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// "Just now", "12 min ago", "2 h ago", then "Yesterday", a weekday within the week or "24 Nov".
String doubtsAgo(DateTime d, {DateTime? now}) {
  final n = now ?? DateTime.now();
  final f = t.doubts.format.ago;
  final diff = n.difference(d);
  if (diff.inMinutes < 1) return f.now;
  if (diff.inMinutes < 60) return f.minutes(n: diff.inMinutes);
  if (diff.inHours < 24 && _day(d) == _day(n)) return f.hours(n: diff.inHours);
  final days = _day(d).difference(_day(n)).inDays;
  if (days == 0) return f.today;
  if (days == 1) return f.tomorrow;
  if (days == -1) return f.yesterday;
  if (days.abs() < 7) return DateFormat('EEE').format(d);
  return DateFormat('d MMM').format(d);
}
