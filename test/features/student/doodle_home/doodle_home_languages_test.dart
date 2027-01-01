import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/doodle/state/doodle_home_cubit.dart';
import 'package:tarklo/features/student/doodle/state/doodle_home_logic.dart';
import 'package:tarklo/features/student/doodle/state/doodle_text.dart';
import 'package:tarklo/features/student/doodle/widgets/doodle_bits.dart';
import 'package:tarklo/features/student/doodle/widgets/doodle_side_panel.dart' show doodleSetsNotConnected;
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'language_check.dart';
import 'doodle_fakes.dart';
import 'doodle_home_view_test.dart' show pumpDoodle;
import 'doodle_stream_test.dart' show sse, sseBody;

StudentAssignment _work(int id, String title, {String kind = 'practice', String status = 'todo', double? score, DateTime? due, int? fromDoubtId}) =>
    StudentAssignment.fromJson(workJson(id, title, kind: kind, status: status, score: score, due: due, fromDoubtId: fromDoubtId));

/// The Doodle tab in Hindi, Marathi and Tamil: the lines built in code, and the screens on a
/// desktop and a phone, including the hello screen, a chat, the side panel and a hand-off offer.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final lang in AppLocale.values) {
    test('the lines built in code read whole in ${lang.name}', () {
      inLanguage(lang);
      final now = DateTime(2026, 12, 2, 10);
      final chat = DoodleChat.fromJson(chatJson(1, title: '', kind: 'voice', at: now));
      final lines = <String>[
        for (final (label, _) in groupChats([
          DoodleChat.fromJson(chatJson(1, at: now)),
          DoodleChat.fromJson(chatJson(2, at: now.subtract(const Duration(days: 1)))),
          DoodleChat.fromJson(chatJson(3, at: now.subtract(const Duration(days: 5)))),
        ], now: now))
          label,
        chatTitle(chat),
        chatTitle(DoodleChat.fromJson(chatJson(2, title: '', kind: 'text', at: now))),
        chatOutcome(chat, now: now),
        chatOutcome(
          DoodleChat.fromJson(chatJson(2, kind: 'text', at: now.subtract(const Duration(days: 2)))),
          now: now,
        ),
        for (final s in buildSuggestions(
          today: null,
          assignments: [
            _work(1, 'Lens formula practice', status: 'marked', score: 7, due: now.subtract(const Duration(days: 2))),
            _work(2, 'Electricity test', kind: 'test', due: now.add(const Duration(days: 2))),
            _work(3, 'Ohm practice', status: 'in_progress', due: now.add(const Duration(days: 1))),
            _work(4, 'Light practice', due: now.add(const Duration(days: 3))),
          ],
          now: now,
        )) ...[s.title, s.detail, s.prompt],
        practiceSetLine(
          _work(5, 'I = V / R', kind: 'practice_set', due: now.add(const Duration(days: 5)), fromDoubtId: 4),
          now: now,
        ),
        tkDue(null),
        tkDue(now.add(const Duration(hours: 3)), now: now),
        tkDue(now.add(const Duration(days: 1)), now: now),
        tkDue(now.subtract(const Duration(days: 1)), now: now),
        tkDue(now.add(const Duration(days: 4)), now: now),
        tkDue(now.subtract(const Duration(days: 4)), now: now),
        tkAbout(8),
        tkAbout(60),
        tkAbout(80),
        doodleQuestions(1),
        doodleQuestions(5),
        tkMarksLabel(1),
        tkMarksLabel(1.5),
        tkMarksLabel(4),
        doodleChatsError,
        doodleThreadError,
        doodleChatMissing,
        doodleSendError,
        doodleContextError,
        doodleReplyNotConnected,
        doodlePhotoNotConnected,
        doodleVoiceNotConnected,
        doodleSetsNotConnected,
      ];
      lines.forEach(expectWhole);
      // Every line that holds a work's title keeps it.
      expect(
        buildSuggestions(
          assignments: [_work(4, 'Light practice', due: now.add(const Duration(days: 3)))],
          now: now,
        ).first.prompt,
        contains('Light practice'),
      );
      if (lang != AppLocale.en) {
        expect(doodleReplyNotConnected, isNot(contains('Doodle isn')));
        expect(chatTitle(chat), isNot('Talk with Doodle'));
      }
    });
  }

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final (name, size) in languageSizes) {
      final wide = size.width > 1000;

      testWidgets('the hello screen, chats and side panel read in ${lang.name} on $name', (tester) async {
        inLanguage(lang);
        final l = lang.strings.student.doodle;
        final problems = await problemsIn(() async {
          await pumpDoodle(tester, standardDoodleServer(), size: Size(size.width, wide ? 900 : 800));
          expect(find.text(l.conversation.helloTitleName(name: 'Aarav')), findsOneWidget);
          expect(find.text(l.conversation.helloSub), findsOneWidget);
          expect(find.text(l.suggestions.lostTitle(title: 'Lens formula practice')), findsOneWidget);
          expect(find.text(l.suggestions.explainTitle), findsOneWidget);
          expect(find.bySemanticsLabel(l.composer.send), findsOneWidget);
          expect(find.text(l.composer.footer), findsOneWidget);
          expect(find.text('What are we learning, Aarav?'), findsNothing);
          expect(find.text('New chat'), findsNothing);
          if (wide) {
            expect(find.text(l.chats.newChat), findsOneWidget);
            expect(find.text(l.chats.groups.today), findsWidgets);
            expect(find.text(l.side.setsTitle), findsOneWidget);
            expect(find.text(l.side.how), findsOneWidget);
            expect(find.text(l.side.rules.first), findsOneWidget);
            expect(find.text(l.side.from(teacher: 'Ms Iyer')), findsOneWidget);
            expect(find.text(l.connection.sets), findsOneWidget);
          } else {
            await tester.tap(find.bySemanticsLabel(l.page.chatsTitle));
            await tester.pumpAndSettle();
            expect(find.text(l.chats.newChat), findsOneWidget);
            expect(find.text(l.page.chatsSub), findsOneWidget);
          }
        });
        expect(problems, isEmpty);
      });

      testWidgets('a chat from a question, the not-connected line and the voice notice read in ${lang.name} on $name', (tester) async {
        inLanguage(lang);
        final l = lang.strings.student.doodle;
        final problems = await problemsIn(() async {
          await pumpDoodle(tester, standardDoodleServer(), size: Size(size.width, 800), location: '/student/doodle?chat=1');
          expect(find.text(l.conversation.goToQuestion), findsOneWidget);
          expect(find.text(l.connection.reply), findsOneWidget);
          expect(find.text(l.conversation.hints), findsNothing, reason: 'the header shows the chat title');
          await tester.tap(find.bySemanticsLabel(l.composer.talk));
          await tester.pumpAndSettle();
          expect(find.text(l.connection.voice), findsOneWidget);
          await tester.tap(find.bySemanticsLabel(l.composer.addPhoto));
          await tester.pumpAndSettle();
          expect(find.text(l.connection.photo), findsOneWidget);
        });
        expect(problems, isEmpty);
      });

      testWidgets('Doodle\'s hint and the offer to ask the teacher read in ${lang.name} on $name', (tester) async {
        inLanguage(lang);
        final l = lang.strings.student.doodle;
        final server = standardDoodleServer()
          ..on(
            'POST /doodle/chats/2/messages/stream',
            (o) => sseBody([
              sse('message', doodleMessageJson(320, 'still stuck')),
              sse('escalation', {'summary': 'Aarav is stuck on why light bends.'}),
              sse('done', doodleMessageJson(321, 'Think about the normal.', role: 'doodle', hint: 1)),
            ]),
          );
        final problems = await problemsIn(() async {
          final (_, cubit) = await pumpDoodle(tester, server, size: Size(size.width, 800), location: '/student/doodle?chat=2');
          expect(find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == l.composer.hint), findsOneWidget);
          await tester.runAsync(() => cubit.send('still stuck'));
          await tester.pumpAndSettle();
          expect(find.text(l.conversation.hint(hint: 1)), findsOneWidget);
          expect(find.text(l.escalation.canHelp), findsOneWidget);
          expect(find.text(l.escalation.sendMine), findsOneWidget);
          expect(find.text(l.escalation.notNow), findsOneWidget);
          expect(find.text('Hint 1'), findsNothing);
        });
        expect(problems, isEmpty);
      });
    }
  }
}
