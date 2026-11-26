import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/papers/pdf/paper_pdf.dart';
import 'package:tarklo/features/papers/state/paper_logic.dart';

import 'fakes.dart';

void main() {
  PaperDetail paper({List<List<QuestionSummary>>? secs, String status = 'ready'}) {
    final d = PaperDetail.fromJson(detailJson(1, status: status));
    if (secs == null) return d;
    return withSections(d, [for (var i = 0; i < 3; i++) d.sections[i].copyWith(items: secs[i])]).copyWith(status: PaperStatus.values.byName(status));
  }

  test('durations read like the wireframe', () {
    expect(durationLabel(45), '45 min');
    expect(durationLabel(60), '1 h');
    expect(durationLabel(90), '1 h 30 min');
    expect(durationLabel(180), '3 h');
  });

  test('withSections recomputes totals, the split and the time, and moves a ready paper to draft', () {
    final d = paper(status: 'ready');
    final next = withSections(d, [
      d.sections[0].copyWith(
        items: [
          question(1, points: 2, difficulty: 'easy'),
          question(2, points: 3, difficulty: 'hard'),
        ],
      ),
      d.sections[1].copyWith(
        items: [question(3, type: 'nat', points: 5, difficulty: 'medium')],
      ),
      d.sections[2],
    ]);
    expect(next.totalMarks, 10);
    expect(next.questionCount, 3);
    expect(next.sections[0].marks, 5);
    expect(next.sections[1].marks, 5);
    expect((next.difficulty.easy, next.difficulty.medium, next.difficulty.hard), (2, 5, 3));
    expect(next.estimatedMinutes, 22);
    expect(next.status, PaperStatus.draft);
  });

  test('move is disabled at the ends', () {
    final d = paper(
      secs: [
        [question(1), question(2), question(3)],
        [],
        [],
      ],
    );
    expect(moveItem(d.sections, 0, 0, -1), isNull);
    expect(moveItem(d.sections, 0, 2, 1), isNull);
    final moved = moveItem(d.sections, 0, 2, -1)!;
    expect([for (final q in moved[0].items) q.id], [1, 3, 2]);
  });

  test('remove then insert puts the question back where it was', () {
    final d = paper(
      secs: [
        [question(1), question(2), question(3)],
        [],
        [],
      ],
    );
    final removed = removeItem(d.sections, 0, 1)!;
    expect([for (final q in removed[0].items) q.id], [1, 3]);
    final back = insertItem(removed, 0, 1, question(2))!;
    expect([for (final q in back[0].items) q.id], [1, 2, 3]);
    expect(insertItem(back, 0, 1, question(2)), isNull, reason: 'a question appears once per paper');
  });

  test('append skips questions already anywhere in the paper', () {
    final d = paper(
      secs: [
        [question(1)],
        [question(5, type: 'nat')],
        [],
      ],
    );
    final r = appendItems(d.sections, 2, [question(5, type: 'nat'), question(6, type: 'subjective'), question(1), question(5)])!;
    expect([for (final q in r.added) q.ref.toString()], ['subjective:6', 'mcq:5']);
    expect(r.sections[2].items.length, 2);
  });

  test('the meter says whether marks add up, and the bar fits an over-full paper', () {
    expect(marksFit(40, 40).fit, MarksFit.adds);
    expect(marksFit(34, 40), (fit: MarksFit.under, delta: 6));
    expect(marksFit(43, 40), (fit: MarksFit.over, delta: 3));
    final (e, m, h) = splitFractions(const DifficultySplit(easy: 10, medium: 20, hard: 20), 50, 40);
    expect(e, closeTo(.2, 1e-9));
    expect(m, closeTo(.4, 1e-9));
    expect(h, closeTo(.4, 1e-9));
    expect(splitFractions(const DifficultySplit(), 0, 0), (0.0, 0.0, 0.0));
  });

  test('Set B rotates every option list by one and the answer key follows', () {
    final mcq = QuestionSummary.fromJson(questionJson(1, options: ['Voltmeter', 'Ammeter', 'Galvanometer', 'Rheostat'], answerIndex: 1));
    final a = printedOptions(mcq, setB: false);
    expect(a.options.first, 'Voltmeter');
    expect(a.answerIndex, 1);
    final b = printedOptions(mcq, setB: true);
    expect(b.options, ['Ammeter', 'Galvanometer', 'Rheostat', 'Voltmeter']);
    expect(b.answerIndex, 0);
    expect(b.options[b.answerIndex!], 'Ammeter');
    expect(answerText(mcq, setB: true), '(a) Ammeter');

    final msq = question(2, type: 'msq'); // A B C D, answers 0 and 2
    final bm = printedOptions(msq, setB: true);
    expect(bm.options, ['B', 'C', 'D', 'A']);
    expect(bm.answerIndices, [1, 3]);
    expect([for (final i in bm.answerIndices) bm.options[i]], ['C', 'A']);
    expect(answerText(msq, setB: false), '(a) A, (c) C');
  });

  test('answers for numerical and written questions', () {
    expect(answerText(question(3, type: 'nat'), setB: true), '6 V');
    expect(answerText(question(4, type: 'subjective'), setB: false), 'Ideal');
  });

  test('instructions fall back to the defaults', () {
    expect(instructionLines(''), defaultInstructions);
    expect(instructionLines('Use a pencil.\n\n Write neatly. '), ['Use a pencil.', 'Write neatly.']);
  });

  test('file names carry the set and drop characters file systems refuse', () {
    final d = PaperDetail.fromJson({...detailJson(1), 'title': 'Unit test: light/electricity'});
    expect(pdfFileName(d, setB: false), 'Unit test- light-electricity.pdf');
    expect(pdfFileName(d.copyWith(hasSetB: true), setB: true), 'Unit test- light-electricity · Set B.pdf');
  });

  test('the PDF text stays inside Latin-1', () {
    expect(pdfSafe('12 Ω and 3 × 10⁸ m/s, H₂O, x² – y'), '12 ohm and 3 × 10^8 m/s, H2O, x² - y');
    expect(pdfSafe('1.6 × 10⁻¹⁹ C').runes.every((r) => r <= 0xff), isTrue);
  });

  test('filters split drafts and ready papers', () {
    final papers = [PaperSummary.fromJson(summaryJson(1)), PaperSummary.fromJson(summaryJson(2, status: 'ready'))];
    expect(filterPapers(papers, PaperFilter.all).length, 2);
    expect(filterPapers(papers, PaperFilter.draft).single.id, 1);
    expect(filterPapers(papers, PaperFilter.ready).single.id, 2);
  });

  test('the PDF builds with an answer key and Set B', () async {
    final d = paper(
      secs: [
        [question(1), question(2, type: 'msq')],
        [question(3, type: 'nat', points: 2)],
        [question(4, type: 'subjective', points: 5)],
      ],
    ).copyWith(hasSetB: true);
    final bytes = await buildPaperPdf(d, answerKey: true, setB: true);
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
    final withMark = await buildPaperPdf(d, answerKey: false, setB: false, markSvg: File('assets/brand/tarklo-mark-ink.svg').readAsStringSync());
    expect(String.fromCharCodes(withMark.take(5)), '%PDF-');
    final empty = await buildPaperPdf(paper(), answerKey: false, setB: false, markSvg: null);
    expect(empty.length, greaterThan(500));
  });
}
