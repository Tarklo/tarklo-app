import 'package:flutter/services.dart' show rootBundle;

import '../../../api/api.dart';
import '../../../theme/tarklo_theme.dart';
import '../state/paper_logic.dart';
import 'paper_pdf.dart';
import 'pdf_saver.dart';

/// Makes and saves a paper's PDF; returns the saved file's name or path.
typedef PaperExporter = Future<String> Function(PaperDetail paper, {required bool answerKey, required bool setB});

/// The default [PaperExporter]: [buildPaperPdf] with Tarklo's ink mark, then [savePdfBytes].
Future<String> exportPaperPdf(PaperDetail paper, {required bool answerKey, required bool setB}) async {
  String? mark;
  try {
    mark = await rootBundle.loadString(TkAssets.markInk);
  } catch (_) {
    mark = null; // The footer mark is a nicety; the paper prints without it.
  }
  final bytes = await buildPaperPdf(paper, answerKey: answerKey, setB: setB, markSvg: mark);
  return savePdfBytes(bytes, pdfFileName(paper, setB: setB));
}
