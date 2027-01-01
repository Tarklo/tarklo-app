import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/papers/papers_page.dart';
import 'package:tarklo/repositories/api_client.dart';
import 'package:tarklo/ui/ui.dart';

import 'fakes.dart';

late FakeServer server;

Future<GoRouter> pumpPapers(WidgetTester tester, {Size size = const Size(1280, 1600), String location = '/papers'}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  ApiClient.instance.dio.httpClientAdapter = server;
  Widget landing(String name) => Scaffold(body: Builder(builder: (context) => Text('$name ${GoRouterState.of(context).uri}')));
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/papers',
        pageBuilder: (_, state) => NoTransitionPage(
          child: Scaffold(body: PapersPage(paperId: int.tryParse(state.uri.queryParameters['paper'] ?? ''))),
        ),
      ),
      GoRoute(path: '/banks', builder: (_, _) => landing('banks')),
      GoRoute(path: '/assignments/new', builder: (_, _) => landing('new work')),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      theme: TarkloTheme.day,
      routerConfig: router,
      builder: (context, child) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

String uri(GoRouter r) => r.routerDelegate.currentConfiguration.uri.toString();

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  final bank = {
    1: questionJson(1, text: 'Which instrument measures current?', options: ['Voltmeter', 'Ammeter', 'Galvanometer', 'Rheostat'], answerIndex: 1),
    2: questionJson(2, type: 'msq', points: 2, difficulty: 'medium'),
    3: questionJson(3, type: 'nat', points: 2, difficulty: 'medium', text: 'Find the potential difference'),
    4: questionJson(4, type: 'subjective', points: 5, difficulty: 'hard', text: "State Ohm's law"),
    5: questionJson(5, points: 3, text: 'Unused bank question'),
    6: groupJson(6),
  };

  setUp(() {
    server = FakeServer()
      ..on('GET /papers', (_) => [summaryJson(1, title: 'Unit test'), summaryJson(2, status: 'ready', title: 'Quiz')])
      ..on(
        'GET /papers/1',
        (_) => detailJson(
          1,
          target: 12,
          title: 'Unit test',
          sections: [
            [bank[1]!, bank[2]!],
            [bank[3]!],
            [bank[4]!],
          ],
        ),
      )
      ..on('GET /papers/2', (_) => detailJson(2, status: 'ready', title: 'Quiz'))
      ..on('PUT /papers/1/sections', echoSections(1, bank, target: 12, title: 'Unit test'))
      ..on(
        'GET /banks',
        (_) => [
          {'id': 1, 'name': "Ohm's law", 'createdAt': '2026-11-01T00:00:00Z', 'updatedAt': '2026-11-01T00:00:00Z'},
        ],
      )
      ..on('GET /questions', (_) => bank.values.toList())
      ..on('GET /assignments/past', (_) => []);
  });

  for (final size in const [Size(1440, 1600), Size(1280, 1600), Size(1024, 2400), Size(820, 3000), Size(380, 4200)]) {
    testWidgets('lays out without overflow at ${size.width.toInt()}px', (tester) async {
      await pumpPapers(tester, size: size);
      expect(find.text('Question papers'), findsOneWidget);
      expect(find.text('2 papers · 1 draft'), findsOneWidget);
      expect(find.text('Unit test 1'), findsWidgets);
      expect(find.text('10 of 12 marks'), findsOneWidget);
      expect(find.text('2 marks to go'), findsOneWidget);
      expect(find.text('Section A'.toUpperCase()), findsNothing);
      expect(find.text('Make Set B'), findsOneWidget);
      expect(find.text('Answer key'), findsOneWidget);
      expect(find.text('Add from banks or past assignments'), findsNWidgets(3));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('choosing a paper puts it in the URL', (tester) async {
    final router = await pumpPapers(tester);
    await tester.tap(find.text('Quiz 2'));
    await tester.pumpAndSettle();
    expect(uri(router), '/papers?paper=2');
    expect(find.text('No questions in this section yet.'), findsNWidgets(3));
  });

  testWidgets('the answer key shows answers on the sheet, and Set B rotates them', (tester) async {
    server.on('PUT /papers/1', (_) => {...detailJson(1, target: 12, title: 'Unit test'), 'hasSetB': true});
    await pumpPapers(tester);
    expect(find.text('Answer: 6 V'), findsNothing);
    await tester.tap(find.text('Answer key'));
    await tester.pumpAndSettle();
    expect(find.text('Answer: 6 V'), findsOneWidget);
    expect(find.text('(a) Voltmeter'), findsOneWidget);

    await tester.tap(find.text('Make Set B'));
    await tester.pumpAndSettle();
    expect(find.text('Set B'), findsOneWidget);
    expect(find.text('(a) Ammeter'), findsOneWidget);
    expect(find.textContaining('Changing the numbers in Set B needs Folio'), findsOneWidget);
    await tester.pump(const Duration(seconds: 7));
  });

  testWidgets('remove offers Undo and saves', (tester) async {
    await pumpPapers(tester);
    await tester.tap(find.byTooltip('Remove').first);
    await tester.pumpAndSettle();
    expect(find.text('Undo'), findsOneWidget);
    expect(server.sent('PUT /papers/1/sections'), hasLength(1));
    expect(find.text('9 of 12 marks'), findsOneWidget);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('10 of 12 marks'), findsOneWidget);
    await tester.pump(const Duration(seconds: 7));
  });

  testWidgets('a failed save rolls back with an inline error', (tester) async {
    server.on('PUT /papers/1/sections', (_) => const FakeError(0));
    await pumpPapers(tester);
    await tester.tap(find.byTooltip('Move down').first);
    await tester.pumpAndSettle();
    expect(find.text("Couldn't save that change. Check your connection and try again."), findsOneWidget);
    await tester.pump(const Duration(seconds: 7));
  });

  testWidgets('the drawer adds bank questions and marks the ones already in', (tester) async {
    await pumpPapers(tester);
    await tester.tap(find.text('Add from banks or past assignments').first);
    await tester.pumpAndSettle();
    expect(find.text('Add questions'), findsWidgets);
    expect(find.textContaining('already in this paper'), findsNWidgets(4));
    await tester.tap(find.text('Unused bank question 5'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add 1 question · 3 marks'));
    await tester.pumpAndSettle();
    expect(find.text('1 question added to Section A'), findsOneWidget);
    expect(find.text('13 of 12 marks'), findsOneWidget);
    expect(find.text('1 mark over'), findsOneWidget);
    await tester.pump(const Duration(seconds: 7));
  });

  for (final width in [1280.0, 400.0]) {
    testWidgets('a group is one pick with its parts, filtered by its chip, and lands as one numbered item (${width.toInt()}px)', (tester) async {
      await pumpPapers(tester, size: Size(width, 1600));
      await tester.ensureVisible(find.text('Add from banks or past assignments').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add from banks or past assignments').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Group').first);
      await tester.pumpAndSettle();
      expect(find.text('Series circuit'), findsOneWidget);
      expect(find.text('Unused bank question 5'), findsNothing);
      expect(find.textContaining('Group · 3 parts · Medium · 6 marks'), findsOneWidget);
      expect(find.textContaining('The two resistors carry the same', findRichText: true), findsOneWidget);
      await tester.tap(find.text('Series circuit'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add 1 question · 6 marks'));
      await tester.pumpAndSettle();
      expect(find.text('1 question added to Section C'), findsOneWidget);
      final body = server.sent('PUT /papers/1/sections').last.data as Map<String, dynamic>;
      expect((body['sections'] as List)[2]['items'], [
        {'type': 'subjective', 'questionId': 4},
        {'type': 'group', 'questionId': 6},
      ]);
      // The sheet prints the group under one number with its parts.
      expect(find.text('(b)', skipOffstage: false), findsOneWidget);
      expect(find.text('Show your working', skipOffstage: false), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pump(const Duration(seconds: 7));
    });
  }

  testWidgets('Give to a class opens New assignment with the paper', (tester) async {
    final router = await pumpPapers(tester);
    await tester.tap(find.byTooltip('Paper options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Give to a class'));
    await tester.pumpAndSettle();
    expect(uri(router), '/assignments/new?paper=1');
  });

  testWidgets('Delete asks first, then opens the next paper', (tester) async {
    server.on('DELETE /papers/1', (_) => null);
    final router = await pumpPapers(tester, location: '/papers?paper=1');
    await tester.tap(find.byTooltip('Paper options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete paper'));
    await tester.pumpAndSettle();
    expect(find.text('Delete this paper?'), findsOneWidget);
    await tester.tap(find.text('Delete paper').last);
    await tester.pumpAndSettle();
    expect(server.sent('DELETE /papers/1'), hasLength(1));
    expect(uri(router), '/papers?paper=2');
    expect(find.text('Paper deleted'), findsOneWidget);
    expect(find.text('1 paper · 0 drafts'), findsOneWidget);
    await tester.pump(const Duration(seconds: 7));
  });

  testWidgets('Past assignments show how many got each question right', (tester) async {
    server.on(
      'GET /assignments/past',
      (_) => [
        {
          'id': 10,
          'title': "Ohm's law quiz",
          'classId': 3,
          'className': '10 A',
          'dueAt': '2026-11-18T10:00:00Z',
          'studentCount': 30,
          'questions': [
            {
              'questionId': 100,
              'type': 'mcq',
              'sourceQuestionId': 5,
              'bankId': 1,
              'text': 'Unused bank question 5',
              'points': 3,
              'difficulty': 'easy',
              'answered': 28,
              'correctRate': 64.3,
            },
          ],
        },
      ],
    );
    await pumpPapers(tester);
    await tester.tap(find.text('Add from banks or past assignments').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Past assignments'));
    await tester.pumpAndSettle();
    expect(find.textContaining('64% got it right'), findsOneWidget);
    expect(find.text("Ohm's law quiz · 10 A"), findsOneWidget);
    await tester.tap(find.text('Unused bank question 5'));
    await tester.pumpAndSettle();
    expect(find.text('Add 1 question · 3 marks'), findsOneWidget);
  });

  testWidgets('with no papers, New paper opens the step and creates one', (tester) async {
    server
      ..on('GET /papers', (_) => [])
      ..on('POST /papers', (o) => {...detailJson(9), 'title': (o.data as Map)['title']});
    final router = await pumpPapers(tester);
    expect(find.text('No papers yet.'), findsOneWidget);
    await tester.tap(find.text('New paper'));
    await tester.pumpAndSettle();
    // (The empty-title error isn't exercised here: TkTextField's error AnimatedSize trips an
    // assertion under reduced motion, which these tests use.)
    await tester.enterText(find.byType(TextField).first, 'Monthly test');
    await tester.tap(find.text('Create paper'));
    await tester.pumpAndSettle();
    expect(uri(router), '/papers?paper=9');
    expect(find.text('Monthly test created'), findsOneWidget);
    expect(find.text('Draft with Folio'), findsOneWidget);
    await tester.pump(const Duration(seconds: 7));
  });
}
