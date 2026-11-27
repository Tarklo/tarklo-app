import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/papers/pdf/paper_pdf.dart';
import 'package:tarklo/features/papers/state/paper_logic.dart';
import 'package:tarklo/features/papers/state/print_logic.dart';

import 'fakes.dart';

QuestionSummary q(Map<String, Object?> json) => QuestionSummary.fromJson(json);

void main() {
  test('letters and numerals', () {
    expect([for (var i = 0; i < 5; i++) roman(i)], ['i', 'ii', 'iii', 'iv', 'v']);
    expect(roman(8), 'ix');
    expect(upperLetter(2), 'C');
    expect(partLetter(1), 'b');
  });

  test('fill in the blanks prints gaps, and the key puts the answers in place', () {
    final f = q(fillBlankJson(1));
    expect(gappedText(f.text), 'The SI unit of current is the (1) ________, and resistance is measured in (2) ________.');
    expect(filledText(f), 'The SI unit of current is the ampere, and resistance is measured in ohm / ohms.');
    expect(answerText(f, setB: false), '(1) ampere · (2) ohm / ohms');
    expect([for (final p in blankPieces(f.text)) p.blank], [null, 1, null, 2, null]);
    expect(listText(f), 'The SI unit of current is the ____, and resistance is measured in ____.');
  });

  test('a number blank shows its tolerance', () {
    final f = q({
      ...fillBlankJson(2),
      'text': 'R = {{1}} Ω',
      'blanks': [
        {
          'id': 1,
          'kind': 'number',
          'accepted': ['4'],
          'tolerance': 0.1,
        },
      ],
    });
    expect(blankAnswer(f, 1), '4 (±0.1)');
    expect(blankAnswer(f, 3), '–');
  });

  test('match prints List I / List II rows and a key like "A–iii, B–iv, C–i"', () {
    final m = q(matchJson(1));
    final rows = matchRows(m);
    expect(rows.length, 4);
    expect(rows.first, (left: 'A. Current', right: 'i. watt'));
    expect(rows.last, (left: '', right: 'iv. volt'));
    expect(answerText(m, setB: true), 'A–iii, B–iv, C–i');
    expect(isMatrix(m), isFalse);
  });

  test('a matrix match lists every match of each row', () {
    final m = q(matchJson(2, matrix: true));
    expect(isMatrix(m), isTrue);
    expect(matchKey(m), 'A–iii; B–ii, iv; C–i');
  });

  test('ordering prints the items shuffled the same way every time, and the key gives the sequence', () {
    final o = q(orderingJson(7));
    final order = printedOrder(o);
    expect(order, printedOrder(q(orderingJson(7))));
    expect([...order]..sort(), [0, 1, 2, 3]);
    expect(order, isNot([0, 1, 2, 3]), reason: 'never printed already in order');
    final printed = printedItems(o);
    final key = orderingKey(o).split(', ');
    // Reading the printed items in the key's order gives the correct order back.
    final byLetter = {for (final line in printed) line.substring(0, 1): line.substring(3)};
    expect([for (final k in key) byLetter[k]], o.items);
    // Two items are never left in order either.
    final two = q({
      ...orderingJson(3),
      'items': ['first', 'second'],
    });
    expect(printedOrder(two), [1, 0]);
  });

  test('groups: one item whose parts count for marks, the split and the question count', () {
    final g = q(groupJson(5));
    expect(g.isGroup, isTrue);
    expect(listText(g), 'Series circuit');
    expect(partsLabel(g), '3 parts');
    final parts = answerableParts(g).toList();
    expect([for (final p in parts) p.difficulty], [Difficulty.medium, Difficulty.medium, Difficulty.hard]);
    final split = splitOf([g, question(1)]);
    expect((split.easy, split.medium, split.hard), (1, 3, 3));
    expect(answerText(g, setB: false), '(a) (a) current; (b) 4 V; (c) It falls to 0.6 A');
    expect(asksForWorking(g.children[1]), isTrue);
    expect(asksForWorking(g.children[0]), isFalse);
  });

  test('a question may not be on a paper alone and inside its group', () {
    final d = PaperDetail.fromJson(detailJson(1));
    final g = q(groupJson(5));
    final part = g.children[1];
    final withPart = appendItems(d.sections, 1, [part])!.sections;
    final r = appendItems(withPart, 2, [g])!;
    expect(r.added, isEmpty, reason: 'its part is already on the paper');
    final r2 = appendItems(d.sections, 2, [g, part])!;
    expect([for (final x in r2.added) x.ref.toString()], ['group:5']);
    final paper = withSections(d, r2.sections);
    expect(usedRefs(paper), containsAll([g.ref, part.ref]));
    expect(paper.questionCount, 3);
    expect(paper.totalMarks, 6);
    expect(insertItem(r2.sections, 0, 0, part), isNull);
  });

  test('the PDF builds with every type, groups and working boxes, with and without the key', () async {
    final d = withSections(PaperDetail.fromJson(detailJson(1)), [
      for (final (i, s) in PaperDetail.fromJson(detailJson(1)).sections.indexed)
        s.copyWith(
          items: [
            if (i == 0) ...[question(1), q(fillBlankJson(2, working: 'optional'))],
            if (i == 1) ...[q(matchJson(3)), q(matchJson(4, matrix: true)), q(orderingJson(5))],
            if (i == 2) ...[question(6, type: 'subjective'), q(groupJson(7))],
          ],
        ),
    ]).copyWith(hasSetB: true);
    for (final key in [true, false]) {
      final bytes = await buildPaperPdf(d, answerKey: key, setB: key);
      expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
    }
  });
}
