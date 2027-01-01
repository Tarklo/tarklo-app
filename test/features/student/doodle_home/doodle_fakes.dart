import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:tarklo/api/api.dart';

/// Answers requests by "METHOD /path" and records every request.
class DoodleFakeServer implements HttpClientAdapter {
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
    return _json(result, options.method == 'POST' ? 201 : 200);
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

class FakeFailure {
  const FakeFailure(this.status);

  /// 0 = no connection.
  final int status;
}

TarkloApi fakeApi(DoodleFakeServer server) => TarkloApi(
  dio: Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = server,
);

String iso(DateTime d) => d.toUtc().toIso8601String();

Map<String, Object?> chatJson(int id, {String title = 'Chat', String kind = 'text', int? assignmentId, int? questionId, String outcome = '', DateTime? at}) => {
  'id': id,
  'title': title,
  'kind': kind,
  'assignmentId': assignmentId,
  'questionId': questionId,
  'outcome': outcome,
  'preview': '',
  'lastMessageAt': iso(at ?? DateTime.now()),
  'createdAt': iso(at ?? DateTime.now()),
};

Map<String, Object?> doodleMessageJson(int id, String text, {String role = 'student', int? hint}) => {
  'id': id,
  'role': role,
  'text': text,
  'hint': hint,
  'createdAt': iso(DateTime.now()),
};

Map<String, Object?> workJson(
  int id,
  String title, {
  String kind = 'worksheet',
  String status = 'todo',
  DateTime? due,
  double? score,
  int points = 10,
  int questions = 5,
  String teacher = 'Ms Iyer',
  String className = '10 B Physics',
  int? fromDoubtId,
}) => {
  'id': id,
  'classId': 7,
  'className': className,
  'title': title,
  'dueAt': due == null ? null : iso(due),
  'points': points,
  'questionCount': questions,
  'status': status,
  'score': score,
  'percent': score == null ? null : score / points * 100,
  'answered': 0,
  'kind': kind,
  'estimatedMinutes': 12,
  'lateUntil': null,
  'teacherName': teacher,
  'classSubject': 'Physics',
  'fromDoubtId': fromDoubtId,
  'note': '',
};

Map<String, Object?> todayJson({String firstName = 'Aarav', Map<String, Object?>? justMarked}) => {
  'firstName': firstName,
  'date': DateTime.now().toIso8601String().substring(0, 10),
  'streak': 3,
  'homework': <Object?>[],
  'justMarked': justMarked,
  'posts': <Object?>[],
  'timetable': <Object?>[],
  'doubts': {'open': 0, 'answered': 0, 'latest': <Object?>[]},
  'week': {'handedIn': 1, 'due': 2, 'average': 70.0},
};

/// Two chats (one from a question), today's overview with a marked piece of work, and homework
/// with a test and a practice set.
DoodleFakeServer standardDoodleServer() {
  final now = DateTime.now();
  final server = DoodleFakeServer();
  var nextChat = 100, nextMessage = 1000;
  server.on(
    'GET /doodle/chats',
    (_) => [
      chatJson(1, title: "Q3 · Ohm's law practice", assignmentId: 11, questionId: 31, outcome: 'Doubt sent to Ms Iyer', at: now),
      chatJson(2, title: 'Explain refraction', at: now.subtract(const Duration(days: 3))),
    ],
  );
  server.on(
    'GET /doodle/chats/1',
    (_) => {
      'chat': chatJson(1, title: "Q3 · Ohm's law practice", assignmentId: 11, questionId: 31, outcome: 'Doubt sent to Ms Iyer', at: now),
      'messages': [doodleMessageJson(1, 'Is it 6 / 12?')],
    },
  );
  server.on('GET /doodle/chats/2', (_) => {'chat': chatJson(2, title: 'Explain refraction', at: now.subtract(const Duration(days: 3))), 'messages': <Object?>[]});
  server.on('POST /doodle/chats', (o) => chatJson(nextChat++, title: (o.data as Map)['title'] as String? ?? 'Chat'));
  server.on('POST /doodle/chats/100/messages', (o) => {'message': doodleMessageJson(nextMessage++, (o.data as Map)['text'] as String), 'reply': null});
  server.on('POST /doodle/chats/2/messages', (o) => {'message': doodleMessageJson(nextMessage++, (o.data as Map)['text'] as String), 'reply': null});
  server.on(
    'GET /me/today',
    (_) => todayJson(
      justMarked: workJson(20, 'Lens formula practice', status: 'marked', score: 7, due: now.subtract(const Duration(days: 2))),
    ),
  );
  server.on(
    'GET /me/assignments',
    (_) => [
      workJson(11, "Ohm's law practice", kind: 'practice', status: 'in_progress', due: now.add(const Duration(days: 1))),
      workJson(12, 'Electricity · test 3', kind: 'test', due: now.add(const Duration(days: 2))),
      workJson(13, 'I = V / R', kind: 'practice_set', due: now.add(const Duration(days: 5)), fromDoubtId: 4),
      workJson(20, 'Lens formula practice', status: 'marked', score: 7, due: now.subtract(const Duration(days: 2))),
    ],
  );
  return server;
}
