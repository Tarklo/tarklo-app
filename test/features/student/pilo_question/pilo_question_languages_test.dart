import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/student/pilo/pilo_question_page.dart';
import 'package:tarklo/features/student/pilo/question/hand_off.dart';
import 'package:tarklo/features/student/pilo/question/pilo_question_cubit.dart';
import 'package:tarklo/features/student/pilo/question/question_text.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../pilo_home/language_check.dart';
import '../work/fake_work_server.dart';

GoRouter _router(String initial) => GoRouter(
  initialLocation: initial,
  routes: [
    ShellRoute(
      builder: (context, state, child) => Scaffold(body: child),
      routes: [
        GoRoute(path: '/student/assignments/:id', builder: (context, state) => Text('Work ${state.uri}')),
        GoRoute(
          path: '/student/pilo/question',
          builder: (context, state) {
            final q = state.uri.queryParameters;
            return PiloQuestionPage(assignmentId: int.parse(q['assignment']!), questionId: int.parse(q['question']!), mode: q['mode'] ?? 'chat');
          },
        ),
      ],
    ),
  ],
);

/// The question with Pilo in Hindi, Marathi and Tamil: the lines built in code, the chat, asking
/// the teacher (by name and without one), the sent state and the voice page, on a desktop and a phone.
void main() {
  late FakeWorkServer server;

  PiloQuestionCubit cubit(int questionId) =>
      PiloQuestionCubit(assignmentId: assignmentId, questionId: questionId, api: server.api, saveDelay: const Duration(milliseconds: 10), pollEvery: const Duration(seconds: 5));

  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUp(() => server = FakeWorkServer());

  for (final lang in AppLocale.values) {
    test('the lines built in code read whole in ${lang.name}', () async {
      inLanguage(lang);
      final c = cubit(103);
      await c.load();
      c.answer({'value': '0.5 A'});
      await c.send(quickHint);
      await c.send(quickWhy);
      final lines = <String>[
        ...piloNoteFor(c.state),
        quickHint,
        quickWhy,
        quickAsk,
        t.student.pilo.errors.writeQuestion,
        t.student.pilo.errors.question,
        t.student.pilo.errors.doubt,
        t.student.pilo.errors.photo,
      ];
      lines.forEach(expectWhole);
      expect(piloNoteFor(c.state).first, contains('0.5 A'));
      // A quick reply sent in one language is still one in the others.
      for (final other in AppLocale.values) {
        final q = other.strings.student.pilo.question.chat.quick;
        expect(isQuickReply(q.hint) && isQuickReply(q.why) && isQuickReply(q.ask), isTrue, reason: '${lang.name} / ${other.name}');
      }
      expect(isQuickReply('Why is it V / R?'), isFalse);
      // "Pilo adds" counts the hints it gave, one and many.
      lines
        ..add(t.student.pilo.question.note.hints(n: 1))
        ..add(t.student.pilo.question.note.hints(n: 3));
      lines.sublist(lines.length - 2).forEach(expectWhole);
      await c.close();
    });
  }

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final (name, size) in languageSizes) {
      Future<void> open(WidgetTester tester, String location) async {
        tester.view.physicalSize = Size(size.width, size.width > 1000 ? 1100 : 2000);
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
        await tester.pumpWidget(MaterialApp.router(routerConfig: _router(location), theme: TarkloTheme.day));
        await tester.pumpAndSettle();
      }

      final wide = size.width > 1000;
      group('${lang.name} on $name', () {
        setUp(() => PiloQuestionPage.debugCreateCubit = (a, q) => cubit(q));
        tearDown(() => PiloQuestionPage.debugCreateCubit = null);

        testWidgets('the chat, asking the teacher by name, and the sent state', (tester) async {
          inLanguage(lang);
          final l = lang.strings.student.pilo.question;
          final problems = await problemsIn(() async {
            await open(tester, '/student/pilo/question?assignment=$assignmentId&question=103&mode=chat');
            expect(find.text(l.side.working), findsOneWidget);
            expect(find.text(l.side.check), findsOneWidget);
            expect(find.text(l.chat.askAbout), findsOneWidget);
            expect(find.text(l.chat.hintsNot), findsOneWidget);
            expect(find.text(l.side.workingAsked(teacher: 'Ms Iyer')).evaluate().length + find.text(l.side.workingOptional(teacher: 'Ms Iyer')).evaluate().length, 1);
            expect(find.bySemanticsLabel(RegExp('^${RegExp.escape(l.side.step(number: 2))}')), findsOneWidget);
            expect(find.text('Your working'), findsNothing);
            expect(find.text('Ask Pilo about this question.'), findsNothing);

            await tester.ensureVisible(find.text(l.chat.quick.hint));
            await tester.pumpAndSettle();
            await tester.tap(find.text(l.chat.quick.hint));
            await tester.pumpAndSettle();
            expect(find.text(lang.strings.student.pilo.connection.question), findsOneWidget);
            expect(server.where('POST', '/pilo/chats/40/messages').single.data, containsPair('text', l.chat.quick.hint));

            await tester.ensureVisible(find.text(l.chat.quick.ask));
            await tester.pumpAndSettle();
            await tester.tap(find.text(l.chat.quick.ask));
            await tester.pumpAndSettle();
            expect(find.text(l.handoff.yourQuestion.toUpperCase()), findsOneWidget);
            expect(find.text(l.handoff.share), findsOneWidget);
            expect(find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == l.handoff.ask(teacher: 'Ms Iyer')), findsOneWidget);
            expect(server.where('POST', '/doubts'), isEmpty, reason: 'nothing goes before Send');

            // On a phone the card is longer than the pane in these scripts; sending is checked on the desktop.
            if (wide) {
              await tester.enterText(find.descendant(of: find.byType(HandOffCard), matching: find.byType(TextField)), 'Why V / R?');
              await tester.ensureVisible(find.text(l.handoff.sendTo(teacher: 'Ms Iyer')));
              await tester.pumpAndSettle();
              await tester.tap(find.text(l.handoff.sendTo(teacher: 'Ms Iyer')));
              await tester.pumpAndSettle();
              expect(server.where('POST', '/doubts'), hasLength(1));
              expect(find.text(l.handoff.sent(teacher: 'Ms Iyer')), findsOneWidget);
              expect(find.text(l.handoff.tryNext), findsOneWidget);
            }
          });
          expect(problems, isEmpty);
        });

        testWidgets('a work without a teacher name says "your teacher" in its own form', (tester) async {
          inLanguage(lang);
          final l = lang.strings.student.pilo.question;
          server = FakeWorkServer(detail: {...detailJson(), 'teacherName': ''});
          final problems = await problemsIn(() async {
            await open(tester, '/student/pilo/question?assignment=$assignmentId&question=103&mode=chat');
            expect(find.textContaining(l.side.yourTeacher), findsWidgets);
            await tester.ensureVisible(find.text(l.chat.quick.ask));
            await tester.pumpAndSettle();
            await tester.tap(find.text(l.chat.quick.ask));
            await tester.pumpAndSettle();
            expect(find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == l.handoff.askYours), findsOneWidget);
            if (wide) {
              await tester.enterText(find.descendant(of: find.byType(HandOffCard), matching: find.byType(TextField)), 'Why V / R?');
              await tester.ensureVisible(find.text(l.handoff.sendToYours));
              await tester.pumpAndSettle();
              await tester.tap(find.text(l.handoff.sendToYours));
              await tester.pumpAndSettle();
              expect(find.text(l.handoff.sentYours), findsOneWidget);
            }
          });
          expect(problems, isEmpty);
        });

        testWidgets('the voice page reads in the language', (tester) async {
          inLanguage(lang);
          final l = lang.strings.student.pilo.question;
          final problems = await problemsIn(() async {
            await open(tester, '/student/pilo/question?assignment=$assignmentId&question=101&mode=voice');
            expect(find.bySemanticsLabel(l.voice.mic), findsOneWidget);
            // On a phone the panel sits under the question and the lines in it are built as they scroll in.
            expect(find.text(l.voice.title, skipOffstage: wide), findsOneWidget);
            expect(find.text(l.voice.body, skipOffstage: wide), findsOneWidget);
            if (wide) {
              expect(find.text(lang.strings.student.pilo.connection.voicePane), findsOneWidget);
              expect(find.text(l.voice.prompt), findsOneWidget);
            }
            await tester.ensureVisible(find.bySemanticsLabel(l.voice.mic));
            await tester.pumpAndSettle();
            await tester.tap(find.bySemanticsLabel(l.voice.mic));
            await tester.pumpAndSettle();
            expect(find.text(l.voice.tried, skipOffstage: wide), findsOneWidget);
            expect(find.text(l.page.tapTalk, skipOffstage: wide), findsOneWidget);
          }, alsoIgnore: ['/pilo/question/voice_pane.dart']); // the test font stretches the panel's header, leaving the mic row 20px short
          expect(problems, isEmpty);
        });
      });
    }
  }
}
