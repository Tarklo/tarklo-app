import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/banks/state/bank_logic.dart';

QuestionSummary q(QuestionType type, int id, {String text = 'Q', int points = 1, Difficulty difficulty = Difficulty.medium, List<String> options = const [], DateTime? at}) =>
    QuestionSummary(type: type, id: id, bankId: 1, bankName: 'B', text: text, points: points, difficulty: difficulty, options: options, updatedAt: at ?? DateTime(2026, 11, id));

void main() {
  group('questionSegments', () {
    test('plain text with no variables stays one run', () {
      expect(questionSegments('Find {R} here'), [const TextSegment('Find {R} here', SegmentKind.plain)]);
    });

    test('reads {R} and {{I}} as variables and shows known values', () {
      final s = questionSegments('A wire of {R} carries {{I}}.', hasVariables: true, values: {'R': '12 Ω', 'I': '0.5 A'});
      expect(s, [
        const TextSegment('A wire of ', SegmentKind.plain),
        const TextSegment('12 Ω', SegmentKind.variable, variable: 'R'),
        const TextSegment(' carries ', SegmentKind.plain),
        const TextSegment('0.5 A', SegmentKind.variable, variable: 'I'),
        const TextSegment('.', SegmentKind.plain),
      ]);
    });

    test('with values given, braces that are not variables stay text', () {
      final s = questionSegments('Set {x} and {R}', hasVariables: true, values: {'R': '2'});
      expect(s.where((x) => x.kind == SegmentKind.variable).single.variable, 'R');
      expect(s.first.text, 'Set {x} and ');
    });

    test('before values load a variable shows its name', () {
      final s = questionSegments('{u} from a lens', hasVariables: true);
      expect(s.first, const TextSegment('u', SegmentKind.variable, variable: 'u'));
    });

    test('highlights every case-insensitive hit of the query', () {
      final s = questionSegments('Ohm and OHM', query: 'ohm');
      expect(s, [const TextSegment('Ohm', SegmentKind.match), const TextSegment(' and ', SegmentKind.plain), const TextSegment('OHM', SegmentKind.match)]);
    });
  });

  group('visibleQuestions', () {
    final list = [
      q(QuestionType.nat, 1, points: 3, difficulty: Difficulty.easy),
      q(QuestionType.mcq, 2, points: 1, difficulty: Difficulty.hard, options: ['ammeter', 'voltmeter']),
      q(QuestionType.subjective, 3, points: 5, difficulty: Difficulty.medium, text: 'State Ohm law'),
    ];

    test('newest first by default', () {
      expect(visibleQuestions(list).map((x) => x.id), [3, 2, 1]);
    });

    test('hardest, most marks and by type', () {
      expect(visibleQuestions(list, sort: BankSort.hardest).map((x) => x.id), [2, 3, 1]);
      expect(visibleQuestions(list, sort: BankSort.mostMarks).map((x) => x.id), [3, 1, 2]);
      expect(visibleQuestions(list, sort: BankSort.byType).map((x) => x.type), [QuestionType.mcq, QuestionType.nat, QuestionType.subjective]);
    });

    test('filters by type and by query in text or options', () {
      expect(visibleQuestions(list, type: QuestionType.nat).map((x) => x.id), [1]);
      expect(visibleQuestions(list, query: 'voltmeter').map((x) => x.id), [2]);
      expect(visibleQuestions(list, query: 'ohm').map((x) => x.id), [3]);
    });
  });

  group('bank counts', () {
    final bank = Bank(id: 1, name: 'Ohm', createdAt: DateTime(2026), updatedAt: DateTime(2026), questionCount: 2, typeMix: const TypeMix(mcq: 1, nat: 1), totalPoints: 4);

    test('recountBank takes the counts from the list', () {
      final r = recountBank(bank, [q(QuestionType.msq, 1, points: 2), q(QuestionType.msq, 2, points: 3)]);
      expect(r.questionCount, 2);
      expect(r.typeMix.msq, 2);
      expect(r.typeMix.mcq, 0);
      expect(r.totalPoints, 5);
    });

    test('adjustBank adds and removes without going below zero', () {
      final r = adjustBank(bank, added: [q(QuestionType.subjective, 9, points: 5)], removed: [q(QuestionType.mcq, 1, points: 1), q(QuestionType.mcq, 2, points: 1)]);
      expect(r.questionCount, 1);
      expect(r.typeMix.mcq, 0);
      expect(r.typeMix.subjective, 1);
      expect(r.totalPoints, 7);
    });
  });

  test('bankTopic reads a bare number as a class', () {
    Bank b(String subject, String grade) => Bank(id: 1, name: 'x', subject: subject, grade: grade, createdAt: DateTime(2026), updatedAt: DateTime(2026));
    expect(bankTopic(b('Physics', '10')), 'Physics · Class 10');
    expect(bankTopic(b('Physics', 'Grade 9')), 'Physics · Grade 9');
    expect(bankTopic(b('', '')), '');
  });

  test('marksPerQuestion', () {
    expect(marksPerQuestion(9, 5), '1.8');
    expect(marksPerQuestion(6, 3), '2');
    expect(marksPerQuestion(0, 0), '0');
  });

  test('groups count in the mix and match on their parts', () {
    final group = QuestionSummary(
      type: ItemType.group,
      id: 5,
      bankId: 1,
      bankName: 'B',
      text: '',
      title: 'Reading a circuit',
      stimulus: 'A battery and two resistors',
      points: 3,
      difficulty: Difficulty.medium,
      children: [q(QuestionType.nat, 6, text: 'Find the ammeter reading')],
      updatedAt: DateTime(2026, 11, 30),
    );
    final list = [group, q(QuestionType.fillBlank, 7), q(QuestionType.mcq, 8)];
    final mix = typeMixOf(list);
    expect(mix.group, 1);
    expect(mix.fillBlank, 1);
    expect(mix.nat, 0);
    expect(visibleQuestions(list, query: 'ammeter').single.id, 5);
    expect(visibleQuestions(list, query: 'battery').single.id, 5);
    expect(visibleQuestions(list, type: ItemType.group).single.id, 5);
    expect(visibleQuestions(list, sort: BankSort.byType).map((x) => x.id), [8, 7, 5]);
    expect(
      adjustBank(
        Bank(id: 1, name: 'x', createdAt: DateTime(2026), updatedAt: DateTime(2026)),
        added: [group],
      ).typeMix.group,
      1,
    );
  });
}
