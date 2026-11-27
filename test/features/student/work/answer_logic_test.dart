import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/work/answers/answer_logic.dart';
import 'package:tarklo/features/student/work/state/work_items.dart';

import 'fake_work_server.dart';

void main() {
  final qs = {for (final j in questions()) j['id'] as int: StudentQuestion.fromJson(j)};

  group('isAnswered', () {
    test('every type', () {
      expect(isAnswered(qs[101]!, null), isFalse);
      expect(isAnswered(qs[101]!, {'choice': 1}), isTrue);
      expect(
        isAnswered(qs[102]!, {
          'blanks': {'1': 'ammeter', '2': ' '},
        }),
        isFalse,
      );
      expect(
        isAnswered(qs[102]!, {
          'blanks': {'1': 'ammeter', '2': 'series'},
        }),
        isTrue,
      );
      expect(isAnswered(qs[103]!, {'value': '  '}), isFalse);
      expect(isAnswered(qs[103]!, {'value': '24 Ω'}), isTrue);
      expect(
        isAnswered(qs[104]!, {
          'pairs': [
            [0, 0],
          ],
        }),
        isFalse,
      );
      expect(
        isAnswered(qs[104]!, {
          'pairs': [
            [0, 0],
            [1, 1],
          ],
        }),
        isTrue,
      );
      expect(isAnswered(qs[106]!, {'text': '  '}), isFalse);
      expect(
        isAnswered(qs[107]!, {
          'order': [0, 1, 2],
        }),
        isTrue,
      );
      expect(
        isAnswered(qs[107]!, {
          'attachments': [3],
        }),
        isFalse,
        reason: 'a photo alone is not an answer',
      );
    });
  });

  test('numerical values keep the unit after the number', () {
    expect(splitNumeric('24 Ω'), ('24', 'Ω'));
    expect(splitNumeric('-0.5A'), ('-0.5', 'A'));
    expect(splitNumeric('1,200 m'), ('1,200', 'm'));
    expect(splitNumeric('about six'), ('about six', ''));
    expect(joinNumeric('24', 'Ω'), '24 Ω');
    expect(joinNumeric('24', ''), '24');
    expect(joinNumeric(' ', 'Ω'), '');
  });

  test('units written in the question come first', () {
    final units = unitsFor('A 12 V battery drives 0.5 A through 6 Ω.');
    expect(units.take(3), containsAll(['V', 'A', 'Ω']));
    expect(units.length, 10);
    expect(unitsFor('', current: 'furlong').last, 'furlong');
  });

  test('blanks split the text', () {
    final pieces = blankPieces('Current is measured with an {{1}} in {{ 2 }}.');
    expect(pieces.where((p) => p.isBlank).map((p) => p.blankId), [1, 2]);
    expect(pieces.first.text, 'Current is measured with an ');
    expect(plainQuestionText('a {{1}} b'), 'a ____ b');
  });

  test('ordering and matching', () {
    expect(initialOrder(qs[107]!, null), [2, 0, 1]);
    expect(moveItem([2, 0, 1], 0, 1), [0, 2, 1]);
    expect(moveItem([2, 0, 1], 0, -1), [2, 0, 1]);
    expect(pickMatch(const [MatchPair(0, 1)], 0, 0, many: false), const [MatchPair(0, 0)]);
    expect(pickMatch(const [MatchPair(0, 1)], 0, 0, many: true), const [MatchPair(0, 1), MatchPair(0, 0)]);
    expect(pickMatch(const [MatchPair(0, 1)], 0, 1, many: true), isEmpty);
    expect(rightLabel(qs[104]!, 0), 'ii', reason: 'ampere is shown second');
  });

  test('labels', () {
    expect([for (var i = 0; i < 5; i++) roman(i)], ['i', 'ii', 'iii', 'iv', 'v']);
    expect(optionLetter(2), 'c');
    expect(wordCountLabel(120, const WordRange(min: 150, max: 200)), '120 words · aim for 150–200');
    expect(wordCountLabel(1, null), '1 word');
    expect(answerSummary(qs[101]!, {'choice': 1}), 'b. ohm');
  });

  group('steps', () {
    final items = buildItems(qs.values.toList());

    test('a group shares one step', () {
      expect(items.length, 6);
      expect(items[4].parts.map((q) => q.id), [105, 106]);
      expect(items[4].isGroup, isTrue);
      expect(items[4].points, 3);
      expect(items[5].number, 6);
    });

    test('the URL step', () {
      expect(parseStep('q3', items, const {}), const QuestionStep(2));
      expect(parseStep('review', items, const {}), const ReviewStep());
      expect(parseStep('done', items, const {}), const DoneStep());
      expect(parseStep('q99', items, const {}), const QuestionStep(0));
      expect(
        parseStep(null, items, const {
          101: {'choice': 1},
        }),
        const QuestionStep(1),
        reason: 'opens the first unanswered question',
      );
      expect(stepParam(const QuestionStep(4)), 'q5');
    });
  });
}
