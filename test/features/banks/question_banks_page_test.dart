import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/banks/question_banks_page.dart';
import 'package:tarklo/features/banks/widgets/question_card.dart';
import 'package:tarklo/repositories/api_client.dart';
import 'package:tarklo/ui/ui.dart';

import 'fake_server.dart';

/// Pumps a few frames so requests answer and entrances run (Folio's loop never settles).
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
        path: '/folio',
        builder: (_, _) => const Scaffold(body: Text('Folio')),
      ),
    ],
  );
  await tester.pumpWidget(MaterialApp.router(theme: TarkloTheme.day, routerConfig: router));
  await frames(tester);
  return router;
}

FakeServer server({bool empty = false, Map<String, Handler> extra = const {}}) => FakeServer({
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
  ...extra,
});

/// A bank holding one of each new kind: blanks, match, ordering, a group, and a true or false preset.
Map<String, Handler> newTypes() => {
  'GET /questions': (c) => c.query['bankId'] == 2 || c.query['q'] != null
      ? <Object>[]
      : [
          {
            ...questionJson('fill_blank', 60, 1, text: 'The SI unit of current is the {{1}}.', points: 2),
            'blanks': [
              {
                'id': 1,
                'kind': 'text',
                'accepted': ['ampere', 'A'],
              },
            ],
          },
          {
            ...questionJson('match', 61, 1, text: 'Match each quantity with its unit.', points: 4),
            'left': ['Current', 'Power'],
            'right': ['watt', 'ampere'],
            'pairs': [
              [0, 1],
              [1, 0],
            ],
            'matchMode': 'one_to_one',
            'scoring': 'per_pair',
          },
          {
            ...questionJson('ordering', 62, 1, text: "Put the steps for verifying Ohm's law in order.", points: 3),
            'items': ['Connect the meters', 'Close the key', 'Repeat with the rheostat', 'Plot V against I'],
            'scoring': 'adjacent_pairs',
            'working': {'policy': 'required', 'methodMarks': 1},
          },
          {
            ...questionJson('mcq', 63, 1, text: 'Resistance doubles when length doubles.', options: ['True', 'False'], answerIndex: 0),
            'preset': 'true_false',
          },
          {
            ...questionJson('group', 64, 1, text: '', points: 3),
            'title': 'Reading a circuit',
            'stimulus': 'A 6 V battery and two resistors in series.',
            'children': [
              {
                ...questionJson('mcq', 65, 1, text: 'The resistors carry the same', options: ['current', 'voltage'], answerIndex: 0),
                'groupId': 64,
                'position': 1,
              },
              {...questionJson('nat', 66, 1, text: 'Find the voltage across the 4 Ω resistor.', points: 2, answer: '4 V'), 'groupId': 64, 'position': 2},
            ],
          },
        ],
  'POST /banks/1/fill-blank': (c) => {...(c.body as Map), 'id': 70, 'bankId': 1, 'createdAt': ts, 'updatedAt': ts},
  'POST /banks/1/mcq': (c) => {...(c.body as Map), 'id': 71, 'bankId': 1, 'createdAt': ts, 'updatedAt': ts},
  'DELETE /mcq/71': (_) => const Reply(204),
};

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

  testWidgets('card actions on a tablet: Folio waits, Edit loads the question, Delete offers Undo', (tester) async {
    final fake = server();
    await pumpPage(tester, const Size(1024, 900), fake);
    final card = find.ancestor(of: find.text('Ammeter'), matching: find.byType(QuestionCard));

    await tapOn(tester, find.descendant(of: card, matching: find.bySemanticsLabel('Make variants')));
    await frames(tester, 20);
    expect(find.text('Make variants'), findsWidgets);
    expect(find.byType(FolioNotConnected), findsOneWidget);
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

  testWidgets('new types show their bodies, preset pill and working badge; Groups has its tab', (tester) async {
    await pumpPage(tester, const Size(1440, 1000), server(extra: newTypes()));
    expect(find.text('(1) ______'), findsOneWidget);
    expect(find.textContaining('(1) ampere / A', findRichText: true), findsOneWidget);
    expect(find.text('LIST I'), findsOneWidget);
    expect(find.textContaining('Key A–ii  B–i · scored per pair', findRichText: true), findsOneWidget);
    expect(find.text('Close the key'), findsOneWidget);
    expect(find.text('Working required · 1 mark'), findsOneWidget);
    expect(find.text('True or false'), findsOneWidget);
    expect(find.text('Reading a circuit'), findsOneWidget);
    expect(find.text('(b)'), findsOneWidget);
    expect(find.text('Groups'), findsOneWidget);
    expect(find.text('Blanks'), findsWidgets);

    await tapOn(tester, find.text('Groups'));
    await frames(tester, 6);
    expect(find.text('Reading a circuit'), findsOneWidget);
    expect(find.text('Close the key'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('fill in the blanks: Insert blank adds a row, Save sends the blanks', (tester) async {
    final fake = server(extra: newTypes());
    await pumpPage(tester, const Size(1440, 1000), fake);
    await tester.tap(find.text('Add question').first);
    await frames(tester, 4);
    expect(find.text('Ready-made formats'), findsOneWidget);
    await tester.tap(find.text('Fill in the blanks'));
    await frames(tester, 6);
    expect(find.text('New · Fill in the blanks'), findsOneWidget);
    expect(find.text('Student working'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'The SI unit of charge is the {{1}}.'), 'The SI unit of charge is the');
    await tester.tap(find.text('Insert blank at cursor'));
    await frames(tester, 4);
    expect(find.text('(1)'), findsOneWidget);
    await tester.tap(find.text('Save question'));
    await frames(tester, 4);
    expect(find.text('Give at least one accepted answer.'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Separate answers with commas'), 'coulomb, C');
    await tapOn(tester, find.text('Required'));
    await frames(tester, 4);
    await tester.tap(find.text('Save question'));
    await frames(tester, 8);
    final body = fake.callsTo('POST', '/banks/1/fill-blank').single.body as Map;
    expect(body['question'], 'The SI unit of charge is the {{1}}');
    expect(body['blanks'], [
      {
        'id': 1,
        'kind': 'text',
        'accepted': ['coulomb', 'C'],
        'caseSensitive': false,
        'tolerance': 0.0,
      },
    ]);
    expect(body['working'], {'policy': 'required', 'methodMarks': 0});
    expect(find.text("Fill in the blanks saved to Ohm's law"), findsOneWidget);
    await frames(tester, 40);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Convert to MCQ from an ordering card makes an MCQ with Undo', (tester) async {
    final fake = server(extra: newTypes());
    await pumpPage(tester, const Size(1440, 1000), fake);
    final card = find.ancestor(of: find.text('Close the key'), matching: find.byType(QuestionCard));
    await tapOn(tester, find.descendant(of: card, matching: find.bySemanticsLabel('More')));
    await frames(tester, 4);
    await tester.tap(find.text('Convert to MCQ'));
    await frames(tester, 6);
    final body = fake.callsTo('POST', '/banks/1/mcq').single.body as Map;
    expect(body['options'], hasLength(4));
    expect(find.text("MCQ made in Ohm's law"), findsOneWidget);
    await tester.tap(find.text('Undo'));
    await frames(tester, 6);
    expect(fake.callsTo('DELETE', '/mcq/71'), hasLength(1));
    expect(tester.takeException(), isNull);
  });

  testWidgets('every editor in the Add question menu opens', (tester) async {
    await pumpPage(tester, const Size(1440, 1000), server());
    for (final (item, title) in [
      ('Match the following', 'New · Match the following'),
      ('Put in order', 'New · Put in order'),
      ('Question group', 'New · Question group'),
      ('True or false', 'New · True or false'),
      ('Assertion and reason', 'New · Assertion and reason'),
      ('Essay or long answer', 'New · Essay or long answer'),
    ]) {
      await tester.tap(find.text('Add question').first);
      await frames(tester, 4);
      await tester.ensureVisible(find.text(item).last);
      await frames(tester, 2);
      await tester.tap(find.text(item).last);
      await frames(tester, 6);
      expect(find.text(title), findsOneWidget, reason: item);
      await tester.tap(find.text('Cancel'));
      await frames(tester, 6);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('Label the image is tagged Soon and opens a note, not an editor', (tester) async {
    await pumpPage(tester, const Size(1440, 1000), server());
    await tester.tap(find.text('Add question').first);
    await frames(tester, 4);
    expect(find.text('Label the image'), findsOneWidget);
    expect(find.text('Soon'), findsOneWidget);
    await tester.tap(find.text('Label the image'));
    await frames(tester, 6);
    expect(find.textContaining('coming soon'), findsOneWidget);
    expect(find.textContaining('New ·'), findsNothing);
    await tester.pump(const Duration(seconds: 3));
    expect(tester.takeException(), isNull);
  });

  testWidgets('on a phone the new cards and editors fit', (tester) async {
    await pumpPage(tester, const Size(380, 800), server(extra: newTypes()));
    expect(find.text('Reading a circuit'), findsOneWidget);
    expect(tester.takeException(), isNull, reason: 'cards');
    for (final item in ['Fill in the blanks', 'Match the following', 'Put in order', 'Question group', 'Essay or long answer']) {
      await tapOn(tester, find.text('Add question').first);
      await frames(tester, 4);
      await tester.ensureVisible(find.text(item).last);
      await frames(tester, 2);
      await tester.tap(find.text(item).last);
      await frames(tester, 6);
      expect(find.text('New · $item'), findsOneWidget);
      expect(tester.takeException(), isNull, reason: item);
      await tester.tap(find.text('Cancel'));
      await frames(tester, 6);
    }
    expect(tester.takeException(), isNull);
  });
}
