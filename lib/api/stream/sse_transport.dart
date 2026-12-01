import 'package:dio/dio.dart';

import 'sse.dart';
import 'sse_transport_io.dart' if (dart.library.js_interop) 'sse_transport_web.dart' as platform;

/// The stream endpoint answered with an error status before any event (e.g. 404 for a server
/// that doesn't have the stream route yet).
class SseHttpException implements Exception {
  const SseHttpException(this.statusCode, this.message);

  final int statusCode;
  final String message;

  @override
  String toString() => 'SseHttpException($statusCode, $message)'; // i18n-ignore
}

/// Opens a request and returns the response as Server-Sent Events, as they arrive.
///
/// Cancelling the subscription aborts the request. Failures before the response starts throw
/// [SseHttpException] (an error status) or `ApiException` (no connection).
abstract class SseTransport {
  /// POSTs JSON (a reply stream).
  Stream<SseEvent> post(String path, Object? body);

  /// GETs a stream that stays open (the bell's live updates).
  Stream<SseEvent> get(String path);

  /// Android, desktop and tests stream through [dio], keeping its auth and refresh interceptors.
  /// The web uses `fetch`, because Dio's browser adapter (XHR, arraybuffer) only hands over the
  /// body once the whole response has arrived.
  factory SseTransport.forDio(Dio dio, {bool useDio = false}) => useDio ? DioSseTransport(dio) : platform.createSseTransport(dio);
}

/// Streams with Dio (`ResponseType.stream`). Not for the web: see [SseTransport.forDio].
class DioSseTransport implements SseTransport {
  DioSseTransport(this.dio);

  final Dio dio;

  static final _streamOptions = Options(responseType: ResponseType.stream, headers: {'Accept': 'text/event-stream'}); // i18n-ignore

  @override
  Stream<SseEvent> post(String path, Object? body) => _open((cancel) => dio.post<ResponseBody>(path, data: body, cancelToken: cancel, options: _streamOptions));

  @override
  Stream<SseEvent> get(String path) => _open((cancel) => dio.get<ResponseBody>(path, cancelToken: cancel, options: _streamOptions));

  Stream<SseEvent> _open(Future<Response<ResponseBody>> Function(CancelToken cancel) request) async* {
    final cancel = CancelToken();
    final Response<ResponseBody> response;
    try {
      response = await request(cancel);
    } on DioException catch (error) {
      throw platform.apiError(error);
    }
    final code = response.statusCode ?? 0;
    final stream = response.data?.stream ?? const Stream<List<int>>.empty();
    if (code >= 400) {
      throw SseHttpException(code, await _errorMessage(stream));
    }
    try {
      yield* sseEvents(stream);
    } finally {
      // Runs when the listener cancels, too: stop the download.
      if (!cancel.isCancelled) cancel.cancel('stream closed'); // i18n-ignore
    }
  }
}

Future<String> _errorMessage(Stream<List<int>> body) async {
  try {
    final bytes = <int>[];
    await for (final c in body) {
      bytes.addAll(c);
    }
    final text = String.fromCharCodes(bytes);
    final m = RegExp(r'"(?:error|message)"\s*:\s*"([^"]*)"').firstMatch(text);
    return m?.group(1) ?? text;
  } catch (_) {
    return '';
  }
}
