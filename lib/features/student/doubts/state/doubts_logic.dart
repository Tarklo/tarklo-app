import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

/// The two lists on My doubts.
enum DoubtsTab {
  open('open'),
  solved('solved');

  const DoubtsTab(this.wire);

  final String wire;

  String get label => switch (this) {
    open => t.student.doubts.list.openTab,
    solved => t.student.doubts.list.solvedTab,
  };

  static DoubtsTab? fromWire(String? wire) {
    for (final t in values) {
      if (t.wire == wire) return t;
    }
    return null;
  }

  static DoubtsTab of(Doubt d) => d.status.isOpen ? open : solved;
}

bool inTab(Doubt d, DoubtsTab tab) => DoubtsTab.of(d) == tab;

/// A status as the student sees it: a word, an icon and a calm tone. Never coral.
typedef DoubtLook = ({String label, IconData icon, TkTone tone});

DoubtLook doubtLook(DoubtStatus s) => switch (s) {
  DoubtStatus.open => (label: t.student.doubts.status.waiting, icon: LucideIcons.clock, tone: TkTone.neutral),
  DoubtStatus.answered => (label: t.student.doubts.status.answered, icon: LucideIcons.check, tone: TkTone.mint),
  DoubtStatus.inClass => (label: t.student.doubts.status.inClass, icon: LucideIcons.presentation, tone: TkTone.cobalt),
  DoubtStatus.solved => (label: t.student.doubts.status.solved, icon: LucideIcons.checkCheck, tone: TkTone.cobalt),
  DoubtStatus.withdrawn => (label: t.student.doubts.status.withdrawn, icon: LucideIcons.undo2, tone: TkTone.neutral),
};

/// Where the doubt came from: "Q3 · Ohm's law practice", "… · about a mark", or not from homework.
String whereLabel(Doubt d) {
  final f = t.student.doubts.where;
  final w = d.where;
  final base = w == null ? null : [if (w.position > 0) 'Q${w.position}', if (w.assignmentTitle.trim().isNotEmpty) w.assignmentTitle.trim()].join(' · ');
  return switch (d.kind) {
    DoubtKind.markQuery => base == null || base.isEmpty ? f.aboutMark : f.aboutMarkOf(base: base),
    DoubtKind.extension => w == null || w.assignmentTitle.trim().isEmpty ? f.moreTime : f.moreTimeFor(title: w.assignmentTitle.trim()),
    DoubtKind.doubt =>
      base != null && base.isNotEmpty
          ? base
          : d.doodleChatId != null
          ? f.fromDoodle
          : f.notHomework,
  };
}

/// "Today, 09:55", "Yesterday", "Tue, 24 Nov".
String whenLabel(DateTime at, {DateTime? now}) {
  final local = at.toLocal();
  final today = now ?? DateTime.now();
  final diff = DateTime(local.year, local.month, local.day).difference(DateTime(today.year, today.month, today.day)).inDays;
  if (diff == 0) return t.student.doubts.where.todayAt(time: tkTime(local));
  if (diff == -1) return t.student.doubts.where.yesterday;
  return tkDate(local);
}

/// A teacher has replied (or taken it to class), so the doubt can no longer be withdrawn.
bool hasTeacherReply(Doubt d, [List<DoubtMessage> thread = const []]) =>
    d.answeredAt != null || d.status == DoubtStatus.answered || d.status == DoubtStatus.inClass || thread.any((m) => m.role == AuthorRole.teacher);

bool canWithdraw(Doubt d, [List<DoubtMessage> thread = const []]) => d.status == DoubtStatus.open && !hasTeacherReply(d, thread);

/// The teacher's name for this doubt: from the student's classes, else whoever replied. Null when
/// neither is known (sentences then say "your teacher" in their own form).
String? teacherName(Doubt d, Map<int, String> teachers, [List<DoubtMessage> thread = const []]) {
  final fromClass = teachers[d.classInfo.id]?.trim() ?? '';
  if (fromClass.isNotEmpty) return fromClass;
  for (final m in thread.reversed) {
    if (m.role == AuthorRole.teacher && m.author.name.trim().isNotEmpty) return m.author.name.trim();
  }
  return null;
}

/// [teacherName], or "your teacher" when there is none.
String teacherFor(Doubt d, Map<int, String> teachers, [List<DoubtMessage> thread = const []]) => teacherName(d, teachers, thread) ?? t.student.doubts.thread.yourTeacher;

/// The thread without a first student message that only repeats the doubt.
List<DoubtMessage> replies(Doubt d, List<DoubtMessage> thread) {
  if (thread.isNotEmpty && thread.first.role == AuthorRole.student && thread.first.text.trim() == d.text.trim()) return thread.sublist(1);
  return thread;
}

/// Newest activity first.
List<Doubt> sortDoubts(Iterable<Doubt> doubts) => [...doubts]..sort((a, b) => b.lastMessageAt.compareTo(a.lastMessageAt));

/// [d] with a new status, last activity or message count (the API models have no copyWith).
Doubt doubtWith(Doubt d, {DoubtStatus? status, DateTime? lastMessageAt, int? messages}) => Doubt(
  id: d.id,
  kind: d.kind,
  status: status ?? d.status,
  student: d.student,
  classInfo: d.classInfo,
  where: d.where,
  text: d.text,
  language: d.language,
  textEnglish: d.textEnglish,
  doodleNote: d.doodleNote,
  shareChat: d.shareChat,
  doodleChatId: d.doodleChatId,
  messages: messages ?? d.messages,
  createdAt: d.createdAt,
  lastMessageAt: lastMessageAt ?? d.lastMessageAt,
  answeredAt: d.answeredAt,
);

/// [d] with a new status or thread.
DoubtDetail detailWith(DoubtDetail d, {DoubtStatus? status, List<DoubtMessage>? thread}) => DoubtDetail(
  id: d.id,
  kind: d.kind,
  status: status ?? d.status,
  student: d.student,
  classInfo: d.classInfo,
  where: d.where,
  text: d.text,
  language: d.language,
  textEnglish: d.textEnglish,
  doodleNote: d.doodleNote,
  shareChat: d.shareChat,
  doodleChatId: d.doodleChatId,
  messages: thread?.length ?? d.messages,
  createdAt: d.createdAt,
  lastMessageAt: thread != null && thread.isNotEmpty ? thread.last.createdAt : d.lastMessageAt,
  answeredAt: d.answeredAt,
  thread: thread ?? d.thread,
  chat: d.chat,
);
