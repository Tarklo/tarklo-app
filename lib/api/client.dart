import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:tarklo/api/connection_status.dart';
import 'package:tarklo/i18n/strings.g.dart';
import 'package:tarklo/repositories/api_exception.dart';
import 'package:tarklo/repositories/dio_helpers.dart';

/// The messages a person sees when a request fails, in the language showing when the request fails.
/// (Read them as values, like the constants they used to be.)
String get offlineMessage => t.errors.api.offline;
String get serverErrorMessage => t.errors.api.server;
String get requestFailedMessage => t.errors.api.failed;

/// Turns a decoded JSON body into a model.
typedef JsonParse<T> = T Function(dynamic data);

Future<T> getJson<T>(Dio dio, String path, {Map<String, dynamic>? query, required JsonParse<T> parse}) =>
    _send(() => dio.get<dynamic>(path, queryParameters: _withoutNulls(query)), parse);

Future<T> postJson<T>(Dio dio, String path, {Object? body, Map<String, dynamic>? query, required JsonParse<T> parse}) =>
    _send(() => dio.post<dynamic>(path, data: body, queryParameters: _withoutNulls(query)), parse);

Future<T> putJson<T>(Dio dio, String path, {Object? body, Map<String, dynamic>? query, required JsonParse<T> parse}) =>
    _send(() => dio.put<dynamic>(path, data: body, queryParameters: _withoutNulls(query)), parse);

/// POST to an endpoint that answers `204 No Content`.
Future<void> postNoContent(Dio dio, String path, {Object? body}) => _send(() => dio.post<dynamic>(path, data: body), _ignore);

/// PUT to an endpoint that answers `204 No Content`.
Future<void> putNoContent(Dio dio, String path, {Object? body}) => _send(() => dio.put<dynamic>(path, data: body), _ignore);

/// GET a binary body (a download or an export).
Future<Uint8List> getBytes(Dio dio, String path, {Map<String, dynamic>? query}) async {
  final Response<List<int>> response;
  try {
    response = await dio.get<List<int>>(
      path,
      queryParameters: _withoutNulls(query),
      options: Options(responseType: ResponseType.bytes),
    );
  } on DioException catch (error) {
    throw apiExceptionFrom(error);
  }
  ConnectionStatus.instance.reached();
  final bytes = response.data ?? const <int>[];
  final code = response.statusCode ?? 0;
  if (code >= 400) {
    Object? body;
    try {
      body = jsonDecode(utf8.decode(bytes));
    } on FormatException {
      body = null;
    }
    throw ApiException(body is Map && body['error'] is String ? body['error'] as String : requestFailedMessage, statusCode: code);
  }
  return bytes is Uint8List ? bytes : Uint8List.fromList(bytes);
}

Future<void> deleteJson(Dio dio, String path, {Map<String, dynamic>? query}) => _send(() => dio.delete<dynamic>(path, queryParameters: _withoutNulls(query)), _ignore);

/// Maps a transport-level [DioException] to an [ApiException] with a message a teacher can act on.
ApiException apiExceptionFrom(DioException error) {
  final response = error.response;
  if (response == null) {
    if (error.type == DioExceptionType.cancel) return ApiException(t.errors.api.cancelled);
    ConnectionStatus.instance.lost();
    return ApiException(offlineMessage);
  }
  ConnectionStatus.instance.reached();
  final code = response.statusCode ?? 0;
  final data = response.data;
  final serverMessage = data is Map && data['error'] is String ? data['error'] as String : null;
  return ApiException(code >= 500 || serverMessage == null ? serverErrorMessage : serverMessage, statusCode: code);
}

Future<T> _send<T>(Future<Response<dynamic>> Function() request, JsonParse<T> parse) async {
  final Response<dynamic> response;
  try {
    response = await request();
  } on DioException catch (error) {
    throw apiExceptionFrom(error);
  }
  ConnectionStatus.instance.reached();
  return parse(requireSuccess(response, fallback: requestFailedMessage).data);
}

void _ignore(dynamic _) {}

Map<String, dynamic>? _withoutNulls(Map<String, dynamic>? query) {
  if (query == null) return null;
  return {
    for (final entry in query.entries)
      if (entry.value != null) entry.key: entry.value,
  };
}
