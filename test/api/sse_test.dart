import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/stream/sse.dart';
import 'package:tarklo/api/stream/sse_transport.dart';

import '../features/folio/folio_fakes.dart';

List<SseEvent> parseAll(Iterable<String> chunks) {
  final p = SseParser();
  return [for (final c in chunks) ...p.add(c)];
}

void main() {
  group('SseParser', () {
    const text = 'event: token\ndata: {"text":"Hel"}\n\nevent: token\ndata: {"text":"lo"}\n\n';

    test('reads events and their JSON', () {
      final events = parseAll([text]);
      expect(events.map((e) => e.event), ['token', 'token']);
      expect(events.map((e) => e.json['text']), ['Hel', 'lo']);
    });

    test('gives the same events however the stream is chunked, even one character at a time', () {
      final whole = parseAll([text]).map((e) => '${e.event}|${e.data}').toList();
      final byChar = parseAll(text.split('')).map((e) => '${e.event}|${e.data}').toList();
      final odd = parseAll([text.substring(0, 7), text.substring(7, 30), text.substring(30)]).map((e) => '${e.event}|${e.data}').toList();
      expect(byChar, whole);
      expect(odd, whole);
    });

    test('CRLF and CR line ends work, also when a CRLF is split across chunks', () {
      final events = parseAll(['event: step\r', '\ndata: {"text":"a"}\r\n\r', '\nevent: done\rdata: {}\r\r']);
      expect(events.map((e) => e.event), ['step', 'done']);
      expect(events.first.json['text'], 'a');
    });

    test('joins multi-line data with newlines and strips one leading space', () {
      final e = parseAll(['data: line one\ndata:line two\ndata:  indented\n\n']).single;
      expect(e.event, 'message');
      expect(e.data, 'line one\nline two\n indented');
    });

    test('skips comments and pings, and lines without data dispatch nothing', () {
      final events = parseAll([': ping\n\n', 'event: token\n\n', ':keepalive\nevent: token\ndata: {"text":"x"}\n\n']);
      expect(events, hasLength(1));
      expect(events.single.json['text'], 'x');
    });

    test('an event cut off without its blank line is dropped', () {
      final p = SseParser();
      expect(p.add('event: token\ndata: {"text":"x"}\n'), isEmpty);
      p.close();
      expect(p.add('\n'), isEmpty);
    });

    test('a multi-byte character split across network chunks decodes whole', () async {
      final bytes = utf8.encode('event: token\ndata: {"text":"नमस्ते"}\n\n');
      final events = await sseEvents(Stream.fromIterable([for (final b in bytes) [b]])).toList();
      expect(events.single.json['text'], 'नमस्ते');
    });
  });

  group('streaming through Dio', () {
    Dio dioWith(FolioFakeServer server) => Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = server;

    test('events arrive one by one, as the server writes them', () async {
      final server = FolioFakeServer()
        ..on(
          'POST /x',
          (_) => sseBody([sse('token', {'text': 'a'}), sse('token', {'text': 'b'}), ': ping\n\n', sse('done', {})], gap: const Duration(milliseconds: 20)),
        );
      final times = <int>[];
      final watch = Stopwatch()..start();
      final events = <String>[];
      await for (final e in DioSseTransport(dioWith(server)).post('/x', {'q': 1})) {
        events.add(e.event);
        times.add(watch.elapsedMilliseconds);
      }
      expect(events, ['token', 'token', 'done']);
      // Not buffered: the first token came well before the last event.
      expect(times.last - times.first, greaterThanOrEqualTo(30));
      expect(server.requests.single.headers['Accept'], 'text/event-stream');
    });

    test('an error status before any event throws with the status', () async {
      final server = FolioFakeServer()..on('POST /x', (_) => const FakeFailure(403));
      expect(DioSseTransport(dioWith(server)).post('/x', null).toList(), throwsA(isA<SseHttpException>().having((e) => e.statusCode, 'status', 403)));
    });

    test('no connection is the usual offline ApiException', () async {
      final server = FolioFakeServer()..on('POST /x', (_) => const FakeFailure(0));
      expect(DioSseTransport(dioWith(server)).post('/x', null).toList(), throwsA(isA<ApiException>()));
    });

    test('cancelling stops reading the response', () async {
      var pulled = 0;
      Stream<Uint8List> body() async* {
        for (var i = 0; i < 100; i++) {
          pulled++;
          await Future<void>.delayed(const Duration(milliseconds: 5));
          yield Uint8List.fromList(utf8.encode(sse('token', {'text': '$i'})));
        }
      }

      final server = FolioFakeServer()..on('POST /x', (_) => ResponseBody(body(), 200));
      final first = await DioSseTransport(dioWith(server)).post('/x', null).first;
      expect(first.json['text'], '0');
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(pulled, lessThan(10));
    });
  });

  group('typed chat events', () {
    test('map every event name, and skip unknown ones', () async {
      final raw = Stream.fromIterable([
        SseEvent('message', jsonEncode({'id': 1, 'role': 'teacher', 'text': 'hi', 'createdAt': '2026-11-29T10:00:00Z'})),
        SseEvent('token', jsonEncode({'text': 'He'})),
        SseEvent('step', jsonEncode({'text': 'Looked at 9B'})),
        SseEvent('card', jsonEncode({'kind': 'plan', 'items': <Object>[]})),
        SseEvent('needs_confirmation', jsonEncode({'actionId': 'a1', 'readBack': 'Release the test?'})),
        SseEvent('escalation', jsonEncode({'summary': 'Ask Ms Iyer'})),
        SseEvent('something_new', '{}'),
        SseEvent('done', jsonEncode({'id': 2, 'role': 'folio', 'text': 'Hello', 'createdAt': '2026-11-29T10:00:01Z'})),
        SseEvent('error', jsonEncode({'code': 'ai_unavailable'})),
      ]);
      final events = await typedChatStream(raw, ChatMessage.fromJson).toList();
      expect(events.map((e) => e.runtimeType.toString().split('<').first), [
        'StreamMessage',
        'StreamToken',
        'StreamStep',
        'StreamCard',
        'StreamNeedsConfirmation',
        'StreamEscalation',
        'StreamDone',
        'StreamError',
      ]);
      expect((events.last as StreamError).unavailable, isTrue);
      expect((events[6] as StreamDone<ChatMessage>).message.text, 'Hello');
    });
  });
}
