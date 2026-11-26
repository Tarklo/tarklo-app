import 'package:dio/dio.dart';
import 'package:tarklo/repositories/api_exception.dart';
import 'package:tarklo/repositories/dio_helpers.dart';

const String offlineMessage = "Couldn't reach Tarklo. Check your connection and try again.";
const String serverErrorMessage = 'Tarklo ran into a problem. Please try again in a moment.';
const String requestFailedMessage = 'Something went wrong. Please try again.';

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

Future<void> deleteJson(Dio dio, String path, {Map<String, dynamic>? query}) => _send(() => dio.delete<dynamic>(path, queryParameters: _withoutNulls(query)), _ignore);

/// Maps a transport-level [DioException] to an [ApiException] with a message a teacher can act on.
ApiException apiExceptionFrom(DioException error) {
  final response = error.response;
  if (response == null) {
    return ApiException(error.type == DioExceptionType.cancel ? 'Request cancelled.' : offlineMessage);
  }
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
