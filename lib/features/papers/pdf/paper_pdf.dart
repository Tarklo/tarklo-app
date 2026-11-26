// Builds the printable A4 question paper (and its answer key) with the `pdf` package.
// Pure: no platform calls, so it can be tested.

import 'dart:typed_data';

import 'package:material_ui/material_ui.dart' show Color;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../api/api.dart';
import '../../../theme/tarklo_theme.dart';
import '../state/paper_logic.dart';

PdfColor _pen(Color c) => PdfColor.fromInt(c.toARGB32());

final _ink = _pen(Tk.ink);
final _muted = _pen(Tk.inkMuted);
final _line = _pen(Tk.ruleStrong);
final _key = _pen(Tk.cobalt);

/// The built-in PDF fonts only cover Latin-1. Swap the symbols that question papers use most
/// for plain equivalents so nothing prints as a blank.
String pdfSafe(String s) {
  const swaps = {
    'Ω': 'ohm',
    'ω': 'w',
    'μ': 'µ',
    'π': 'pi',
    'θ': 'theta',
    'λ': 'lambda',
    'α': 'alpha',
    'β': 'beta',
    'Δ': 'delta ',
    '−': '-',
    '–': '-',
    '—': '-',
    '‘': "'",
    '’': "'",
    '“': '"',
    '”': '"',
    '…': '...',
    '≤': '<=',
    '≥': '>=',
    '≠': '!=',
    '≈': '~',
    '√': 'sqrt',
    '∞': 'infinity',
    '→': '->',
    '•': '-',
  };
  const supers = {'⁰': '0', '¹': '1', '²': '2', '³': '3', '⁴': '4', '⁵': '5', '⁶': '6', '⁷': '7', '⁸': '8', '⁹': '9', '⁺': '+', '⁻': '-'};
  const subs = {'₀': '0', '₁': '1', '₂': '2', '₃': '3', '₄': '4', '₅': '5', '₆': '6', '₇': '7', '₈': '8', '₉': '9'};
  final out = StringBuffer();
  final chars = s.runes.map(String.fromCharCode).toList();
  for (var i = 0; i < chars.length; i++) {
    final c = chars[i];
    if (supers.containsKey(c)) {
      // A run of superscripts: keep ¹ ² ³ alone (Latin-1 has them), else write "^-19".
      final run = StringBuffer();
      var j = i;
      while (j < chars.length && supers.containsKey(chars[j])) {
        run.write(chars[j]);
        j++;
      }
      final text = run.toString();
      out.write(RegExp(r'^[¹²³]+$').hasMatch(text) ? text : '^${text.split('').map((x) => supers[x]).join()}');
      i = j - 1;
    } else if (subs.containsKey(c)) {
      out.write(subs[c]);
    } else {
      out.write(swaps[c] ?? c);
    }
  }
  return out.toString();
}

pw.Text _t(String s, {double size = 11, bool bold = false, PdfColor? color, double spacing = 0, pw.TextAlign? align}) => pw.Text(
  pdfSafe(s),
  textAlign: align,
  style: pw.TextStyle(fontSize: size, fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal, color: color ?? _ink, letterSpacing: spacing, lineSpacing: 2),
);

/// The paper as students get it, for Set A or Set B, plus an answer-key page when [answerKey].
/// [markSvg] is Tarklo's ink mark for the footer (left out when null).
Future<Uint8List> buildPaperPdf(PaperDetail paper, {required bool answerKey, required bool setB, String? markSvg}) {
  final doc = pw.Document(title: pdfSafe(paper.title), author: 'Tarklo', creator: 'Tarklo');
  final printedSet = paper.hasSetB ? (setB ? 'B' : 'A') : null;
  final maxMarks = paper.totalMarks > 0 ? paper.totalMarks : paper.targetMarks;
  final sections = [
    for (final s in paper.sections)
      if (s.items.isNotEmpty) s,
  ];

  pw.Widget footer(pw.Context context) => pw.Container(
    margin: const pw.EdgeInsets.only(top: 16),
    child: pw.Row(
      children: [
        if (markSvg != null) pw.SizedBox(height: 11, child: pw.SvgImage(svg: markSvg)),
        pw.Spacer(),
        _t('Page ${context.pageNumber} of ${context.pagesCount}', size: 8.5, color: _muted),
      ],
    ),
  );

  pw.Widget heading(String left, String right) => pw.Padding(
    padding: const pw.EdgeInsets.only(top: 14, bottom: 6),
    child: pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Expanded(child: _t(left.toUpperCase(), size: 10.5, bold: true, spacing: .6)),
        _t(right, size: 10.5, bold: true),
      ],
    ),
  );

  pw.Widget question(int n, QuestionSummary q) {
    final opts = printedOptions(q, setB: setB);
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 9),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.SizedBox(width: 22, child: _t('$n.')),
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                _t(q.text),
                if (q.type == QuestionType.msq) _t('Choose every correct option.', size: 9, color: _muted),
                if (opts.options.isNotEmpty)
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(top: 3),
                    child: pw.Wrap(
                      spacing: 12,
                      runSpacing: 2,
                      children: [for (var i = 0; i < opts.options.length; i++) pw.SizedBox(width: 205, child: _t('(${optionLetter(i)}) ${opts.options[i]}', size: 10.5))],
                    ),
                  ),
              ],
            ),
          ),
          pw.SizedBox(
            width: 30,
            child: _t('[${q.points}]', size: 10, color: _muted, align: pw.TextAlign.right),
          ),
        ],
      ),
    );
  }

  final subtitle = [if (paper.classLabel.isNotEmpty) 'Class ${paper.classLabel}', if (paper.subject.isNotEmpty) paper.subject].join(' · ');

  final body = <pw.Widget>[
    pw.Container(
      padding: const pw.EdgeInsets.only(bottom: 10),
      decoration: pw.BoxDecoration(
        border: pw.Border(bottom: pw.BorderSide(color: _ink, width: 1.5)),
      ),
      child: pw.Column(
        children: [
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.center,
            children: [
              pw.Flexible(child: _t(paper.title, size: 16, bold: true, align: pw.TextAlign.center)),
              if (printedSet != null)
                pw.Container(
                  margin: const pw.EdgeInsets.only(left: 8),
                  padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: _ink),
                    borderRadius: pw.BorderRadius.circular(3),
                  ),
                  child: _t('SET $printedSet', size: 9, bold: true),
                ),
            ],
          ),
          if (subtitle.isNotEmpty) pw.Padding(padding: const pw.EdgeInsets.only(top: 3), child: _t(subtitle)),
          pw.SizedBox(height: 8),
          pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [_t('Time: ${durationLabel(paper.durationMinutes)}', size: 10.5), _t('Maximum marks: $maxMarks', size: 10.5)],
          ),
        ],
      ),
    ),
    pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 10),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.end,
        children: [
          _t('Name', size: 10.5),
          pw.SizedBox(width: 6),
          pw.Expanded(flex: 5, child: pw.Container(height: 1, color: _line)),
          pw.SizedBox(width: 16),
          _t('Roll no.', size: 10.5),
          pw.SizedBox(width: 6),
          pw.Expanded(flex: 2, child: pw.Container(height: 1, color: _line)),
        ],
      ),
    ),
    for (final (i, line) in instructionLines(paper.instructions).indexed) _t('${i + 1}. $line', size: 10, color: _muted),
  ];

  var n = 0;
  for (final s in sections) {
    body.add(heading(s.note.isEmpty ? s.name : '${s.name} · ${s.note}', '${sectionMarks(s)}'));
    for (final q in s.items) {
      body.add(question(++n, q));
    }
  }

  if (answerKey && sections.isNotEmpty) {
    body
      ..add(pw.NewPage())
      ..add(_t('Answer key${printedSet == null ? '' : ' · Set $printedSet'}', size: 16, bold: true))
      ..add(
        pw.Padding(
          padding: const pw.EdgeInsets.only(top: 2, bottom: 4),
          child: _t(paper.title, color: _muted),
        ),
      );
    var k = 0;
    for (final s in sections) {
      body.add(heading(s.name, '${sectionMarks(s)}'));
      for (final q in s.items) {
        k++;
        body.add(
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 6),
            child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.SizedBox(width: 22, child: _t('$k.')),
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      _t(answerText(q, setB: setB), bold: true, color: _key),
                      if (q.type == QuestionType.subjective && (q.idealAnswer ?? '').trim().isNotEmpty)
                        for (final c in q.criteria) _t('- $c', size: 10, color: _muted),
                    ],
                  ),
                ),
                pw.SizedBox(
                  width: 30,
                  child: _t('[${q.points}]', size: 10, color: _muted, align: pw.TextAlign.right),
                ),
              ],
            ),
          ),
        );
      }
    }
  }

  doc.addPage(pw.MultiPage(pageFormat: PdfPageFormat.a4, margin: const pw.EdgeInsets.fromLTRB(48, 44, 48, 36), footer: footer, build: (_) => body));
  return doc.save();
}
