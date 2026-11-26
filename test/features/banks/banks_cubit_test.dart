import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/banks/data/question_editor_api.dart';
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
    editorApi: QuestionEditorApi(dio: dio),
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
    final cubit = BanksCubit(
      api: TarkloApi(dio: server.dio()),
      editorApi: QuestionEditorApi(dio: server.dio()),
    );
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
    expect(cubit.state.details[nat11]!.variables.single.value, '12 Ω');
    await cubit.close();
  });
}
