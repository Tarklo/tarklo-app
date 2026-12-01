import 'dart:async';
import 'dart:convert';
import 'dart:js_interop';

import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart' show apiExceptionFrom, offlineMessage;
import 'package:tarklo/api/connection_status.dart';
import 'package:tarklo/repositories/api_client.dart';
import 'package:tarklo/repositories/api_exception.dart';
import 'package:tarklo/services/auth_session.dart';
import 'package:web/web.dart' as web;

import 'sse.dart';
import 'sse_transport.dart';

SseTransport createSseTransport(Dio dio) => FetchSseTransport(baseUrl: dio.options.baseUrl);

ApiException apiError(DioException error) => apiExceptionFrom(error);

/// Streams with the browser's `fetch` and a ReadableStream reader, so each chunk reaches the
/// parser the moment it arrives. Same auth as the Dio client: the session's bearer token, and
/// one refresh-and-retry on a 401.
class FetchSseTransport implements SseTransport {
  FetchSseTransport({required this.baseUrl});

  final String baseUrl;

  @override
  Stream<SseEvent> post(String path, Object? body) => _open('POST', path, body); // i18n-ignore

  @override
  Stream<SseEvent> get(String path) => _open('GET', path, null); // i18n-ignore

  Stream<SseEvent> _open(String method, String path, Object? body) {
    final abort = web.AbortController();
    late final StreamController<SseEvent> out;
    out = StreamController<SseEvent>(
      onListen: () => _run(method, path, body, abort, out),
      // Cancelling aborts the request at once, even mid-read.
      onCancel: () => abort.abort(),
    );
    return out.stream;
  }

  Future<void> _run(String method, String path, Object? body, web.AbortController abort, StreamController<SseEvent> out) async {
    try {
      var response = await _fetch(method, path, body, abort);
      if (response.status == 401 && await ApiClient.instance.refreshTokens()) {
        response = await _fetch(method, path, body, abort);
      }
      if (response.status >= 400) {
        final text = (await response.text().toDart).toDart;
        throw SseHttpException(response.status, _messageOf(text));
      }
      final stream = response.body;
      if (stream == null) return;
      final reader = stream.getReader() as web.ReadableStreamDefaultReader;
      final parser = SseParser();
      final decoded = StringBuffer();
      final utf8Sink = utf8.decoder.startChunkedConversion(StringConversionSink.fromStringSink(decoded));
      while (!out.isClosed) {
        final result = await reader.read().toDart;
        if (result.done) break;
        final value = result.value;
        if (value == null) continue;
        utf8Sink.add((value as JSUint8Array).toDart);
        final text = decoded.toString();
        decoded.clear();
        for (final e in parser.add(text)) {
          if (!out.isClosed) out.add(e);
        }
      }
      utf8Sink.close();
      parser.close();
    } catch (e, st) {
      if (out.isClosed || abort.signal.aborted) return;
      out.addError(e is SseHttpException || e is ApiException ? e : ApiException(offlineMessage), st);
    } finally {
      if (!out.isClosed) await out.close();
    }
  }

  Future<web.Response> _fetch(String method, String path, Object? body, web.AbortController abort) async {
    final headers = web.Headers()..append('Accept', 'text/event-stream'); // i18n-ignore
    final send = method != 'GET'; // i18n-ignore
    if (send) headers.append('Content-Type', 'application/json'); // i18n-ignore
    final token = AuthSession.instance.accessToken;
    if (token != null && token.isNotEmpty) headers.append('Authorization', 'Bearer $token'); // i18n-ignore
    try {
      final response = await web.window
          .fetch(
            '$baseUrl$path'.toJS,
            send
                ? web.RequestInit(method: method, headers: headers, body: jsonEncode(body).toJS, signal: abort.signal, cache: 'no-store') // i18n-ignore
                : web.RequestInit(method: method, headers: headers, signal: abort.signal, cache: 'no-store'), // i18n-ignore
          )
          .toDart;
      ConnectionStatus.instance.reached();
      return response;
    } catch (_) {
      if (abort.signal.aborted) rethrow;
      ConnectionStatus.instance.lost();
      throw ApiException(offlineMessage);
    }
  }

  static String _messageOf(String text) {
    try {
      final decoded = jsonDecode(text);
      if (decoded is Map && decoded['error'] is String) return decoded['error'] as String;
      if (decoded is Map && decoded['message'] is String) return decoded['message'] as String;
    } on FormatException {
      // Not JSON.
    }
    return text;
  }
}
