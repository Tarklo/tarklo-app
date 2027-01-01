import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:tarklo/api/api.dart';

/// Answers requests from a handler and records them.
class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.respond);

  final Future<ResponseBody> Function(RequestOptions options) respond;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) {
    requests.add(options);
    return respond(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody jsonBody(Object? data, [int status = 200]) => ResponseBody.fromString(
  jsonEncode(data),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

const assignmentId = 7;

/// Questions of every type; 105 and 106 are parts (a) and (b) of one group.
List<Map<String, dynamic>> questions({Map<int, Map<String, dynamic>> drafts = const {}}) {
  Map<String, dynamic> q(int id, int pos, String type, String text, int points, [Map<String, dynamic> extra = const {}]) => {
    'id': id,
    'position': pos,
    'type': type,
    'text': text,
    'points': points,
    'working': {'policy': 'none', 'methodMarks': 0},
    'draft': drafts[id],
    ...extra,
  };
  return [
    q(101, 1, 'mcq', 'The SI unit of resistance is', 1, {
      'options': [
        {'index': 0, 'text': 'volt'},
        {'index': 1, 'text': 'ohm'},
        {'index': 2, 'text': 'ampere'},
      ],
    }),
    q(102, 2, 'fill_blank', 'Current is measured with an {{1}} in {{2}}.', 2, {
      'blankIds': [1, 2],
    }),
    q(103, 3, 'nat', 'A 12 V battery drives 0.5 A through a lamp. Find its resistance.', 2, {
      'working': {'policy': 'optional', 'methodMarks': 1},
    }),
    q(104, 4, 'match', 'Match each quantity with its unit.', 2, {
      'left': ['Current', 'Power'],
      'right': [
        {'index': 1, 'text': 'watt'},
        {'index': 0, 'text': 'ampere'},
      ],
      'matchMode': 'one_to_one',
    }),
    q(105, 5, 'mcq', 'The two resistors carry the same', 1, {
      'groupId': 9,
      'groupTitle': 'Series circuit',
      'stimulus': 'A 6 V battery and two resistors in series.',
      'part': 'a',
      'options': [
        {'index': 0, 'text': 'current'},
        {'index': 1, 'text': 'voltage'},
      ],
    }),
    q(106, 6, 'subjective', 'Find the potential difference across the 4 Ω resistor.', 2, {
      'groupId': 9,
      'groupTitle': 'Series circuit',
      'stimulus': 'A 6 V battery and two resistors in series.',
      'part': 'b',
    }),
    q(107, 7, 'ordering', 'Put the steps in order.', 2, {
      'items': [
        {'index': 2, 'text': 'Plot V against I'},
        {'index': 0, 'text': 'Connect the meters'},
        {'index': 1, 'text': 'Note both readings'},
      ],
    }),
  ];
}

Map<String, dynamic> detailJson({
  Map<int, Map<String, dynamic>> drafts = const {},
  Map<String, dynamic>? submission,
  bool doodleHints = true,
  String status = 'todo',
  double? score,
  double? percent,
}) => {
  'id': assignmentId,
  'classId': 3,
  'className': '10 B',
  'title': 'Electricity · test 3',
  'dueAt': '2026-12-04T18:00:00Z',
  'points': 12,
  'questionCount': 7,
  'status': status,
  'score': score,
  'percent': percent,
  'kind': 'test',
  'teacherName': 'Ms Iyer',
  'classSubject': 'Physics',
  'doodleHints': doodleHints,
  'questions': questions(drafts: drafts),
  'submission': submission,
  'answerKey': <dynamic>[],
};

Map<String, dynamic> releasedSubmission() => {
  'submittedAt': '2026-11-30T10:00:00Z',
  'released': true,
  'note': 'Good work on units.',
  'answers': [
    {
      'questionId': 101,
      'response': {'choice': 1},
      'score': 1,
      'isCorrect': true,
    },
    {
      'questionId': 103,
      'response': {'value': '6 Ω'},
      'score': 0,
      'isCorrect': false,
      'feedback': 'Check R = V / I.',
    },
    {
      'questionId': 106,
      'response': {'text': 'V = 4 V'},
      'score': 1,
      'criteria': [
        {'text': 'Found the current', 'points': 1, 'met': true},
        {'text': 'Showed the working', 'points': 1, 'met': false},
      ],
    },
  ],
};

/// A fake Tarklo server for the student's work and the question with Doodle.
class FakeWorkServer {
  FakeWorkServer({Map<String, dynamic>? detail}) : detail = detail ?? detailJson();

  Map<String, dynamic> detail;
  int saveStatus = 200;
  bool offline = false;
  List<Map<String, dynamic>> chats = [];
  List<Map<String, dynamic>> chatMessages = [];
  List<Map<String, dynamic>> doubts = [];
  List<Map<String, dynamic>> thread = [];

  late final FakeAdapter adapter = FakeAdapter(_respond);
  late final TarkloApi api = TarkloApi(
    dio: Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = adapter,
  );

  List<RequestOptions> get requests => adapter.requests;

  List<RequestOptions> where(String method, String path) => [
    for (final r in requests)
      if (r.method == method && r.path == path) r,
  ];

  List<RequestOptions> saves() => [
    for (final r in requests)
      if (r.method == 'PUT' && r.path.startsWith('/me/assignments/$assignmentId/answers/')) r,
  ];

  static const _now = '2026-11-26T10:00:00Z';

  Map<String, dynamic> _doubt(int id, Map<String, dynamic> body) => {
    'id': id,
    'kind': body['kind'] ?? 'doubt',
    'status': thread.any((m) => m['role'] == 'teacher') ? 'answered' : 'open',
    'student': {'id': 's1', 'name': 'Aarav Shah', 'initials': 'AS'},
    'class': {'id': 3, 'name': '10 B'},
    'where': {'assignmentId': body['assignmentId'], 'assignmentTitle': 'Electricity · test 3', 'questionId': body['questionId'], 'position': 1, 'questionText': ''},
    'text': body['text'],
    'doodleNote': body['doodleNote'] ?? <String>[],
    'shareChat': body['shareChat'] ?? false,
    'doodleChatId': body['doodleChatId'],
    'createdAt': _now,
    'lastMessageAt': _now,
  };

  Future<ResponseBody> _respond(RequestOptions o) async {
    if (offline) throw DioException.connectionError(requestOptions: o, reason: 'refused');
    final p = o.path;
    final m = o.method;
    if (m == 'GET' && p == '/me/assignments/$assignmentId') return jsonBody(detail);
    if (m == 'GET' && p == '/me/assignments') {
      return jsonBody([
        {'id': 1, 'classId': 3, 'title': 'Ohm', 'status': 'marked', 'percent': 80, 'dueAt': '2026-11-01T10:00:00Z'},
        {'id': 2, 'classId': 3, 'title': 'Lens', 'status': 'marked', 'percent': 60, 'dueAt': '2026-11-10T10:00:00Z'},
        {'id': 4, 'classId': 5, 'title': 'Maths', 'status': 'marked', 'percent': 30, 'dueAt': '2026-11-12T10:00:00Z'},
        {'id': assignmentId, 'classId': 3, 'title': 'Electricity', 'status': 'marked', 'percent': 50, 'dueAt': '2026-11-20T10:00:00Z'},
      ]);
    }
    if (m == 'PUT' && p.startsWith('/me/assignments/$assignmentId/answers/')) {
      if (saveStatus != 200) return jsonBody({'error': 'Already handed in.'}, saveStatus);
      final id = int.parse(p.split('/').last);
      return jsonBody({'questionId': id, 'savedAt': _now});
    }
    if (m == 'POST' && p == '/me/assignments/$assignmentId/submit') {
      detail = {
        ...detail,
        'status': 'handed_in',
        'submission': {'submittedAt': _now, 'released': false, 'answers': <dynamic>[]},
      };
      return jsonBody(detail);
    }
    if (m == 'POST' && p == '/uploads') return jsonBody({'id': 55, 'name': 'working.jpg', 'mimeType': 'image/jpeg', 'sizeBytes': 2048, 'url': '/api/v1/uploads/55'}, 201);
    if (m == 'POST' && p == '/doubts') {
      final body = Map<String, dynamic>.from(o.data as Map);
      final d = _doubt(90, body);
      doubts.add(d);
      return jsonBody(d, 201);
    }
    if (m == 'GET' && p == '/me/doubts') return jsonBody(doubts);
    if (m == 'GET' && p.startsWith('/doubts/')) {
      final d = doubts.firstWhere((x) => '${x['id']}' == p.split('/').last);
      return jsonBody({...d, 'status': thread.any((t) => t['role'] == 'teacher') ? 'answered' : 'open', 'thread': thread, 'chat': chatMessages});
    }
    if (m == 'GET' && p == '/doodle/chats') return jsonBody(chats);
    if (m == 'POST' && p == '/doodle/chats') {
      final body = Map<String, dynamic>.from(o.data as Map);
      final c = {'id': 40 + chats.length, ...body, 'outcome': '', 'preview': '', 'lastMessageAt': _now, 'createdAt': _now};
      chats.add(c);
      return jsonBody(c, 201);
    }
    if (m == 'GET' && p.startsWith('/doodle/chats/')) {
      final c = chats.firstWhere((x) => '${x['id']}' == p.split('/').last);
      return jsonBody({'chat': c, 'messages': chatMessages});
    }
    if (m == 'POST' && p.endsWith('/messages') && p.startsWith('/doodle/chats/')) {
      final msg = {'id': 500 + chatMessages.length, 'role': 'student', 'text': (o.data as Map)['text'], 'createdAt': _now};
      chatMessages.add(msg);
      return jsonBody({'message': msg, 'reply': null}, 201);
    }
    return jsonBody({'error': 'Not found'}, 404);
  }
}
