import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Who besides the owner may read an upload: [private] = the class's teachers (when a classId is given),
/// [classMembers] = the class's teachers and members.
enum UploadVisibility {
  private('private'),
  classMembers('class');

  const UploadVisibility(this.wire);

  final String wire;

  static UploadVisibility fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => private);
}

/// Files (student working, class materials). Images (png, jpeg, webp, heic) and PDF only, up to 8 MB.
class UploadsApi {
  UploadsApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  /// Largest file the server accepts.
  static const int maxBytes = 8 * 1024 * 1024;

  /// Sends [bytes] as multipart `file`. The content type comes from [filename]'s extension.
  Future<Upload> upload(List<int> bytes, String filename, {int? classId, UploadVisibility? visibility}) {
    final mime = mimeTypeFor(filename);
    final form = FormData.fromMap({
      'file': MultipartFile.fromBytes(bytes, filename: filename, contentType: mime == null ? null : DioMediaType.parse(mime)),
      'classId': ?classId?.toString(),
      'visibility': ?visibility?.wire,
    });
    return postJson(_dio, '/uploads', body: form, parse: (data) => Upload.fromJson(asJson(data)));
  }

  /// Absolute URL of the file. It needs the `Authorization` header, so prefer [download] for display.
  String uploadUrl(int uploadId) {
    final base = _dio.options.baseUrl;
    return '${base.endsWith('/') ? base.substring(0, base.length - 1) : base}/uploads/$uploadId'; // i18n-ignore
  }

  /// The file's bytes.
  Future<Uint8List> download(int uploadId) => getBytes(_dio, '/uploads/$uploadId');

  /// The MIME type the server accepts for [filename], or null for anything else.
  static String? mimeTypeFor(String filename) {
    final dot = filename.lastIndexOf('.');
    final ext = dot < 0 ? '' : filename.substring(dot + 1).toLowerCase();
    return switch (ext) {
      'png' => 'image/png',
      'jpg' || 'jpeg' => 'image/jpeg',
      'webp' => 'image/webp',
      'heic' => 'image/heic',
      'pdf' => 'application/pdf',
      _ => null,
    };
  }
}
