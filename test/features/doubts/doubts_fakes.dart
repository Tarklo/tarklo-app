import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:tarklo/api/api.dart';

class Call {
  Call(this.method, this.path, this.query, this.body);

  final String method;
  final String path;
  final Map<String, dynamic> query;
  final Object? body;
}

typedef Handler = Object? Function(Call call);

/// Answers from a route table (`'GET /doubts'`). A handler may return [Fail] for an error status
/// or [Fail.offline] for no connection. Unknown routes are 404.
class DoubtsFakeServer implements HttpClientAdapter {
  DoubtsFakeServer(this.routes);

  final Map<String, Handler> routes;
  final List<Call> calls = [];

  List<Call> callsTo(String method, String path) => [
    for (final c in calls)
      if (c.method == method && c.path == path) c,
  ];

  TarkloApi api() => TarkloApi(
    dio: Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = this,
  );

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final path = Uri.parse(options.path).path;
    final body = options.data is String ? jsonDecode(options.data as String) : options.data;
    final call = Call(options.method, path, options.queryParameters, body);
    calls.add(call);
    final handler = routes['${options.method} $path'];
    if (handler == null) return _json({'error': 'Not found'}, 404);
    final out = handler(call);
    if (out is ResponseBody) return out;
    if (out is Fail) {
      if (out.offline) throw DioException.connectionError(requestOptions: options, reason: 'offline');
      return _json({'error': out.message}, out.status);
    }
    if (out == null) return ResponseBody.fromString('', 204);
    return _json(out, 200);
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

class Fail {
  const Fail(this.status, [this.message = 'Nope']) : offline = false;
  const Fail.offline() : status = 0, message = '', offline = true;

  final int status;
  final String message;
  final bool offline;
}

const ts = '2026-11-25T10:00:00Z';

Map<String, Object?> user(String id, String name) => {'id': id, 'name': name, 'initials': name.split(' ').map((w) => w[0]).join()};

Map<String, Object?> whereJson({
  int assignmentId = 7,
  String title = 'Ohm’s law practice',
  int questionId = 31,
  int position = 3,
  String text = 'A 12 V battery drives current through 6 Ω. Find I.',
}) => {'assignmentId': assignmentId, 'assignmentTitle': title, 'questionId': questionId, 'position': position, 'questionText': text};

Map<String, Object?> doubtJson(
  int id,
  String studentId,
  String name, {
  int classId = 1,
  String className = '10 B',
  String status = 'open',
  String kind = 'doubt',
  Map<String, Object?>? where,
  String text = 'Why is it 2 A?',
  String? english,
  List<String> notes = const [],
  bool shareChat = false,
  int? chatId,
}) => {
  'id': id,
  'kind': kind,
  'status': status,
  'student': user(studentId, name),
  'class': {'id': classId, 'name': className, 'subject': 'Physics'},
  'where': where,
  'text': text,
  'language': 'hi',
  'textEnglish': english,
  'doodleNote': notes,
  'shareChat': shareChat,
  'doodleChatId': chatId,
  'messages': 0,
  'createdAt': ts,
  'lastMessageAt': ts,
  'answeredAt': null,
};

Map<String, Object?> classSummary(int id, String name) => {'id': id, 'name': name, 'subject': 'Physics', 'teacher': user('t1', 'Meera Iyer'), 'createdAt': ts};

/// Two groups in 10 B: Q3 with Aarav (twice) and Sana, and a loose doubt from Neel.
DoubtsFakeServer standardServer({List<Map<String, Object?>>? answered, Map<String, Handler> extra = const {}}) {
  final open = [
    doubtJson(1, 's1', 'Aarav Shah', where: whereJson(), english: 'I got 0.5 A.', notes: ['Gave 2 hints on I = V / R.'], shareChat: true, chatId: 90),
    doubtJson(2, 's2', 'Sana Qureshi', where: whereJson()),
    doubtJson(3, 's1', 'Aarav Shah', where: whereJson(), text: 'Still stuck'),
    doubtJson(4, 's3', 'Neel Desai', kind: 'extension', text: 'Can I hand it in tomorrow?'),
  ];
  return DoubtsFakeServer({
    'GET /classes': (_) => [classSummary(1, '10 B'), classSummary(2, '10 A')],
    'GET /doubts/stats': (_) => {'open': 4, 'answeredThisWeek': 2, 'medianReplyMinutes': 42, 'settledByDoodle': null},
    'GET /doubts/groups': (_) => [
      {
        'key': 'class-1-question-31',
        'class': {'id': 1, 'name': '10 B'},
        'where': whereJson(),
        'count': 3,
        'students': [user('s1', 'Aarav Shah'), user('s2', 'Sana Qureshi')],
        'doubtIds': [1, 2, 3],
      },
      {
        'key': 'class-1',
        'class': {'id': 1, 'name': '10 B'},
        'where': null,
        'count': 1,
        'students': [user('s3', 'Neel Desai')],
        'doubtIds': [4],
      },
    ],
    'GET /doubts': (c) => c.query['status'] == 'answered' ? (answered ?? [doubtJson(9, 's4', 'Om Chavan', status: 'answered', text: 'Unit of resistivity?')]) : open,
    'GET /doubts/1': (_) => {
      ...doubtJson(1, 's1', 'Aarav Shah', where: whereJson(), shareChat: true, chatId: 90),
      'thread': <Object>[],
      'chat': [
        {'id': 1, 'role': 'student', 'text': 'R total 6 ohm aaya', 'hint': null, 'createdAt': ts},
        {'id': 2, 'role': 'doodle', 'text': 'Ab formula likho: I = ? / ?', 'hint': 1, 'createdAt': ts},
      ],
    },
    'GET /doubts/2': (_) => {...doubtJson(2, 's2', 'Sana Qureshi', where: whereJson()), 'thread': <Object>[], 'chat': <Object>[]},
    'POST /doubts/1/messages': (_) => null,
    'POST /doubts/2/messages': (_) => null,
    'POST /doubts/in-class': (_) => null,
    'POST /doubts/reply-all': (_) => null,
    // Folio's agents and a chat for practice sets.
    'POST /folio/agents/doubt_groups': (_) => {
      'summary': 'They divide R by V instead of V by R.',
      'stuckStep': 'Rearranging V = I R for I',
      'reteach': 'Rearrange V = I R before putting numbers in.',
    },
    'POST /folio/agents/doubt_reply': (_) => {'reply': 'Start from V = I R and divide both sides by R.', 'suggestsPractice': false},
    'POST /folio/chats': (_) => {'id': 70, 'title': 'Practice', 'context': <Object>[], 'preview': '', 'lastMessageAt': ts, 'createdAt': ts},
    'POST /folio/chats/70/messages/stream': (_) => ResponseBody.fromString(
      'event: done\ndata: ${jsonEncode({'id': 2, 'role': 'folio', 'text': 'Building it now. It will show up in this chat and your bell.', 'steps': <String>[], 'card': null, 'sources': <String>[], 'createdAt': ts})}\n\n',
      200,
      headers: {
        Headers.contentTypeHeader: ['text/event-stream'],
      },
    ),
    ...extra,
  });
}
