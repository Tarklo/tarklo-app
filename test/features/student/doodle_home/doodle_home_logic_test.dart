import 'package:flutter_test/flutter_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/doodle/state/doodle_home_logic.dart';

import 'doodle_fakes.dart';

DoodleChat chat(int id, DateTime at, {String outcome = '', String kind = 'text', String title = 'Chat'}) =>
    DoodleChat.fromJson(chatJson(id, at: at, outcome: outcome, kind: kind, title: title));

StudentAssignment work(int id, String title, {String kind = 'worksheet', String status = 'todo', DateTime? due, double? score, int points = 10, int? fromDoubtId}) =>
    StudentAssignment.fromJson(workJson(id, title, kind: kind, status: status, due: due, score: score, points: points, fromDoubtId: fromDoubtId));

void main() {
  final now = DateTime(2026, 12, 2, 15);

  group('groupChats', () {
    test('groups by day, newest first, and leaves out empty groups', () {
      final groups = groupChats([
        chat(1, now.subtract(const Duration(days: 5)), title: 'Old'),
        chat(2, now.subtract(const Duration(hours: 1)), title: 'Today early'),
        chat(3, now, title: 'Today late'),
      ], now: now);
      expect(groups.map((g) => g.$1), ['Today', 'Earlier']);
      expect(groups.first.$2.map((c) => c.id), [3, 2]);
      expect(groups.last.$2.single.id, 1);
    });

    test('yesterday has its own group', () {
      final groups = groupChats([chat(1, now.subtract(const Duration(days: 1)))], now: now);
      expect(groups.single.$1, 'Yesterday');
    });
  });

  group('chat lines', () {
    test('the outcome from the server wins, with a send icon for a doubt', () {
      final c = chat(1, now, outcome: 'Doubt sent to Ms Iyer');
      expect(chatOutcome(c, now: now), 'Doubt sent to Ms Iyer');
      expect(chatOutcomeIcon(c), LucideIcons.send);
      expect(chatOutcomeIcon(chat(2, now, outcome: 'Q3 submitted · 2 A')), LucideIcons.check);
    });

    test('without an outcome: when it was, and Talk for a voice chat', () {
      final voice = chat(1, now.subtract(const Duration(days: 3)), kind: 'voice');
      expect(chatOutcome(voice, now: now), startsWith('Talk · '));
      expect(chatOutcomeIcon(voice), LucideIcons.mic);
    });

    test('an untitled chat takes a fallback title', () {
      expect(chatTitle(chat(1, now, title: '')), 'Chat with Doodle');
      expect(chatTitle(chat(1, now, title: '', kind: 'voice')), 'Talk with Doodle');
    });

    test('shortTitle keeps short text and cuts long text at a word', () {
      expect(shortTitle('  Explain   refraction '), 'Explain refraction');
      final t = shortTitle('Why do birds sitting on a power line never get an electric shock at all');
      expect(t.length, lessThanOrEqualTo(41));
      expect(t, endsWith('…'));
      expect(t, isNot(contains('  ')));
    });
  });

  group('buildSuggestions', () {
    test('lost marks, the next test and homework, then a general one', () {
      final today = TodayStudent.fromJson(
        todayJson(
          justMarked: workJson(20, 'Lens formula practice', status: 'marked', score: 7, due: now.subtract(const Duration(days: 2))),
        ),
      );
      final s = buildSuggestions(
        today: today,
        assignments: [
          work(11, "Ohm's law practice", kind: 'practice', status: 'in_progress', due: now.add(const Duration(days: 1))),
          work(12, 'Electricity · test 3', kind: 'test', due: now.add(const Duration(days: 2))),
          work(14, 'Old worksheet', due: now.subtract(const Duration(days: 4))),
        ],
        now: now,
      );
      expect(s.map((x) => x.title), [
        'Go over what I lost in Lens formula practice',
        'Revise for Electricity · test 3',
        "Help me finish Ohm's law practice",
        'Explain something from class',
      ]);
      expect(s.first.detail, 'You got 7 of 10');
      expect(s[1].detail, startsWith('Due '));
      expect(s.first.prompt, contains('Lens formula practice'));
    });

    test('full marks are not "lost marks"; with no data there is still one to pick', () {
      final s = buildSuggestions(
        assignments: [work(20, 'Perfect', status: 'marked', score: 10)],
        now: now,
      );
      expect(s.single.title, 'Explain something from class');
    });

    test('never more than four', () {
      final s = buildSuggestions(
        assignments: [for (var i = 0; i < 6; i++) work(i, 'HW $i', due: now.add(Duration(days: i + 1)))],
        now: now,
      );
      expect(s, hasLength(4));
    });
  });

  test('practiceSets: open practice sets only, soonest first, with their line', () {
    final sets = practiceSets([
      work(1, 'Later set', kind: 'practice_set', due: now.add(const Duration(days: 6))),
      work(2, 'Soon set', kind: 'practice_set', due: now.add(const Duration(days: 2)), fromDoubtId: 9),
      work(3, 'Done set', kind: 'practice_set', status: 'marked', score: 5),
      work(4, 'Worksheet', due: now.add(const Duration(days: 1))),
    ]);
    expect(sets.map((a) => a.title), ['Soon set', 'Later set']);
    expect(practiceSetLine(sets.first, now: now), allOf(contains('5 questions'), contains('about 12 min'), contains('after your doubt')));
  });
}
