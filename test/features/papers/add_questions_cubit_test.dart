import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/papers/state/add_questions_cubit.dart';
import 'package:tarklo/features/papers/state/papers_state.dart' show LoadStatus;

import 'fakes.dart';

void main() {
  late FakeServer server;

  setUp(() {
    server = FakeServer()
      ..on(
        'GET /banks',
        (_) => [
          {'id': 1, 'name': "Ohm's law", 'createdAt': '2026-11-01T00:00:00Z', 'updatedAt': '2026-11-01T00:00:00Z'},
          {'id': 2, 'name': 'Refraction', 'createdAt': '2026-11-01T00:00:00Z', 'updatedAt': '2026-11-01T00:00:00Z'},
        ],
      )
      ..on(
        'GET /questions',
        (_) => [
          questionJson(1, text: 'Ammeter in series'),
          questionJson(2, type: 'nat', difficulty: 'medium', text: 'Find the current'),
          {...questionJson(3, type: 'subjective', difficulty: 'hard', text: 'Explain refraction'), 'bankId': 2},
        ],
      )
      ..on(
        'GET /assignments/past',
        (_) => [
          {
            'id': 10,
            'title': "Ohm's law quiz",
            'classId': 3,
            'className': '10 B',
            'dueAt': '2026-11-18T10:00:00Z',
            'studentCount': 30,
            'questions': [
              {
                'questionId': 100,
                'type': 'mcq',
                'sourceQuestionId': 1,
                'bankId': 1,
                'text': 'Ammeter in series 1',
                'points': 1,
                'difficulty': 'easy',
                'answered': 28,
                'correctRate': 86.0,
              },
              {
                'questionId': 101,
                'type': 'nat',
                'sourceQuestionId': 99,
                'bankId': 1,
                'text': 'Deleted one',
                'points': 2,
                'difficulty': 'hard',
                'answered': 28,
                'correctRate': null,
              },
            ],
          },
        ],
      );
  });

  test('filters by bank, type, difficulty and search', () async {
    final c = AddQuestionsCubit(api: fakeApi(server));
    await c.load();
    expect(c.state.status, LoadStatus.loaded);
    expect(filterBankQuestions(c.state).length, 3);
    c.setBank(2);
    expect(filterBankQuestions(c.state).single.id, 3);
    c
      ..setBank(null)
      ..setType(QuestionType.nat);
    expect(filterBankQuestions(c.state).single.id, 2);
    c
      ..setType(null)
      ..setDifficulty(Difficulty.easy);
    expect(filterBankQuestions(c.state).single.id, 1);
    c
      ..setDifficulty(null)
      ..setQuery('CURRENT');
    expect(filterBankQuestions(c.state).single.id, 2);
  });

  test('picks keep their order and total their marks', () async {
    final c = AddQuestionsCubit(api: fakeApi(server));
    await c.load();
    final qs = filterBankQuestions(c.state);
    c
      ..toggle(qs[2])
      ..toggle(qs[0])
      ..toggle(qs[1])
      ..toggle(qs[0]);
    expect([for (final q in c.state.picked.values) q.id], [3, 2]);
    expect(c.state.pickedMarks, 2);
  });

  test('past assignments load on first open and map to bank questions', () async {
    final c = AddQuestionsCubit(api: fakeApi(server));
    await c.load();
    expect(server.sent('GET /assignments/past'), isEmpty);
    c.setSource(AddSource.past);
    await pumpEventQueue();
    expect(c.state.pastStatus, LoadStatus.loaded);
    final groups = filterPast(c.state);
    expect(groups.single.questions.length, 2);
    expect(c.source(groups.single.questions[0])!.id, 1);
    expect(c.source(groups.single.questions[1]), isNull, reason: 'its source question was deleted');
    c.setQuery('nothing like this');
    expect(filterPast(c.state), isEmpty);
  });

  test('a failed load says what to do next', () async {
    server.on('GET /banks', (_) => const FakeError(0));
    final c = AddQuestionsCubit(api: fakeApi(server));
    await c.load();
    expect(c.state.status, LoadStatus.error);
    expect(c.state.error, contains('Check your connection'));
  });

  test('groups: a type chip of their own, found by their stimulus, and their parts reachable from past assignments', () async {
    server
      ..on('GET /questions', (_) => [questionJson(1, text: 'Ammeter in series'), fillBlankJson(4), groupJson(5)])
      ..on(
        'GET /assignments/past',
        (_) => [
          {
            'id': 11,
            'title': 'Circuits',
            'classId': 3,
            'className': '10 B',
            'questions': [
              {'questionId': 200, 'type': 'nat', 'sourceQuestionId': 52, 'bankId': 1, 'text': 'Find the potential difference', 'points': 2, 'answered': 3, 'correctRate': 50.0},
            ],
          },
        ],
      );
    final c = AddQuestionsCubit(api: fakeApi(server));
    await c.load();
    c.setType(ItemType.group);
    expect(filterBankQuestions(c.state).single.id, 5);
    c.setType(QuestionType.fillBlank);
    expect(filterBankQuestions(c.state).single.id, 4);
    c
      ..setType(null)
      ..setQuery('battery');
    expect(filterBankQuestions(c.state).single.id, 5, reason: 'the stimulus is searched');
    c
      ..setQuery('')
      ..setSource(AddSource.past);
    await pumpEventQueue();
    final past = filterPast(c.state).single.questions.single;
    expect(c.source(past)?.text, 'Find the potential difference across the 4 Ω resistor.');
  });
}
