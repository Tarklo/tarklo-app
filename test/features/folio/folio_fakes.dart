import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:tarklo/api/api.dart';

/// Answers requests by "METHOD /path" and records every request.
class FolioFakeServer implements HttpClientAdapter {
  final Map<String, Object? Function(RequestOptions o)> routes = {};
  final List<RequestOptions> requests = [];

  void on(String route, Object? Function(RequestOptions o) handler) => routes[route] = handler;

  List<RequestOptions> sent(String route) => [
    for (final r in requests)
      if ('${r.method} ${r.path}' == route) r,
  ];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    requests.add(options);
    final handler = routes['${options.method} ${options.path}'];
    if (handler == null) return _json({'error': 'not found'}, 404);
    final result = handler(options);
    if (result is ResponseBody) return result;
    if (result is FakeFailure) {
      if (result.status == 0) throw DioException.connectionError(requestOptions: options, reason: 'offline');
      return _json({'error': 'failed'}, result.status);
    }
    if (result == null) return ResponseBody.fromString('', 204);
    return _json(result, 200);
  }

  @override
  void close({bool force = false}) {}

  static ResponseBody _json(Object? data, int status) => ResponseBody.fromString(
    jsonEncode(data),
    status,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}

/// One SSE event as the server writes it.
String sse(String event, Object data) => 'event: $event\ndata: ${jsonEncode(data)}\n\n';

/// A streaming `text/event-stream` body: each string is one network chunk, [gap] apart.
ResponseBody sseBody(List<String> chunks, {Duration gap = Duration.zero}) {
  Stream<Uint8List> stream() async* {
    for (final c in chunks) {
      if (gap > Duration.zero) await Future<void>.delayed(gap);
      yield Uint8List.fromList(utf8.encode(c));
    }
  }

  return ResponseBody(
    stream(),
    200,
    headers: {
      Headers.contentTypeHeader: ['text/event-stream'],
    },
  );
}

class FakeFailure {
  const FakeFailure(this.status);

  /// 0 = no connection.
  final int status;
}

TarkloApi folioApi(FolioFakeServer server) => TarkloApi(
  dio: Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = server,
);

Map<String, Object?> chatJson(int id, {String title = 'New chat', String preview = '', DateTime? at, List<Map<String, Object?>> context = const []}) => {
  'id': id,
  'title': title,
  'context': context,
  'preview': preview,
  'lastMessageAt': (at ?? DateTime.now()).toUtc().toIso8601String(),
  'createdAt': (at ?? DateTime.now()).toUtc().toIso8601String(),
};

Map<String, Object?> messageJson(int id, String text, {String role = 'teacher', Map<String, Object?>? card, List<String> steps = const [], List<String> sources = const []}) => {
  'id': id,
  'role': role,
  'text': text,
  'steps': steps,
  'card': card,
  'sources': sources,
  'createdAt': DateTime.now().toUtc().toIso8601String(),
};

Map<String, Object?> docJson(int id, String name, {String status = 'uploaded', int size = 2400000, int pages = 0}) => {
  'id': id,
  'name': name,
  'mimeType': 'application/pdf',
  'sizeBytes': size,
  'pages': pages,
  'status': status,
  'createdAt': DateTime.now().toUtc().toIso8601String(),
};

Map<String, Object?> classJson(int id, String name) => {
  'id': id,
  'name': name,
  'subject': 'Physics',
  'tags': <String>[],
  'joinCode': 'ABC234',
  'isOwner': true,
  'teacher': {'id': 't-1', 'name': 'Meera Iyer', 'initials': 'MI'},
  'coTeachers': <Object>[],
  'studentCount': 32,
  'toMarkCount': 0,
  'nextDue': null,
  'studentsPreview': <Object>[],
  'archived': false,
  'createdAt': '2026-06-01T00:00:00Z',
};

/// A server with two chats, one document and one class; sending stores the message and
/// answers `reply: null`, as it does until the Folio service is connected.
FolioFakeServer standardServer() {
  final server = FolioFakeServer();
  var nextChat = 100, nextMsg = 1000, nextDoc = 50;
  server
    ..on(
      'GET /folio/chats',
      (_) => [
        chatJson(1, title: 'Ray diagrams practice for 10 A', preview: 'Who in 10 A should get this first?'),
        chatJson(2, title: 'Marking the refraction worksheet', at: DateTime.now().subtract(const Duration(days: 1))),
      ],
    )
    ..on(
      'GET /folio/chats/1',
      (_) => {
        'chat': chatJson(
          1,
          title: 'Ray diagrams practice for 10 A',
          context: [
            {'kind': 'class', 'id': '7', 'label': '10 A'},
          ],
        ),
        'messages': [
          messageJson(11, 'Can you make 3 short questions on ray diagrams?'),
          messageJson(
            12,
            'Here are three, easiest first.',
            role: 'folio',
            steps: ['Looked at the marks'],
            card: {
              'kind': 'questions',
              'items': [
                {'text': 'Draw the path of a ray through the optical centre.', 'points': 1, 'difficulty': 'easy'},
              ],
            },
          ),
        ],
      },
    )
    ..on('GET /folio/chats/2', (_) => {'chat': chatJson(2, title: 'Marking the refraction worksheet'), 'messages': <Object>[]})
    ..on('POST /folio/chats', (o) => chatJson(nextChat++, context: [for (final c in ((o.data as Map)['context'] as List? ?? const [])) c as Map<String, Object?>]))
    ..on('PUT /folio/chats/1', (o) => chatJson(1, title: ((o.data as Map)['title'] as String?) ?? 'Ray diagrams practice for 10 A'))
    ..on('PUT /folio/chats/2', (o) => chatJson(2, title: ((o.data as Map)['title'] as String?) ?? 'Marking the refraction worksheet'))
    ..on('DELETE /folio/chats/1', (_) => null)
    ..on('GET /folio/documents', (_) => [docJson(5, 'NCERT Physics Ch 10 · Light', status: 'ready', pages: 32)])
    ..on('POST /folio/documents', (o) => docJson(nextDoc++, (o.data as Map)['name'] as String, size: (o.data as Map)['sizeBytes'] as int))
    ..on('DELETE /folio/documents/5', (_) => null)
    ..on('GET /classes', (_) => [classJson(7, '10 A')])
    ..on(
      'GET /home/today',
      (_) => {
        'teacher': {
          'firstName': 'Meera',
          'lastName': 'Iyer',
          'subjects': ['Physics'],
        },
        'date': '2026-11-26',
        'tasks': {'done': 0, 'total': 0, 'minutesLeft': 0},
        'nextUp': null,
        'tomorrow': {'date': '2026-11-27', 'sessions': <Object>[]},
        'needsYou': null,
        'week': {'days': <Object>[], 'estimatedMinutesSaved': 0},
        'counts': {'classes': 1, 'students': 32, 'toMark': 0},
      },
    );
  for (final id in [1, 2]) {
    server.on('POST /folio/chats/$id/messages', (o) => {'message': messageJson(nextMsg++, (o.data as Map)['text'] as String), 'reply': null});
  }
  // Chats made by a first message.
  for (var id = 100; id < 110; id++) {
    server.on('POST /folio/chats/$id/messages', (o) => {'message': messageJson(nextMsg++, (o.data as Map)['text'] as String), 'reply': null});
    server.on('GET /folio/chats/$id', (_) => {'chat': chatJson(id), 'messages': <Object>[]});
  }
  return server;
}
