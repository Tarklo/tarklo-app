import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'doodle_text.dart';

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Past chats grouped Today / Yesterday / Earlier, newest first inside each group.
List<(String, List<DoodleChat>)> groupChats(List<DoodleChat> chats, {DateTime? now}) {
  final today = _day(now ?? DateTime.now());
  final sorted = [...chats]..sort((a, b) => b.lastMessageAt.compareTo(a.lastMessageAt));
  final groups = <int, List<DoodleChat>>{0: [], 1: [], 2: []};
  for (final c in sorted) {
    final diff = today.difference(_day(c.lastMessageAt.toLocal())).inDays;
    groups[diff <= 0
            ? 0
            : diff == 1
            ? 1
            : 2]!
        .add(c);
  }
  final f = t.student.doodle.chats.groups;
  final labels = [f.today, f.yesterday, f.earlier];
  return [
    for (final e in groups.entries)
      if (e.value.isNotEmpty) (labels[e.key], e.value),
  ];
}

/// A chat's title, or a fallback for an untitled one.
String chatTitle(DoodleChat chat) {
  final title = chat.title.trim();
  if (title.isNotEmpty) return title;
  final p = chat.preview.trim();
  if (p.isNotEmpty) return shortTitle(p);
  return chat.kind == DoodleChatKind.voice ? t.student.doodle.chats.untitledVoice : t.student.doodle.chats.untitledChat;
}

/// The line under a chat in the list: what came of it (from the server), else when it was.
String chatOutcome(DoodleChat chat, {DateTime? now}) {
  final o = chat.outcome.trim();
  if (o.isNotEmpty) return o;
  final at = chat.lastMessageAt.toLocal();
  final n = now ?? DateTime.now();
  final when = _day(at) == _day(n) ? tkTime(at) : tkDate(at);
  return chat.kind == DoodleChatKind.voice ? t.student.doodle.chats.talkWhen(when: when) : when;
}

/// The icon for [chatOutcome]: a doubt that went to a teacher, a hand-in, or the kind of chat.
IconData chatOutcomeIcon(DoodleChat chat) {
  final o = chat.outcome.toLowerCase();
  if (o.contains('doubt')) return LucideIcons.send;
  if (o.contains('submitted') || o.contains('handed in')) return LucideIcons.check; // i18n-ignore
  return chat.kind == DoodleChatKind.voice ? LucideIcons.mic : LucideIcons.messageCircle;
}

/// True when the chat started from a question in a piece of work.
bool fromQuestion(DoodleChat? chat) => chat != null && chat.assignmentId != null && chat.questionId != null;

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
class DoodleSuggestion {
  const DoodleSuggestion({required this.icon, required this.title, required this.detail, required this.prompt});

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
List<DoodleSuggestion> buildSuggestions({TodayStudent? today, List<StudentAssignment> assignments = const [], DateTime? now}) {
  final n = now ?? DateTime.now();
  final f = t.student.doodle.suggestions;
  final out = <DoodleSuggestion>[];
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
      DoodleSuggestion(
        icon: LucideIcons.target,
        title: f.lostTitle(title: a.title),
        detail: f.lostDetail(score: _n(score), total: a.points),
        prompt: f.lostPrompt(title: a.title),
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
      DoodleSuggestion(
        icon: LucideIcons.calendar,
        title: f.reviseTitle(title: a.title),
        detail: tkDue(a.dueAt!.toLocal(), now: n),
        prompt: f.revisePrompt(title: a.title),
      ),
    );
    break;
  }

  for (final a in upcoming.where((a) => !_isTest(a))) {
    if (used.contains(a.id)) continue;
    used.add(a.id);
    final started = a.status == StudentAssignmentStatus.inProgress;
    out.add(
      DoodleSuggestion(
        icon: LucideIcons.fileText,
        title: started ? f.finishTitle(title: a.title) : f.startTitle(title: a.title),
        detail: [if (a.className.isNotEmpty) a.className, tkDue(a.dueAt!.toLocal(), now: n)].join(' · '),
        prompt: started ? f.finishPrompt(title: a.title) : f.startPrompt(title: a.title),
      ),
    );
    if (out.length >= 3) break;
  }

  out.add(DoodleSuggestion(icon: LucideIcons.messageCircleQuestion, title: f.explainTitle, detail: f.explainDetail, prompt: f.explainPrompt));
  return out.take(4).toList();
}

/// Practice sets the student's teachers sent that are still open, soonest due first.
List<StudentAssignment> practiceSets(List<StudentAssignment> assignments) =>
    [...assignments.where((a) => a.kind == AssignmentKind.practiceSet && _open(a))]..sort((a, b) => (a.dueAt ?? DateTime(9999)).compareTo(b.dueAt ?? DateTime(9999)));

/// "5 questions · about 8 min · Due Mon, 7 Dec · after your doubt".
String practiceSetLine(StudentAssignment a, {DateTime? now}) => [
  doodleQuestions(a.questionCount),
  tkAbout(a.estimatedMinutes),
  if (a.dueAt != null) tkDue(a.dueAt!.toLocal(), now: now),
  if (a.fromDoubtId != null) t.student.doodle.format.afterDoubt,
].join(' · ');
