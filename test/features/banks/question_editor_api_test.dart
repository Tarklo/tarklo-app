import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/banks/data/question_editor_api.dart';

import 'fake_server.dart';

void main() {
  test('creates an MCQ in the bank with its options and answer', () async {
    final server = FakeServer({
      'POST /banks/7/mcq': (c) => {...(c.body as Map), 'id': 41, 'bankId': 7, 'variableConfig': <String, dynamic>{}, 'updatedAt': ts},
    });
    final api = QuestionEditorApi(dio: server.dio());
    final saved = await api.createQuestion(
      7,
      const QuestionDraft(type: QuestionType.mcq, text: ' Unit of resistance? ', points: 1, difficulty: Difficulty.easy, options: ['ohm', 'volt'], answerIndex: 0, tags: ['units']),
    );
    final body = server.calls.single.body as Map;
    expect(body, {
      'question': 'Unit of resistance?',
      'points': 1,
      'difficulty': 'easy',
      'tags': ['units'],
      'options': ['ohm', 'volt'],
      'answerIndex': 0,
    });
    expect(saved.id, 41);
    final summary = saved.toSummary(bankName: 'Ohm');
    expect(summary.ref, const QuestionRef(type: QuestionType.mcq, questionId: 41));
    expect(summary.options, ['ohm', 'volt']);
    expect(summary.answerIndex, 0);
  });

  test('reads a written question with its marking points and keeps variables on update', () async {
    final stored = {
      'id': 5,
      'bankId': 2,
      'question': 'Why tungsten? {R}',
      'variableConfig': {
        'R': {'description': 'resistance', 'type': 'number', 'defaultValue': 12.0, 'strategy': 'range', 'constraints': <String, dynamic>{}},
      },
      'points': 3,
      'idealAnswer': 'High melting point and resistivity',
      'gradingCriteria': {
        'keywords': ['melting'],
        'rubric_items': [
          {'description': 'High melting point', 'points': 2},
          {'description': 'High resistivity', 'points': 1},
        ],
        'min_word_count': 20,
      },
      'difficulty': 'Medium ',
      'tags': ['bulbs'],
      'isActive': true,
      'createdAt': ts,
      'updatedAt': ts,
    };
    final server = FakeServer({
      'GET /subjective/5': (_) => stored,
      'PUT /subjective/5': (c) => {...stored, ...(c.body as Map)},
    });
    final api = QuestionEditorApi(dio: server.dio());
    final d = await api.getQuestion(const QuestionRef(type: QuestionType.subjective, questionId: 5));
    expect(d.difficulty, Difficulty.medium);
    expect(d.markingPoints.map((p) => p.points), [2, 1]);
    expect(d.variables.single.value, '12');
    expect(d.variables.single.description, 'resistance');

    await api.updateQuestion(d.copyWith(points: 4, markingPoints: [const MarkingPoint(description: 'High melting point', points: 4)]));
    final body = server.callsTo('PUT', '/subjective/5').single.body as Map;
    expect(body.containsKey('variableConfig'), isFalse);
    expect(body['gradingCriteria'], {
      'keywords': ['melting'],
      'rubric_items': [
        {'description': 'High melting point', 'points': 4},
      ],
      'min_word_count': 20,
    });
  });

  test('numerical answers send the tolerance; delete hits the type path', () async {
    final server = FakeServer({
      'POST /banks/3/nat': (c) => {...(c.body as Map), 'id': 9, 'bankId': 3, 'updatedAt': ts},
      'DELETE /nat/9': (_) => const Reply(204),
    });
    final api = QuestionEditorApi(dio: server.dio());
    final saved = await api.createQuestion(3, const QuestionDraft(type: QuestionType.nat, text: 'Find V', points: 2, answer: '6 V', tolerance: .5));
    expect((server.calls.first.body as Map)['tolerance'], .5);
    expect(saved.toSummary(bankName: 'x').answer, '6 V');
    await api.deleteQuestion(saved.ref!);
    expect(server.callsTo('DELETE', '/nat/9'), hasLength(1));
  });

  test('a refused save becomes an ApiException with the server message', () async {
    final server = FakeServer({
      'POST /banks/3/msq': (_) => const Reply(400, {'error': 'answerIndices must not be empty'}),
    });
    final api = QuestionEditorApi(dio: server.dio());
    await expectLater(
      api.createQuestion(3, const QuestionDraft(type: QuestionType.msq, text: 'x', options: ['a', 'b'])),
      throwsA(isA<ApiException>().having((e) => e.message, 'message', 'answerIndices must not be empty')),
    );
  });
}
