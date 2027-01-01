import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/student/doodle/doodle_question_page.dart';
import 'package:tarklo/features/student/doodle/question/hand_off.dart';
import 'package:tarklo/features/student/doodle/question/doodle_question_cubit.dart';
import 'package:tarklo/ui/ui.dart';

import '../work/fake_work_server.dart';

GoRouter _router(String initial) => GoRouter(
  initialLocation: initial,
  routes: [
    ShellRoute(
      builder: (context, state, child) => Scaffold(body: child),
      routes: [
        GoRoute(path: '/student/assignments/:id', builder: (context, state) => Text('Work ${state.uri}')),
        GoRoute(
          path: '/student/doodle/question',
          builder: (context, state) {
            final q = state.uri.queryParameters;
            return DoodleQuestionPage(assignmentId: int.parse(q['assignment']!), questionId: int.parse(q['question']!), mode: q['mode'] ?? 'chat');
          },
        ),
      ],
    ),
  ],
);

void main() {
  late FakeWorkServer server;

  DoodleQuestionCubit cubit(int questionId) =>
      DoodleQuestionCubit(assignmentId: assignmentId, questionId: questionId, api: server.api, saveDelay: const Duration(milliseconds: 10), pollEvery: const Duration(seconds: 5));

  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUp(() => server = FakeWorkServer());

  group('cubit', () {
    test('creates the chat for this question once, stores messages, and says Doodle is not connected', () async {
      final c = cubit(103);
      await c.load();
      expect(c.state.question!.id, 103);
      expect(c.state.chat, isNull);
      expect(await c.send('How do I start?'), isTrue);
      expect(await c.send('Ek aur hint'), isTrue);
      final created = server.where('POST', '/doodle/chats');
      expect(created, hasLength(1));
      expect(created.single.data, containsPair('assignmentId', assignmentId));
      expect(created.single.data, containsPair('questionId', 103));
      expect(c.state.messages.map((m) => m.text), ['How do I start?', 'Ek aur hint']);
      expect(c.state.awaitingReply, isTrue);
      await c.close();
    });

    test('reuses the stored chat for this question', () async {
      server.chats = [
        {'id': 41, 'title': 'Q3', 'kind': 'text', 'assignmentId': assignmentId, 'questionId': 103, 'lastMessageAt': '2026-11-26T09:00:00Z', 'createdAt': '2026-11-26T09:00:00Z'},
      ];
      server.chatMessages = [
        {'id': 1, 'role': 'student', 'text': 'Hi', 'createdAt': '2026-11-26T09:00:00Z'},
      ];
      final c = cubit(103);
      await c.load();
      expect(c.state.chat!.id, 41);
      await c.send('Again');
      expect(server.where('POST', '/doodle/chats'), isEmpty);
      expect(server.where('POST', '/doodle/chats/41/messages'), hasLength(1));
      await c.close();
    });

    test('Check saves the answer and never says right or wrong', () async {
      final c = cubit(103);
      await c.load();
      c.answer({'value': '2 A'});
      await c.check();
      expect(server.saves().single.data, {
        'response': {'value': '2 A'},
        'flagged': false,
      });
      expect(c.state.checked, isTrue);
      await c.close();
    });

    test('Doodle adds only what is known, and the doubt goes with the chat when shared', () async {
      final c = cubit(103);
      await c.load();
      expect(doodleNoteFor(c.state), isEmpty);
      c.answer({'value': '0.5 A'});
      await c.send('Is R / V right?');
      expect(doodleNoteFor(c.state), ['Answer so far: 0.5 A']);
      c.openHandoff();
      expect(await c.sendDoubt('Why is it V / R?', shareChat: true), isTrue);
      final body = server.where('POST', '/doubts').single.data as Map;
      expect(body['kind'], 'doubt');
      expect(body['questionId'], 103);
      expect(body['doodleChatId'], c.state.chat!.id);
      expect(body['shareChat'], isTrue);
      expect(body['doodleNote'], ['Answer so far: 0.5 A']);
      expect(c.state.doubt, isNotNull);
      expect(c.state.handoffOpen, isFalse);

      server.thread = [
        {
          'id': 1,
          'author': {'id': 't1', 'name': 'Ms Iyer', 'initials': 'MI'},
          'role': 'teacher',
          'text': 'Divide both sides by R.',
          'createdAt': '2026-11-26T10:05:00Z',
        },
      ];
      await c.refreshDoubt();
      expect(c.state.teacherReplies.single.text, 'Divide both sides by R.');
      await c.close();
    });

    test('an empty question to the teacher is not sent', () async {
      final c = cubit(103);
      await c.load();
      expect(await c.sendDoubt('  ', shareChat: false), isFalse);
      expect(c.state.handoffError, isNotNull);
      expect(server.where('POST', '/doubts'), isEmpty);
      await c.close();
    });
  });

  group('page', () {
    setUp(() => DoodleQuestionPage.debugCreateCubit = (a, q) => cubit(q));
    tearDown(() => DoodleQuestionPage.debugCreateCubit = null);

    Future<GoRouter> open(WidgetTester tester, String location, {Size size = const Size(1440, 1100)}) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
      final router = _router(location);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router, theme: TarkloTheme.day));
      await tester.pumpAndSettle();
      return router;
    }

    testWidgets('chat, asking the teacher inline, and the sent state', (tester) async {
      await open(tester, '/student/doodle/question?assignment=$assignmentId&question=103&mode=chat');
      expect(find.text('Electricity · test 3'), findsOneWidget);
      expect(find.text('A 12 V battery drives 0.5 A through a lamp. Find its resistance.'), findsOneWidget);
      expect(find.text('Your working'), findsOneWidget);
      expect(find.text('Add a photo of your working'), findsOneWidget);

      await tester.tap(find.text('Ek aur hint'));
      await tester.pumpAndSettle();
      expect(find.textContaining("Doodle isn't connected yet"), findsOneWidget);

      await tester.ensureVisible(find.text('Teacher se poochna hai'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Teacher se poochna hai'));
      await tester.pumpAndSettle();
      expect(find.text('YOUR QUESTION'), findsOneWidget);
      expect(find.text('Share my chat with Doodle for this question'), findsOneWidget);
      expect(server.where('POST', '/doubts'), isEmpty, reason: 'nothing goes before Send');

      await tester.enterText(find.descendant(of: find.byType(HandOffCard), matching: find.byType(TextField)), 'Why V / R?');
      await tester.ensureVisible(find.text('Send to Ms Iyer'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send to Ms Iyer'));
      await tester.pumpAndSettle();
      expect(server.where('POST', '/doubts'), hasLength(1));
      expect(find.textContaining('Sent to Ms Iyer'), findsOneWidget);
      expect(find.text('Try the next question meanwhile'), findsOneWidget);
    });

    testWidgets('voice shows the cobalt mic and Doodle not connected', (tester) async {
      await open(tester, '/student/doodle/question?assignment=$assignmentId&question=101&mode=voice');
      expect(find.bySemanticsLabel('Talk to Doodle'), findsOneWidget);
      expect(find.textContaining("Doodle's voice isn't connected yet"), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Talk to Doodle'));
      await tester.pumpAndSettle();
      expect(find.text("Doodle can't listen yet. Nothing was recorded or sent."), findsOneWidget);
    });

    testWidgets('steps open other questions and the page holds up on a phone', (tester) async {
      final router = await open(tester, '/student/doodle/question?assignment=$assignmentId&question=101', size: const Size(390, 900));
      expect(tester.takeException(), isNull);
      await tester.tap(find.bySemanticsLabel(RegExp(r'^Question 2')));
      await tester.pumpAndSettle();
      expect(router.routerDelegate.currentConfiguration.uri.toString(), contains('question=102'));
    });
  });
}
