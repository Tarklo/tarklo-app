import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/banks/state/bank_logic.dart';
import 'package:tarklo/features/banks/state/editor_kind.dart';
import 'package:tarklo/features/banks/state/question_inputs.dart';
import 'package:tarklo/features/banks/widgets/editor/draft_match.dart';

QuestionSummary s(ItemType type, {Preset preset = Preset.none, List<String> items = const []}) =>
    QuestionSummary(type: type, id: 1, bankId: 1, bankName: 'B', text: 'Q', points: 3, difficulty: Difficulty.medium, preset: preset, items: items, updatedAt: DateTime(2026));

void main() {
  group('orderingChoices', () {
    const items = ['Evaporation', 'Condensation', 'Precipitation', 'Collection'];

    test('is deterministic and has four distinct sequences, one of them right', () {
      final a = orderingChoices(items)!;
      final b = orderingChoices([...items])!;
      expect(a.options, b.options);
      expect(a.answerIndex, b.answerIndex);
      expect(a.options.toSet(), hasLength(4));
      // The right option, read back through the printed letters, is the correct order.
      final letters = a.answer.split('–');
      expect([for (final l in letters) a.labelled[l.codeUnitAt(0) - 65]], items);
      // Every option uses every letter once.
      for (final o in a.options) {
        expect((o.split('–')..sort()).join(), 'ABCD');
      }
    });

    test('the right sequence is not simply A–B–C–D', () {
      expect(orderingChoices(items)!.answer, isNot('A–B–C–D'));
      expect(orderingChoices(const ['x', 'y', 'z'])!.answer, isNot('A–B–C'));
    });

    test('three items still give four choices; two do not', () {
      expect(orderingChoices(const ['a', 'b', 'c'])!.options.toSet(), hasLength(4));
      expect(orderingChoices(const ['a', 'b']), isNull);
    });

    test('orderingToMcq lists the items under their letters', () {
      final input = orderingToMcq(s(QuestionType.ordering, items: items))!;
      final lines = input.question!.split('\n');
      expect(lines.first, 'Q');
      expect(lines.skip(1), hasLength(4));
      expect(lines[1], startsWith('A. '));
      expect(input.options, hasLength(4));
      expect(input.points, 3);
    });
  });

  test('EditorKind.of opens presets in their own form', () {
    expect(EditorKind.of(s(QuestionType.mcq, preset: Preset.trueFalse)), EditorKind.trueFalse);
    expect(EditorKind.of(s(QuestionType.mcq, preset: Preset.assertionReason)), EditorKind.assertionReason);
    expect(EditorKind.of(s(QuestionType.subjective, preset: Preset.essay)), EditorKind.essay);
    expect(EditorKind.of(s(QuestionType.match)), EditorKind.match);
    expect(EditorKind.of(s(ItemType.group)), EditorKind.group);
  });

  test('assertion and reason text splits back into its statements', () {
    final text = assertionReasonText(' Copper is used for wiring. ', 'It has low resistivity.');
    expect(text, 'Assertion (A): Copper is used for wiring.\nReason (R): It has low resistivity.');
    final back = splitAssertionReason(text);
    expect(back.assertion, 'Copper is used for wiring.');
    expect(back.reason, 'It has low resistivity.');
  });

  test('summaryOf reads every new type into a list row', () {
    final fb = summaryOf(
      FillBlankQuestion.fromJson({
        'id': 3,
        'bankId': 2,
        'question': 'Unit of current is the {{1}}.',
        'points': 2,
        'blanks': [
          {
            'id': 1,
            'kind': 'text',
            'accepted': ['ampere', 'A'],
          },
        ],
        'working': {'policy': 'required', 'methodMarks': 1},
      }),
      bankName: 'Ohm',
    );
    expect(fb.type, QuestionType.fillBlank);
    expect(fb.blanks.single.accepted, ['ampere', 'A']);
    expect(workingLabel(fb.working), 'Working required · 1 mark');

    final m = summaryOf(
      MatchQuestion.fromJson({
        'id': 4,
        'bankId': 2,
        'question': 'Match',
        'left': ['Current', 'Power'],
        'right': ['watt', 'ampere'],
        'pairs': [
          [0, 1],
          [1, 0],
        ],
        'matchMode': 'one_to_one',
        'scoring': 'per_pair',
      }),
      bankName: 'Ohm',
    );
    expect(matchKey(m.left, m.pairs), 'A–ii  B–i');
    expect(m.scoring, Scoring.perPair);
  });

  test('copyInput keeps variables and sets the group', () {
    final q = NatQuestion.fromJson({
      'id': 9,
      'bankId': 1,
      'question': 'Find V across {R}',
      'points': 2,
      'answer': '6 V',
      'groupId': 4,
      'position': 2,
      'variableConfig': {
        'R': {'defaultValue': 12},
      },
    });
    final top = copyInput(q).toJson();
    expect(top.containsKey('groupId'), isFalse);
    expect(top.containsKey('position'), isFalse);
    expect(top['variableConfig'], isNotEmpty);
    expect(copyInput(q, groupId: 8).toJson()['groupId'], 8);
    expect(variablesOf(q).single.value, '12');
  });

  group('MatchKey', () {
    test('one to one: a tick clears the rest of its row and column', () {
      final k = MatchKey(pairs: [const MatchPair(0, 0)]);
      k.toggle(0, 1);
      expect(k.pairs, [const MatchPair(0, 1)]);
      k.toggle(1, 1);
      expect(k.pairs, [const MatchPair(1, 1)]);
      k.toggle(1, 1);
      expect(k.pairs, isEmpty);
    });

    test('matrix match keeps several per row; going back to one to one keeps the first', () {
      final k = MatchKey(mode: MatchMode.manyToMany);
      k
        ..toggle(0, 0)
        ..toggle(0, 2)
        ..toggle(1, 0);
      expect(k.pairs, hasLength(3));
      k.setMode(MatchMode.oneToOne);
      expect(k.pairs, [const MatchPair(0, 0)]);
    });

    test('removing a row drops its pairs and shifts later ones', () {
      final k = MatchKey(mode: MatchMode.manyToMany, pairs: const [MatchPair(0, 2), MatchPair(1, 0), MatchPair(2, 1)]);
      k.removeRow(left: true, index: 1);
      expect(k.sorted, [const MatchPair(0, 2), const MatchPair(1, 1)]);
      k.removeRow(left: false, index: 0);
      expect(k.sorted, [const MatchPair(0, 1), const MatchPair(1, 0)]);
    });
  });

  test('blankNumbers and blank segments', () {
    expect(blankNumbers('a {{2}} b {{1}} c {{2}}'), [2, 1]);
    final segs = questionSegments('The {{1}} unit', blanks: true);
    expect(segs.map((x) => x.kind), [SegmentKind.plain, SegmentKind.blank, SegmentKind.plain]);
  });
}
