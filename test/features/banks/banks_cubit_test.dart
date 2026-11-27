import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/banks/state/banks_cubit.dart';

import 'fake_server.dart';

const undo = Duration(milliseconds: 40);

Future<void> settle([Duration d = const Duration(milliseconds: 5)]) => Future<void>.delayed(d);

/// Waits (up to 2 s) for [done]; the fake answers on later microtasks.
Future<void> until(bool Function() done) async {
  for (var i = 0; i < 400 && !done(); i++) {
    await settle();
  }
}

/// Two banks: 1 "Ohm's law" with an MCQ and a numerical, 2 "Lenses" with one MCQ.
Map<String, Handler> routes({Map<String, Handler> extra = const {}}) => {
  'GET /banks': (_) => [
    bankJson(1, "Ohm's law", count: 2, mix: {'mcq': 1, 'msq': 0, 'nat': 1, 'subjective': 0}, points: 3),
    bankJson(2, 'Lenses', count: 1, mix: {'mcq': 1, 'msq': 0, 'nat': 0, 'subjective': 0}, points: 1),
  ],
  'GET /questions': (c) {
    final bankId = c.query['bankId'];
    final all = [
      questionJson('mcq', 10, 1, text: 'Which meter measures current?', options: ['Ammeter', 'Voltmeter'], answerIndex: 0, updatedAt: '2026-11-20T10:00:00Z'),
      questionJson('nat', 11, 1, text: 'Find V across {R}', points: 2, answer: '6 V', hasVariables: true, updatedAt: '2026-11-21T10:00:00Z'),
      questionJson('mcq', 20, 2, text: 'Power of a lens is in', options: ['dioptres', 'metres'], answerIndex: 0),
    ];
    final q = c.query['q'] as String?;
    return [
      for (final x in all)
        if ((bankId == null || x['bankId'] == bankId) && (q == null || (x['text'] as String).toLowerCase().contains(q))) x,
    ];
  },
  'GET /papers': (_) => [
    {'id': 5, 'title': 'Unit test 10 B', 'status': 'draft', 'totalMarks': 3, 'createdAt': ts, 'updatedAt': ts},
  ],
  ...extra,
};

Future<(BanksCubit, FakeServer)> loaded({int? initial, Map<String, Handler> extra = const {}}) async {
  final server = FakeServer(routes(extra: extra));
  final dio = server.dio();
  final cubit = BanksCubit(
    api: TarkloApi(dio: dio),
    initialBankId: initial,
    undoWindow: undo,
    searchDebounce: Duration.zero,
    flashFor: undo,
  );
  await cubit.load();
  await until(() => cubit.state.selectedQuestions != null && (cubit.state.draftPapers != null || cubit.state.draftPapersFailed));
  return (cubit, server);
}

const mcq10 = QuestionRef(type: QuestionType.mcq, questionId: 10);
const nat11 = QuestionRef(type: QuestionType.nat, questionId: 11);

void main() {
  test('loads the banks, picks the one in the URL and its questions', () async {
    final (cubit, server) = await loaded(initial: 2);
    expect(cubit.state.status, LoadStatus.loaded);
    expect(cubit.state.selectedBankId, 2);
    expect(cubit.state.selectedQuestions!.single.id, 20);
    expect(server.callsTo('GET', '/questions').single.query, {'bankId': 2});
    expect(cubit.state.draftPapers!.single.title, 'Unit test 10 B');
    await cubit.close();
  });

  test('an unknown bank in the URL falls back to the first bank', () async {
    final (cubit, _) = await loaded(initial: 99);
    expect(cubit.state.selectedBankId, 1);
    expect(cubit.state.visible.map((q) => q.id), [11, 10]);
    await cubit.close();
  });

  test('a failed load says what happened', () async {
    final server = FakeServer({'GET /banks': (_) => const Reply.offline()});
    final cubit = BanksCubit(api: TarkloApi(dio: server.dio()));
    await cubit.load();
    expect(cubit.state.status, LoadStatus.error);
    expect(cubit.state.error, loadBanksError);
    await cubit.close();
  });

  test('delete removes at once and only calls the server when the Undo window passes', () async {
    final (cubit, server) = await loaded(extra: {'DELETE /mcq/10': (_) => const Reply(204)});
    await cubit.deleteQuestions([mcq10]);
    expect(cubit.state.selectedQuestions!.map((q) => q.id), [11]);
    expect(cubit.state.selectedBank!.questionCount, 1);
    expect(server.callsTo('DELETE', '/mcq/10'), isEmpty);
    await until(() => server.callsTo('DELETE', '/mcq/10').isNotEmpty);
    expect(server.callsTo('DELETE', '/mcq/10'), hasLength(1));
    await cubit.close();
  });

  test('Undo puts the questions back and nothing is deleted', () async {
    final (cubit, server) = await loaded(extra: {'POST /questions/delete': (_) => const Reply(204)});
    await cubit.deleteQuestions([mcq10, nat11]);
    expect(cubit.state.selectedQuestions, isEmpty);
    cubit.undo();
    expect(cubit.state.selectedQuestions!.map((q) => q.id), [10, 11]);
    expect(cubit.state.flash, containsAll([mcq10, nat11]));
    await settle(undo * 2);
    expect(server.callsTo('POST', '/questions/delete'), isEmpty);
    await cubit.close();
  });

  test('a delete the server refuses comes back with an inline error', () async {
    final (cubit, _) = await loaded(extra: {'POST /questions/delete': (_) => const Reply.offline()});
    await cubit.deleteQuestions([mcq10, nat11]);
    await cubit.flushPending();
    expect(cubit.state.selectedQuestions!.map((q) => q.id), [10, 11]);
    expect(cubit.state.actionError, "Couldn't delete the questions. Check your connection and try again.");
    await cubit.close();
  });

  test('a second delete sends the first one straight away', () async {
    final (cubit, server) = await loaded(extra: {'DELETE /mcq/10': (_) => const Reply(204), 'DELETE /nat/11': (_) => const Reply(204)});
    await cubit.deleteQuestions([mcq10]);
    await cubit.deleteQuestions([nat11]);
    await until(() => server.callsTo('DELETE', '/mcq/10').isNotEmpty);
    expect(server.callsTo('DELETE', '/mcq/10'), hasLength(1));
    expect(server.callsTo('DELETE', '/nat/11'), isEmpty);
    await cubit.close();
  });

  test('move updates both banks, and rolls back when refused', () async {
    var refuse = false;
    final (cubit, server) = await loaded(
      extra: {
        'POST /questions/move': (_) => refuse ? const Reply(404, {'error': 'Not found'}) : const Reply(204),
        'GET /banks/1': (_) => bankJson(1, "Ohm's law", count: 1, mix: {'mcq': 0, 'msq': 0, 'nat': 1, 'subjective': 0}, points: 2),
        'GET /banks/2': (_) => bankJson(2, 'Lenses', count: 2, mix: {'mcq': 2, 'msq': 0, 'nat': 0, 'subjective': 0}, points: 2),
      },
    );
    expect(await cubit.moveQuestions([mcq10], 2), isTrue);
    expect(server.callsTo('POST', '/questions/move').single.body, {
      'refs': [
        {'type': 'mcq', 'questionId': 10},
      ],
      'toBankId': 2,
    });
    expect(cubit.state.selectedQuestions!.map((q) => q.id), [11]);
    expect(cubit.state.bankById(2)!.questionCount, 2);

    refuse = true;
    expect(await cubit.moveQuestions([nat11], 2), isFalse);
    expect(cubit.state.selectedQuestions!.map((q) => q.id), [11]);
    expect(cubit.state.actionError, contains("Couldn't move the question"));
    await cubit.close();
  });

  test('add to a paper appends to the last section and skips what is already there', () async {
    final paper = {
      'id': 5,
      'title': 'Unit test 10 B',
      'status': 'draft',
      'createdAt': ts,
      'updatedAt': ts,
      'sections': [
        {'name': 'Section A', 'note': 'Objective', 'items': <Object>[]},
        {
          'name': 'Section B',
          'note': 'Short answers',
          'items': [questionJson('nat', 11, 1)],
        },
      ],
    };
    final (cubit, server) = await loaded(extra: {'GET /papers/5': (_) => paper, 'PUT /papers/5/sections': (_) => paper});
    final result = await cubit.addToPaper([mcq10, nat11], cubit.state.draftPapers!.single);
    expect(result!.added, 1);
    expect(result.alreadyThere, 1);
    expect(server.callsTo('PUT', '/papers/5/sections').single.body, {
      'sections': [
        {'name': 'Section A', 'note': 'Objective', 'items': <Object>[]},
        {
          'name': 'Section B',
          'note': 'Short answers',
          'items': [
            {'type': 'nat', 'questionId': 11},
            {'type': 'mcq', 'questionId': 10},
          ],
        },
      ],
    });
    await cubit.close();
  });

  test('search opens the bank that holds the matches', () async {
    final (cubit, _) = await loaded();
    cubit.search('  LENS ');
    expect(cubit.state.query, 'lens');
    await until(() => cubit.state.selectedBankId == 2);
    expect(cubit.state.searchHits, {2: 1});
    expect(cubit.state.selectedBankId, 2);
    expect(cubit.state.visibleBanks.map((b) => b.id), [2]);
    await cubit.close();
  });

  test('a new bank goes on top and is chosen; a saved question lands in it and flashes', () async {
    final (cubit, _) = await loaded(
      extra: {
        'POST /banks': (c) => bankJson(3, (c.body as Map)['name'] as String, tags: ['light']),
      },
    );
    expect(await cubit.createBank(name: ' Refraction ', subject: 'Physics', grade: '10', tags: ['light']), isNull);
    expect(cubit.state.banks.first.name, 'Refraction');
    expect(cubit.state.selectedBankId, 3);
    expect(cubit.state.selectedQuestions, isEmpty);

    final made = QuestionSummary(
      type: QuestionType.msq,
      id: 30,
      bankId: 3,
      bankName: 'Refraction',
      text: 'Which bend light?',
      points: 2,
      difficulty: Difficulty.easy,
      updatedAt: DateTime.now(),
    );
    cubit.upsertQuestion(made, created: true);
    expect(cubit.state.selectedQuestions!.single.id, 30);
    expect(cubit.state.selectedBank!.typeMix.msq, 1);
    expect(cubit.state.fresh, contains(made.ref));
    expect(cubit.state.flash, contains(made.ref));
    await settle(undo * 2);
    expect(cubit.state.flash, isEmpty);
    await cubit.close();
  });

  test('opening a question with variables fetches its values', () async {
    final (cubit, _) = await loaded(
      extra: {
        'GET /nat/11': (_) => {
          'id': 11,
          'bankId': 1,
          'question': 'Find V across {R}',
          'points': 2,
          'answer': '6 V',
          'tolerance': 0,
          'variableConfig': {
            'R': {'description': 'resistance', 'type': 'number', 'defaultValue': '12 Ω', 'strategy': 'list', 'constraints': <String, dynamic>{}},
          },
          'updatedAt': ts,
        },
      },
    );
    cubit.toggleOpen(cubit.state.selectedQuestions!.firstWhere((q) => q.id == 11));
    expect(cubit.state.openRef, nat11);
    await until(() => cubit.state.details.containsKey(nat11));
    expect(variablesOf(cubit.state.details[nat11]!).single.value, '12 Ω');
    await cubit.close();
  });

  test('Convert to MCQ makes a four-choice MCQ in the bank, and Undo deletes it', () async {
    final ordering = QuestionSummary(
      type: QuestionType.ordering,
      id: 12,
      bankId: 1,
      bankName: "Ohm's law",
      text: 'Put the steps in order.',
      points: 3,
      difficulty: Difficulty.medium,
      items: const ['Connect', 'Close the key', 'Repeat', 'Plot'],
      updatedAt: DateTime(2026),
    );
    final (cubit, server) = await loaded(
      extra: {
        'POST /banks/1/mcq': (c) => {...(c.body as Map), 'id': 40, 'bankId': 1, 'createdAt': ts, 'updatedAt': ts},
        'DELETE /mcq/40': (_) => const Reply(204),
      },
    );
    final ref = await cubit.convertToMcq(ordering);
    expect(ref, const QuestionRef(type: QuestionType.mcq, questionId: 40));
    final body = server.callsTo('POST', '/banks/1/mcq').single.body as Map;
    expect(body['options'], hasLength(4));
    expect(body['points'], 3);
    final choices = orderingChoices(ordering.items)!;
    expect(body['answerIndex'], choices.answerIndex);
    expect((body['question'] as String).split('\n').first, 'Put the steps in order.');
    expect(cubit.state.selectedQuestions!.first.id, 40);
    expect(cubit.state.selectedBank!.typeMix.mcq, 2);

    await cubit.removeMade(ref!, 1);
    expect(cubit.state.selectedQuestions!.map((q) => q.id), isNot(contains(40)));
    expect(server.callsTo('DELETE', '/mcq/40'), hasLength(1));
    await cubit.close();
  });

  test('duplicating a group copies it with its parts in order', () async {
    final group = QuestionSummary(
      type: ItemType.group,
      id: 7,
      bankId: 1,
      bankName: "Ohm's law",
      text: '',
      title: 'Reading a circuit',
      stimulus: 'A 6 V battery and two resistors.',
      points: 3,
      difficulty: Difficulty.medium,
      children: [
        QuestionSummary.fromJson({...questionJson('nat', 31, 1, points: 2), 'groupId': 7, 'position': 2}),
        QuestionSummary.fromJson({...questionJson('mcq', 30, 1), 'groupId': 7, 'position': 1}),
      ],
      updatedAt: DateTime(2026),
    );
    var nextId = 50;
    final (cubit, server) = await loaded(
      extra: {
        'POST /banks/1/groups': (c) => {...(c.body as Map), 'id': 8, 'bankId': 1, 'children': <Object>[], 'createdAt': ts, 'updatedAt': ts},
        'GET /mcq/30': (_) => {
          'id': 30,
          'bankId': 1,
          'question': 'Same what?',
          'points': 1,
          'options': ['current', 'voltage'],
          'answerIndex': 0,
          'groupId': 7,
          'position': 1,
        },
        'GET /nat/31': (_) => {'id': 31, 'bankId': 1, 'question': 'Find V', 'points': 2, 'answer': '4 V', 'groupId': 7, 'position': 2},
        'POST /banks/1/mcq': (c) => {...(c.body as Map), 'id': nextId++, 'bankId': 1},
        'POST /banks/1/nat': (c) => {...(c.body as Map), 'id': nextId++, 'bankId': 1},
        'GET /groups/8': (_) => {
          'id': 8,
          'bankId': 1,
          'title': 'Reading a circuit',
          'stimulus': 'A 6 V battery and two resistors.',
          'points': 3,
          'children': [
            {...questionJson('mcq', 50, 1), 'groupId': 8, 'position': 1},
            {...questionJson('nat', 51, 1, points: 2), 'groupId': 8, 'position': 2},
          ],
          'updatedAt': ts,
        },
      },
    );
    expect(await cubit.duplicate(group), isTrue);
    expect((server.callsTo('POST', '/banks/1/mcq').single.body as Map)['groupId'], 8);
    expect((server.callsTo('POST', '/banks/1/nat').single.body as Map)['groupId'], 8);
    final order = server.calls.where((c) => c.method == 'POST').map((c) => c.path).toList();
    expect(order, ['/banks/1/groups', '/banks/1/mcq', '/banks/1/nat']);
    final made = cubit.state.selectedQuestions!.first;
    expect(made.isGroup, isTrue);
    expect(made.children.map((c) => c.id), [50, 51]);
    expect(cubit.state.selectedBank!.typeMix.group, 1);
    await cubit.close();
  });
}
