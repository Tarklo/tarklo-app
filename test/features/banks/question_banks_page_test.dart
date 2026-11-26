import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/banks/question_banks_page.dart';
import 'package:tarklo/features/banks/widgets/question_card.dart';
import 'package:tarklo/repositories/api_client.dart';
import 'package:tarklo/ui/ui.dart';

import 'fake_server.dart';

/// Pumps a few frames so requests answer and entrances run (Zuro's loop never settles).
Future<void> frames(WidgetTester tester, [int n = 12]) async {
  for (var i = 0; i < n; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> tapOn(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
}

Future<GoRouter> pumpPage(WidgetTester tester, Size size, FakeServer server, {String location = '/banks'}) async {
  ApiClient.instance.dio.httpClientAdapter = server;
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/banks',
        builder: (context, state) {
          final q = state.uri.queryParameters;
          return Scaffold(
            body: QuestionBanksPage(bankId: int.tryParse(q['bank'] ?? ''), focusSearch: q['search'] == '1'),
          );
        },
      ),
      GoRoute(
        path: '/papers',
        builder: (_, _) => const Scaffold(body: Text('Papers')),
      ),
      GoRoute(
        path: '/zuro',
        builder: (_, _) => const Scaffold(body: Text('Zuro')),
      ),
    ],
  );
  await tester.pumpWidget(MaterialApp.router(theme: TarkloTheme.day, routerConfig: router));
  await frames(tester);
  return router;
}

FakeServer server({bool empty = false}) => FakeServer({
  'GET /banks': (_) => empty
      ? <Object>[]
      : [
          bankJson(1, "Ohm's law", count: 3, mix: {'mcq': 1, 'msq': 1, 'nat': 1, 'subjective': 0}, points: 5, tags: ['electricity', 'board exam']),
          bankJson(2, 'Lenses', count: 0),
        ],
  'GET /questions': (c) => c.query['bankId'] == 2 || c.query['q'] != null
      ? <Object>[]
      : [
          questionJson(
            'mcq',
            10,
            1,
            text: 'Which instrument is connected in series to measure current?',
            options: ['Voltmeter', 'Ammeter', 'Galvanometer', 'Rheostat'],
            answerIndex: 1,
          ),
          questionJson(
            'msq',
            12,
            1,
            text: 'Which of these does resistance depend on? Pick all that apply.',
            points: 2,
            options: ['Length', 'Area', 'Material', 'Current'],
            answerIndices: [0, 1, 2],
          ),
          questionJson(
            'nat',
            11,
            1,
            text: 'A wire of resistance {R} carries {I}. Find the potential difference.',
            points: 2,
            answer: '6 V',
            hasVariables: true,
            difficulty: 'hard',
          ),
        ],
  'GET /papers': (_) => <Object>[],
  'GET /mcq/10': (_) => {
    'id': 10,
    'bankId': 1,
    'question': 'Which instrument?',
    'points': 1,
    'options': ['Voltmeter', 'Ammeter'],
    'answerIndex': 1,
    'difficulty': 'easy',
    'tags': ['meters'],
    'updatedAt': ts,
  },
  'DELETE /mcq/10': (_) => const Reply(204),
  'GET /nat/11': (_) => {'id': 11, 'bankId': 1, 'question': 'x', 'points': 2, 'answer': '6 V', 'variableConfig': <String, dynamic>{}, 'updatedAt': ts},
});

void main() {
  for (final (name, size) in [('desktop', const Size(1440, 1000)), ('phone', const Size(380, 800))]) {
    testWidgets('renders banks and questions on $name and puts the bank in the URL', (tester) async {
      final router = await pumpPage(tester, size, server());
      expect(find.text("Every question you've set"), findsOneWidget);
      expect(find.text('Lenses'), findsOneWidget);
      expect(find.text('Ammeter'), findsOneWidget);
      expect(router.routerDelegate.currentConfiguration.uri.toString(), '/banks?bank=1');

      // Open the numerical question: its variables load.
      await tapOn(tester, find.textContaining('Find the potential difference'));
      await frames(tester, 4);
      expect(find.text('VARIABLES'), findsOneWidget);

      // Select a question: the bulk bar rises.
      await tapOn(tester, find.bySemanticsLabel('Select question').first);
      await frames(tester, 4);
      expect(find.text(' selected'), findsOneWidget);

      // Switch bank: the empty bank offers Add question.
      await tapOn(tester, find.text('Lenses'));
      await frames(tester);
      expect(find.text('No questions yet'), findsOneWidget);
      expect(router.routerDelegate.currentConfiguration.uri.toString(), '/banks?bank=2');
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('no banks yet offers New bank, which opens inline', (tester) async {
    await pumpPage(tester, const Size(1280, 900), server(empty: true));
    expect(find.text('No question banks yet'), findsOneWidget);
    await tester.tap(find.widgetWithText(TkButton, 'New bank').last);
    await frames(tester, 4);
    expect(find.text('New question bank'), findsOneWidget);
    await tester.tap(find.text('Create bank'));
    await frames(tester, 4);
    expect(find.text('Give the bank a name.'), findsOneWidget);
  });

  testWidgets('Add question opens the editor drawer for that type', (tester) async {
    await pumpPage(tester, const Size(1440, 1000), server());
    await tester.tap(find.text('Add question').first);
    await frames(tester, 4);
    await tester.tap(find.text('Numerical answer'));
    await frames(tester, 6);
    expect(find.text('New · Numerical answer'), findsOneWidget);
    await tester.tap(find.text('Save question'));
    await frames(tester, 4);
    expect(find.text('Write the question.'), findsOneWidget);
    expect(find.text('Give the answer.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('search with no hits shows the empty search state', (tester) async {
    await pumpPage(tester, const Size(1440, 1000), server(), location: '/banks?search=1');
    await tester.enterText(find.byType(TextField).first, 'zzz');
    await frames(tester, 6);
    expect(find.text('Nothing matches “zzz”'), findsOneWidget);
    expect(find.text('No banks match that search.'), findsOneWidget);
  });

  testWidgets('card actions on a tablet: Zuro waits, Edit loads the question, Delete offers Undo', (tester) async {
    final fake = server();
    await pumpPage(tester, const Size(1024, 900), fake);
    final card = find.ancestor(of: find.text('Ammeter'), matching: find.byType(QuestionCard));

    await tapOn(tester, find.descendant(of: card, matching: find.bySemanticsLabel('Make variants')));
    await frames(tester, 20);
    expect(find.text('Make variants'), findsWidgets);
    expect(find.byType(ZuroNotConnected), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Close').last);
    await frames(tester, 6);

    await tapOn(tester, find.descendant(of: card, matching: find.bySemanticsLabel('Edit')));
    await frames(tester, 8);
    expect(find.text('Edit · Multiple choice'), findsOneWidget);
    expect(find.text('meters'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await frames(tester, 6);

    await tapOn(tester, find.descendant(of: card, matching: find.bySemanticsLabel('More')));
    await frames(tester, 4);
    await tester.tap(find.text('Delete').first);
    await frames(tester, 6);
    expect(find.text('Question deleted'), findsOneWidget);
    expect(find.text('Ammeter'), findsNothing);
    await tester.tap(find.text('Undo'));
    await frames(tester, 6);
    expect(find.text('Ammeter'), findsOneWidget);
    await frames(tester, 70);
    expect(fake.callsTo('DELETE', '/mcq/10'), isEmpty);
    expect(tester.takeException(), isNull);
  });
}
