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

/// A fake Tarklo server for the New assignment flow.
class FakeServer {
  FakeServer({this.failClasses = false, this.assignStatus = 201, this.assignError});

  bool failClasses;
  int assignStatus;

  /// What `GET /questions` returns.
  List<Map<String, dynamic>> bankQuestions = [question(21, 'nat', 'Find the power of a lens of focal length 50 cm.', 2)];
  String? assignError;

  late final FakeAdapter adapter = FakeAdapter(_respond);
  late final TarkloApi api = TarkloApi(
    dio: Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = adapter,
  );

  List<RequestOptions> get requests => adapter.requests;

  RequestOptions lastRequest(String method, String path) => requests.lastWhere((r) => r.method == method && r.path == path);

  Future<ResponseBody> _respond(RequestOptions o) async {
    final path = o.path;
    if (o.method == 'GET' && path == '/classes') {
      if (failClasses) throw DioException.connectionError(requestOptions: o, reason: 'refused');
      return jsonBody([klass(3, '10 B', 14), klass(4, '10 A', 12)]);
    }
    if (o.method == 'GET' && path == '/papers') return jsonBody([paperSummary]);
    if (o.method == 'GET' && path == '/papers/5') return jsonBody(paperDetail);
    if (o.method == 'GET' && path == '/banks') return jsonBody([bank]);
    if (o.method == 'GET' && path == '/questions') return jsonBody(bankQuestions);
    if (o.method == 'GET' && path == '/assignments/past') return jsonBody([past]);
    if (o.method == 'POST' && path == '/assignments') {
      if (assignError != null) return jsonBody({'error': assignError}, assignStatus);
      final body = o.data as Map<String, dynamic>;
      final ids = (body['classIds'] as List).cast<int>();
      return jsonBody([
        for (final id in ids)
          {
            'id': 100 + id,
            'classId': id,
            'className': id == 3 ? '10 B' : '10 A',
            'title': body['title'],
            'dueAt': body['dueAt'],
            'status': body['status'] == 'assigned' ? 'coming_up' : 'draft',
            'studentCount': id == 3 ? 14 : 12,
            'createdAt': '2026-11-26T10:00:00Z',
          },
      ], assignStatus);
    }
    if (o.method == 'POST' && path == '/papers') return jsonBody({...paperDetail, 'id': 9}, 201);
    return jsonBody({'error': 'Not found'}, 404);
  }
}

Map<String, dynamic> klass(int id, String name, int students) => {
  'id': id,
  'name': name,
  'subject': 'Physics',
  'studentCount': students,
  'teacher': {'id': 'u1', 'name': 'Meera Iyer', 'initials': 'MI'},
  'nextDue': null,
  'createdAt': '2026-08-01T10:00:00Z',
};

Map<String, dynamic> question(int id, String type, String text, int points, {List<String> options = const []}) => {
  'type': type,
  'id': id,
  'bankId': 1,
  'bankName': "Ohm's law",
  'text': text,
  'points': points,
  'difficulty': 'Easy',
  'options': options,
  'updatedAt': '2026-11-20T10:00:00Z',
};

/// A question group with its parts (positions 1..n).
Map<String, dynamic> groupJson(int id, String title, String stimulus, List<Map<String, dynamic>> parts) => {
  'type': 'group',
  'id': id,
  'bankId': 1,
  'bankName': "Ohm's law",
  'text': '',
  'title': title,
  'stimulus': stimulus,
  'points': parts.fold<int>(0, (n, p) => n + (p['points'] as int)),
  'difficulty': 'medium',
  'children': [
    for (final (i, p) in parts.indexed) {...p, 'groupId': id, 'position': i + 1},
  ],
  'updatedAt': '2026-11-20T10:00:00Z',
};

final paperSummary = {
  'id': 5,
  'title': "Ohm's law quiz",
  'questionCount': 2,
  'totalMarks': 3,
  'status': 'ready',
  'createdAt': '2026-11-01T10:00:00Z',
  'updatedAt': '2026-11-02T10:00:00Z',
};

final paperDetail = {
  ...paperSummary,
  'instructions': 'Show your working.',
  'sections': [
    {
      'name': 'Section A',
      'note': 'Objective questions',
      'marks': 3,
      'items': [
        question(11, 'mcq', 'Which instrument is connected in series to measure current?', 1, options: ['Ammeter', 'Voltmeter']),
        question(12, 'nat', 'A wire of 12 Ω carries 0.5 A. Find the potential difference.', 2),
      ],
    },
  ],
};

final bank = {'id': 1, 'name': "Ohm's law", 'questionCount': 5, 'createdAt': '2026-11-01T10:00:00Z', 'updatedAt': '2026-11-02T10:00:00Z'};

final past = {
  'id': 40,
  'title': "Ohm's law quiz",
  'classId': 3,
  'className': '10 B',
  'dueAt': '2026-11-18T18:29:00Z',
  'studentCount': 14,
  'questions': [
    {
      'questionId': 400,
      'type': 'mcq',
      'sourceQuestionId': 11,
      'bankId': 1,
      'bankName': "Ohm's law",
      'text': 'Which instrument is connected in series to measure current?',
      'points': 1,
      'difficulty': 'easy',
      'answered': 14,
      'correctRate': 85.7,
    },
  ],
};
