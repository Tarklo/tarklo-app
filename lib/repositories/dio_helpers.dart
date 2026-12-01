import 'package:dio/dio.dart';
import 'package:tarklo/i18n/strings.g.dart';

import 'api_exception.dart';

/// Throws an [ApiException] for a 4xx answer: the server's own `error` text, else [fallback]
/// ("Request failed" in the language showing).
Response requireSuccess(Response response, {String? fallback}) {
  final code = response.statusCode ?? 0;
  if (code >= 400) {
    final data = response.data;
    final unknown = fallback ?? t.errors.api.requestFailed;
    final message = data is Map ? (data['error']?.toString() ?? unknown) : unknown;
    throw ApiException(message, statusCode: code);
  }
  return response;
}
