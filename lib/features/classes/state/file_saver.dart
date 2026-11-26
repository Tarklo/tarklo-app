import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:universal_html/html.dart' as html;

/// Saves a text file: a browser download on the web, the Downloads (or documents) folder elsewhere.
/// Returns where it went ("10-b-marks.csv" on the web, a full path on devices).
///
/// The minimal part of the approach in `services/assignment_export_service.dart`, kept here so the
/// Classes screen doesn't depend on the older services.
Future<String> saveTextFile(String fileName, String content, {String mimeType = 'text/csv'}) async {
  if (kIsWeb) {
    final blob = html.Blob([utf8.encode(content)], mimeType);
    final url = html.Url.createObjectUrlFromBlob(blob);
    final anchor = html.document.createElement('a') as html.AnchorElement
      ..href = url
      ..style.display = 'none'
      ..download = fileName;
    html.document.body?.children.add(anchor);
    anchor.click();
    html.document.body?.children.remove(anchor);
    html.Url.revokeObjectUrl(url);
    return fileName;
  }
  Directory? dir;
  try {
    dir = await getDownloadsDirectory();
  } catch (_) {
    dir = null;
  }
  dir ??= await getApplicationDocumentsDirectory();
  final file = File('${dir.path}${Platform.pathSeparator}$fileName');
  await file.writeAsString(content, encoding: utf8);
  return file.path;
}
