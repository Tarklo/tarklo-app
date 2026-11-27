import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Past chats grouped Today / Yesterday / Earlier, newest first inside each group.
List<(String, List<PiloChat>)> groupChats(List<PiloChat> chats, {DateTime? now}) {
  final today = _day(now ?? DateTime.now());
  final sorted = [...chats]..sort((a, b) => b.lastMessageAt.compareTo(a.lastMessageAt));
  final groups = <String, List<PiloChat>>{'Today': [], 'Yesterday': [], 'Earlier': []};
  for (final c in sorted) {
    final diff = today.difference(_day(c.lastMessageAt.toLocal())).inDays;
    groups[diff <= 0
            ? 'Today'
            : diff == 1
            ? 'Yesterday'
            : 'Earlier']!
        .add(c);
  }
  return [
    for (final e in groups.entries)
      if (e.value.isNotEmpty) (e.key, e.value),
  ];
}

/// A chat's title, or a fallback for an untitled one.
String chatTitle(PiloChat chat) {
  final t = chat.title.trim();
  if (t.isNotEmpty) return t;
  final p = chat.preview.trim();
  if (p.isNotEmpty) return shortTitle(p);
  return chat.kind == PiloChatKind.voice ? 'Talk with Pilo' : 'Chat with Pilo';
}

/// The line under a chat in the list: what came of it (from the server), else when it was.
String chatOutcome(PiloChat chat, {DateTime? now}) {
  final o = chat.outcome.trim();
  if (o.isNotEmpty) return o;
  final at = chat.lastMessageAt.toLocal();
  final when = tkRelDay(at, now: now) == 'Today' ? tkTime(at) : tkDate(at);
  return chat.kind == PiloChatKind.voice ? 'Talk · $when' : when;
}

/// The icon for [chatOutcome]: a doubt that went to a teacher, a hand-in, or the kind of chat.
IconData chatOutcomeIcon(PiloChat chat) {
  final o = chat.outcome.toLowerCase();
  if (o.contains('doubt')) return LucideIcons.send;
  if (o.contains('submitted') || o.contains('handed in')) return LucideIcons.check;
  return chat.kind == PiloChatKind.voice ? LucideIcons.mic : LucideIcons.messageCircle;
}

/// True when the chat started from a question in a piece of work.
bool fromQuestion(PiloChat? chat) => chat != null && chat.assignmentId != null && chat.questionId != null;

/// The title a new chat takes from its first message: the first 40 characters on one line.
String shortTitle(String text) {
  final one = text.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (one.length <= 40) return one;
  final cut = one.substring(0, 40);
  final space = cut.lastIndexOf(' ');
  return '${(space > 24 ? cut.substring(0, space) : cut).trimRight()}…';
}

/// A starting point in the empty chat, made from the student's own work. Picking one fills the
/// composer with [prompt].
class PiloSuggestion {
  const PiloSuggestion({required this.icon, required this.title, required this.detail, required this.prompt});

  final IconData icon;
  final String title;
  final String detail;
  final String prompt;
}

bool _open(StudentAssignment a) => a.status == StudentAssignmentStatus.todo || a.status == StudentAssignmentStatus.inProgress;

bool _isTest(StudentAssignment a) => a.kind == AssignmentKind.test || a.kind == AssignmentKind.quiz;

String _n(double v) => v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);

/// Up to four suggestions: marks lost on recent work, the next test, homework due soon, and
/// one open question so the list is never empty.
List<PiloSuggestion> buildSuggestions({TodayStudent? today, List<StudentAssignment> assignments = const [], DateTime? now}) {
  final n = now ?? DateTime.now();
  final out = <PiloSuggestion>[];
  final used = <int>{};

  // Marks lost: the latest released work first, then other marked work with something lost.
  final marked = <StudentAssignment>[
    ?today?.justMarked,
    ...([...assignments.where((a) => a.status == StudentAssignmentStatus.marked)]..sort((a, b) => (b.dueAt ?? DateTime(0)).compareTo(a.dueAt ?? DateTime(0)))),
  ];
  for (final a in marked) {
    final score = a.score;
    if (score == null || a.points <= 0 || score >= a.points || used.contains(a.id)) continue;
    used.add(a.id);
    out.add(
      PiloSuggestion(
        icon: LucideIcons.target,
        title: 'Go over what I lost in ${a.title}',
        detail: 'You got ${_n(score)} of ${a.points}',
        prompt: 'Help me understand the marks I lost in ${a.title}.',
      ),
    );
    break;
  }

  final upcoming = [
    ...assignments.where((a) => _open(a) && a.dueAt != null && a.dueAt!.isAfter(n)),
    ...?today?.homework.where((a) => _open(a) && a.dueAt != null && a.dueAt!.isAfter(n) && !assignments.any((x) => x.id == a.id)),
  ]..sort((a, b) => a.dueAt!.compareTo(b.dueAt!));

  for (final a in upcoming.where(_isTest)) {
    if (used.contains(a.id)) continue;
    used.add(a.id);
    out.add(
      PiloSuggestion(
        icon: LucideIcons.calendar,
        title: 'Revise for ${a.title}',
        detail: tkDue(a.dueAt!.toLocal(), now: n),
        prompt: 'Help me revise for ${a.title}.',
      ),
    );
    break;
  }

  for (final a in upcoming.where((a) => !_isTest(a))) {
    if (used.contains(a.id)) continue;
    used.add(a.id);
    final started = a.status == StudentAssignmentStatus.inProgress;
    out.add(
      PiloSuggestion(
        icon: LucideIcons.fileText,
        title: '${started ? 'Help me finish' : 'Help me start'} ${a.title}',
        detail: [if (a.className.isNotEmpty) a.className, tkDue(a.dueAt!.toLocal(), now: n)].join(' · '),
        prompt: 'Help me ${started ? 'finish' : 'start'} ${a.title}. Give me a hint, not the answer.',
      ),
    );
    if (out.length >= 3) break;
  }

  out.add(
    const PiloSuggestion(
      icon: LucideIcons.messageCircleQuestion,
      title: 'Explain something from class',
      detail: 'Any chapter, in your language',
      prompt: 'Can you explain this from class in simple words: ',
    ),
  );
  return out.take(4).toList();
}

/// Practice sets the student's teachers sent that are still open, soonest due first.
List<StudentAssignment> practiceSets(List<StudentAssignment> assignments) =>
    [...assignments.where((a) => a.kind == AssignmentKind.practiceSet && _open(a))]..sort((a, b) => (a.dueAt ?? DateTime(9999)).compareTo(b.dueAt ?? DateTime(9999)));

/// "5 questions · about 8 min · Due Mon, 7 Dec · after your doubt".
String practiceSetLine(StudentAssignment a, {DateTime? now}) => [
  tkCount(a.questionCount, 'question', 'questions'),
  tkAbout(a.estimatedMinutes),
  if (a.dueAt != null) tkDue(a.dueAt!.toLocal(), now: now),
  if (a.fromDoubtId != null) 'after your doubt',
].join(' · ');
