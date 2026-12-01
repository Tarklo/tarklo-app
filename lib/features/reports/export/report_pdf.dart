// PDF exports: the overview as a summary report, and report cards (one student per page).
// Colours come from the Tarklo day tokens; the printed mark is `tarklo-mark-ink`.
//
// The PDF is always in English, on purpose: the built-in PDF font has no Devanagari or Tamil
// letters (and the `pdf` package cannot shape them), so translated words would print as blanks.
// Helpers shared with the screen take `l: _en` and dates use the English locale. The spreadsheet
// export (report_csv.dart) is translated, since spreadsheet apps draw every script.

import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart' show Tk, tkMarks;

import '../report_format.dart';

final _en = AppLocale.en.strings;

/// "Tue, 24 Nov", always in English.
String _date(DateTime d) => DateFormat('EEE, d MMM', 'en_US').format(d);

PdfColor _c(int argb) => PdfColor.fromInt(argb);
final _ink = _c(Tk.ink.toARGB32());
final _muted = _c(Tk.inkMuted.toARGB32());
final _rule = _c(Tk.rule.toARGB32());
final _sunk = _c(Tk.paperSunk.toARGB32());
final _cobalt = _c(Tk.cobalt.toARGB32());

String _pct(double? v) => v == null ? '-' : '${v.round()}%';

String _change(double? v) => v == null ? 'No earlier marks to compare' : '${changeText(v, l: _en)} vs last month'; // i18n-ignore

/// The overview as a summary report.
Future<Uint8List> overviewPdf(ReportOverview o, {required String scope, String? markSvg, DateTime? now}) {
  final doc = pw.Document(title: 'Tarklo report · $scope', creator: 'Tarklo'); // i18n-ignore
  final test = o.latestTest;
  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(36),
      footer: (context) => _footer(context, now),
      build: (context) => [
        _header('How your classes are doing', '$scope · ${periodLabel(o.weeks, l: _en)} (${o.weeks} weeks) · ${isoDate(o.from)} to ${isoDate(o.to)}', markSvg), // i18n-ignore
        pw.SizedBox(height: 18),
        _figures([
          ('Average', _pct(o.average), _change(o.averageChange)), // i18n-ignore
          ('Handed in on time', _pct(o.onTimeRate), _change(o.onTimeChange)), // i18n-ignore
          ('Answers marked', '${o.answersMarked}', '${o.autoMarked} marked automatically'), // i18n-ignore
          ('Students to watch', '${o.watchlist.length}', '10+ points below their class, or dropping'), // i18n-ignore
        ]),
        if (o.weakestChapter != null) ...[
          pw.SizedBox(height: 14),
          pw.Text(
            'Weakest chapter: ${o.weakestChapter!.name} at ${_pct(o.weakestChapter!.average)}' // i18n-ignore
            '${o.weakestChapter!.className.isEmpty ? '' : ' (${o.weakestChapter!.className})'}.', // i18n-ignore
            style: pw.TextStyle(fontSize: 11, color: _ink),
          ),
        ],
        _section('Weekly average'), // i18n-ignore
        _table(
          ['Week starting', 'All classes', for (final c in o.classes) c.name],
          [
            for (final w in o.weekly)
              [shortDate(w.weekStart, locale: 'en_US'), _pct(w.overall), for (final c in o.classes) _pct(w.byClass.where((b) => b.classId == c.id).firstOrNull?.average)],
          ],
        ),
        _section('By chapter'), // i18n-ignore
        if (o.chapters.isEmpty)
          _muted11('No chapters yet.') // i18n-ignore
        else
          _table(
            ['Chapter', 'Average', 'Answers'],
            [
              for (final c in o.chapters) [c.name, _pct(c.average), '${c.answered}'],
            ],
          ),
        _section('By question type'), // i18n-ignore
        _table(
          ['Type', 'Average'],
          [
            for (final t in questionTypeOrder) [t.label, _pct(o.byType.of(t))],
          ],
        ),
        if (test != null) ...[
          _section('Score spread: ${test.title}'), // i18n-ignore
          _muted11('${test.className} · due ${_date(test.dueAt)} · ${test.scores.length} marked · average ${_pct(meanOf(test.scores))}'), // i18n-ignore
          pw.SizedBox(height: 6),
          _table(
            ['Band', for (var i = 0; i < 10; i++) i == 9 ? '90-100' : '${i * 10}-${i * 10 + 9}'],
            [
              ['Students', for (final n in histogramBins(test.scores)) '$n'],
            ],
          ),
        ],
        _section('Students who need a look'), // i18n-ignore
        if (o.watchlist.isEmpty)
          _muted11('Nobody is 10 points below their class or dropping.') // i18n-ignore
        else
          _table(
            ['Student', 'Class', 'Average', 'Down', 'Weakest chapter'],
            [
              for (final s in o.watchlist) [s.student.name, s.className, _pct(s.average), '${s.drop.round()} pts', s.weakestChapter],
            ],
          ),
      ],
    ),
  );
  return doc.save();
}

/// Report cards: each student starts on a new page.
Future<Uint8List> reportCardsPdf(List<StudentReport> reports, {required int weeks, String? markSvg, DateTime? now}) {
  final doc = pw.Document(title: 'Tarklo report cards', creator: 'Tarklo'); // i18n-ignore
  for (final r in reports) {
    doc.addPage(
      pw.MultiPage(pageFormat: PdfPageFormat.a4, margin: const pw.EdgeInsets.all(36), footer: (context) => _footer(context, now), build: (context) => _card(r, weeks, markSvg)),
    );
  }
  return doc.save();
}

List<pw.Widget> _card(StudentReport r, int weeks, String? markSvg) {
  final h = r.handIns;
  final standing = r.standing;
  final handInNote = [if (h.late > 0) '${h.late} late', if (h.missing > 0) '${h.missing} missing'].join(' · ');
  return [
    _header(
      r.student.name,
      '${r.classInfo.name}${r.classInfo.subject.isEmpty ? '' : ' · ${r.classInfo.subject}'}${r.rollNo.isEmpty ? '' : ' · roll ${r.rollNo}'} · ${periodLabel(weeks, l: _en)} ($weeks weeks)', // i18n-ignore
      markSvg,
      overline: 'Report card', // i18n-ignore
    ),
    pw.SizedBox(height: 18),
    _figures([
      ('Average', _pct(r.average), 'Class ${_pct(r.classAverage)}'), // i18n-ignore
      ('Change', r.averageChange == null ? '-' : changeText(r.averageChange!, l: _en), 'vs last month'), // i18n-ignore
      ('Handed in on time', '${h.onTime} of ${h.total}', handInNote.isEmpty ? 'Never late' : handInNote), // i18n-ignore
      (
        'Standing', // i18n-ignore
        standing == null ? '-' : standingLabel(standing, l: _en),
        standing == null ? 'Not enough marks yet' : '${ordinal(standing.rank, l: _en)} of ${standing.of} by average', // i18n-ignore
      ),
    ]),
    _section('Every piece of work'), // i18n-ignore
    if (r.work.isEmpty)
      _muted11('No marked work yet.') // i18n-ignore
    else
      _table(
        ['Assignment', 'Due', 'Score', 'Class', 'Handed in'],
        [
          for (final w in r.work.reversed) [w.title, w.dueAt == null ? '-' : _date(w.dueAt!), _pct(w.percent), _pct(w.classAverage), statusLabel(w.status, l: _en)],
        ],
      ),
    _section('By chapter'), // i18n-ignore
    if (r.chapters.isEmpty)
      _muted11('No chapters yet.') // i18n-ignore
    else
      _table(
        ['Chapter', 'Score', 'Class'],
        [
          for (final c in r.chapters) [c.name, _pct(c.percent), _pct(c.classAverage)],
        ],
      ),
    _section('Where marks are lost'), // i18n-ignore
    if (r.lostMarks.isEmpty)
      _muted11('No marks lost yet.') // i18n-ignore
    else
      _table(
        ['Question type', 'Marks lost', 'Out of'],
        [
          for (final l in r.lostMarks) [l.type.label, tkMarks(l.lost), tkMarks(l.possible)],
        ],
      ),
  ];
}

const _reportsOverline = 'Reports'; // i18n-ignore

pw.Widget _header(String title, String sub, String? markSvg, {String overline = _reportsOverline}) => pw.Row(
  crossAxisAlignment: pw.CrossAxisAlignment.start,
  children: [
    pw.Expanded(
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            overline.toUpperCase(),
            style: pw.TextStyle(fontSize: 9, letterSpacing: 1, color: _cobalt, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            title,
            style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold, color: _ink),
          ),
          pw.SizedBox(height: 4),
          pw.Text(sub, style: pw.TextStyle(fontSize: 10, color: _muted)),
        ],
      ),
    ),
    if (markSvg != null) pw.SvgImage(svg: markSvg, width: 32, height: 32),
  ],
);

pw.Widget _figures(List<(String, String, String)> items) => pw.Row(
  crossAxisAlignment: pw.CrossAxisAlignment.start,
  children: [
    for (var i = 0; i < items.length; i++) ...[
      if (i > 0) pw.SizedBox(width: 8),
      pw.Expanded(
        child: pw.Container(
          padding: const pw.EdgeInsets.all(10),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: _rule),
            borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(items[i].$1.toUpperCase(), style: pw.TextStyle(fontSize: 7.5, letterSpacing: .8, color: _muted)),
              pw.SizedBox(height: 4),
              pw.Text(
                items[i].$2,
                style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold, color: _ink),
              ),
              pw.SizedBox(height: 2),
              pw.Text(items[i].$3, style: pw.TextStyle(fontSize: 8, color: _muted)),
            ],
          ),
        ),
      ),
    ],
  ],
);

pw.Widget _section(String title) => pw.Padding(
  padding: const pw.EdgeInsets.only(top: 18, bottom: 6),
  child: pw.Text(
    title,
    style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold, color: _ink),
  ),
);

pw.Widget _muted11(String text) => pw.Text(text, style: pw.TextStyle(fontSize: 10, color: _muted));

pw.Widget _table(List<String> headers, List<List<String>> rows) => pw.TableHelper.fromTextArray(
  headers: headers,
  data: rows,
  border: pw.TableBorder(
    horizontalInside: pw.BorderSide(color: _rule, width: .5),
    bottom: pw.BorderSide(color: _rule, width: .5),
  ),
  headerDecoration: pw.BoxDecoration(color: _sunk),
  headerStyle: pw.TextStyle(fontSize: 8.5, fontWeight: pw.FontWeight.bold, color: _ink),
  cellStyle: pw.TextStyle(fontSize: 9, color: _ink),
  headerAlignment: pw.Alignment.centerLeft,
  cellAlignment: pw.Alignment.centerLeft,
  cellPadding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 4),
);

pw.Widget _footer(pw.Context context, DateTime? now) => pw.Row(
  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
  children: [
    pw.Text('Made with Tarklo · ${_date(now ?? DateTime.now())}', style: pw.TextStyle(fontSize: 8, color: _muted)), // i18n-ignore
    pw.Text('Page ${context.pageNumber} of ${context.pagesCount}', style: pw.TextStyle(fontSize: 8, color: _muted)), // i18n-ignore
  ],
);
