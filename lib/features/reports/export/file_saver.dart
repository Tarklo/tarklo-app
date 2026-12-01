// Saves an exported file. A minimal copy of the web/mobile logic in
// lib/services/pdf_generator_service.dart (`_savePdfToFile`), kept here so Reports owns it.

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:universal_html/html.dart' as html;

/// Writes [bytes] as [fileName] and returns where it went, for the confirmation toast.
typedef SaveFile = Future<String> Function(List<int> bytes, String fileName, String mimeType);

/// On the web the browser downloads the file; elsewhere it goes to the app's documents folder.
Future<String> saveReportFile(List<int> bytes, String fileName, String mimeType) async {
  if (kIsWeb) {
    final blob = html.Blob([bytes], mimeType);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.document.createElement('a') as html.AnchorElement
      ..href = url
      ..style.display = 'none'
      ..download = fileName;
    html.document.body?.children.add(anchor);
    anchor.click();
    html.document.body?.children.remove(anchor);
    html.Url.revokeObjectUrl(url);
    return 'Downloads'; // i18n-ignore
  }
  final dir = await getApplicationDocumentsDirectory();
  final file = File('${dir.path}/$fileName');
  await file.writeAsBytes(bytes);
  return file.path;
}
