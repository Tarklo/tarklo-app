import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tarklo/api/api.dart';
import 'package:universal_html/html.dart' as html;
import 'package:url_launcher/url_launcher.dart';

/// Opens a class material. Throws when it can't, so the row can say so inline.
typedef MaterialOpener = Future<void> Function(ClassMaterial material);

/// Files come down with the auth header (`uploads.download`) and open from the bytes: a new tab
/// on the web, the system viewer elsewhere. Videos and links open in the browser.
MaterialOpener materialOpener(TarkloApi api) => (m) async {
  final upload = m.upload;
  if (m.kind == MaterialKind.file && upload != null) {
    final bytes = await api.uploads.download(upload.id);
    final name = upload.name.isNotEmpty ? upload.name : '${m.title}.${upload.isPdf ? 'pdf' : 'bin'}'; // i18n-ignore: a file name
    await _openBytes(bytes, name, upload.mimeType);
    return;
  }
  final uri = Uri.tryParse(m.url);
  if (uri == null || !uri.hasScheme) throw const FormatException('No link');
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) throw StateError('Could not open the link');
};

Future<void> _openBytes(Uint8List bytes, String name, String mimeType) async {
  if (kIsWeb) {
    final blob = html.Blob([bytes], mimeType.isEmpty ? 'application/octet-stream' : mimeType);
    final url = html.Url.createObjectUrlFromBlob(blob);
    html.window.open(url, '_blank');
    // Leave the tab time to read it before the URL goes.
    Timer(const Duration(minutes: 1), () => html.Url.revokeObjectUrl(url));
    return;
  }
  final dir = await getTemporaryDirectory();
  final safe = name.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
  final file = File('${dir.path}${Platform.pathSeparator}$safe');
  await file.writeAsBytes(bytes, flush: true);
  final result = await OpenFilex.open(file.path, type: mimeType.isEmpty ? null : mimeType);
  if (result.type != ResultType.done) throw StateError(result.message);
}
