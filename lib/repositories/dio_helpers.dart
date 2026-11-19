import 'package:dio/dio.dart';

import 'api_exception.dart';

Response requireSuccess(Response response, {String fallback = 'Request failed'}) {
  final code = response.statusCode ?? 0;
  if (code >= 400) {
    final data = response.data;
    final message = data is Map ? (data['error']?.toString() ?? fallback) : fallback;
    throw ApiException(message, statusCode: code);
  }
  return response;
}
