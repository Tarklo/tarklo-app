import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

/// The two lists on My doubts.
enum DoubtsTab {
  open('open', 'Open'),
  solved('solved', 'Solved');

  const DoubtsTab(this.wire, this.label);

  final String wire;
  final String label;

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
  DoubtStatus.open => (label: 'Waiting', icon: LucideIcons.clock, tone: TkTone.neutral),
  DoubtStatus.answered => (label: 'Answered', icon: LucideIcons.check, tone: TkTone.mint),
  DoubtStatus.inClass => (label: 'In class', icon: LucideIcons.presentation, tone: TkTone.cobalt),
  DoubtStatus.solved => (label: 'Solved', icon: LucideIcons.checkCheck, tone: TkTone.cobalt),
  DoubtStatus.withdrawn => (label: 'Withdrawn', icon: LucideIcons.undo2, tone: TkTone.neutral),
};

/// Where the doubt came from: "Q3 · Ohm's law practice", "… · about a mark", or not from homework.
String whereLabel(Doubt d) {
  final w = d.where;
  final base = w == null ? null : [if (w.position > 0) 'Q${w.position}', if (w.assignmentTitle.trim().isNotEmpty) w.assignmentTitle.trim()].join(' · ');
  return switch (d.kind) {
    DoubtKind.markQuery => base == null || base.isEmpty ? 'About a mark' : '$base · about a mark',
    DoubtKind.extension => w == null || w.assignmentTitle.trim().isEmpty ? 'Asked for more time' : 'More time for ${w.assignmentTitle.trim()}',
    DoubtKind.doubt =>
      base != null && base.isNotEmpty
          ? base
          : d.piloChatId != null
          ? 'From a chat with Pilo'
          : 'Not from homework',
  };
}

/// "Today, 09:55", "Yesterday", "Tue, 24 Nov".
String whenLabel(DateTime at, {DateTime? now}) {
  final local = at.toLocal();
  final rel = tkRelDay(local, now: now);
  if (rel == 'Today') return 'Today, ${tkTime(local)}';
  if (rel == 'Yesterday') return rel;
  return tkDate(local);
}

/// A teacher has replied (or taken it to class), so the doubt can no longer be withdrawn.
bool hasTeacherReply(Doubt d, [List<DoubtMessage> thread = const []]) =>
    d.answeredAt != null || d.status == DoubtStatus.answered || d.status == DoubtStatus.inClass || thread.any((m) => m.role == AuthorRole.teacher);

bool canWithdraw(Doubt d, [List<DoubtMessage> thread = const []]) => d.status == DoubtStatus.open && !hasTeacherReply(d, thread);

/// The teacher's name for this doubt: from the student's classes, else whoever replied.
String teacherFor(Doubt d, Map<int, String> teachers, [List<DoubtMessage> thread = const []]) {
  final fromClass = teachers[d.classInfo.id]?.trim() ?? '';
  if (fromClass.isNotEmpty) return fromClass;
  for (final m in thread.reversed) {
    if (m.role == AuthorRole.teacher && m.author.name.trim().isNotEmpty) return m.author.name.trim();
  }
  return 'your teacher';
}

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
  piloNote: d.piloNote,
  shareChat: d.shareChat,
  piloChatId: d.piloChatId,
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
  piloNote: d.piloNote,
  shareChat: d.shareChat,
  piloChatId: d.piloChatId,
  messages: thread?.length ?? d.messages,
  createdAt: d.createdAt,
  lastMessageAt: thread != null && thread.isNotEmpty ? thread.last.createdAt : d.lastMessageAt,
  answeredAt: d.answeredAt,
  thread: thread ?? d.thread,
  chat: d.chat,
);
