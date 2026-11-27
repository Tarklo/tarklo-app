import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:tarklo/api/api.dart';

/// Answers requests by "METHOD /path"; records every request.
class FakeServer implements HttpClientAdapter {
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
    if (result is FakeError) {
      if (result.status == 0) throw DioException.connectionError(requestOptions: options, reason: 'offline');
      return _json({'error': result.message}, result.status);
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

class FakeError {
  const FakeError(this.status, [this.message = 'failed']);

  /// 0 = no connection.
  final int status;
  final String message;
}

TarkloApi fakeApi(FakeServer server) => TarkloApi(
  dio: Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = server,
);

Map<String, Object?> questionJson(
  int id, {
  String type = 'mcq',
  int points = 1,
  String difficulty = 'easy',
  int bankId = 1,
  String text = 'Question',
  List<String>? options,
  int? answerIndex,
}) => {
  'type': type,
  'id': id,
  'bankId': bankId,
  'bankName': "Ohm's law",
  'text': '$text $id',
  'points': points,
  'difficulty': difficulty,
  'tags': <String>[],
  'options': options ?? (type == 'mcq' || type == 'msq' ? ['A', 'B', 'C', 'D'] : <String>[]),
  'answerIndex': answerIndex ?? (type == 'mcq' ? 1 : null),
  'answerIndices': type == 'msq' ? [0, 2] : <int>[],
  'answer': type == 'nat' ? '6 V' : null,
  'idealAnswer': type == 'subjective' ? 'Ideal' : null,
  'criteria': <String>[],
  'hasVariables': false,
  'updatedAt': '2026-11-20T10:00:00Z',
};

QuestionSummary question(int id, {String type = 'mcq', int points = 1, String difficulty = 'easy'}) =>
    QuestionSummary.fromJson(questionJson(id, type: type, points: points, difficulty: difficulty));

Map<String, Object?> summaryJson(int id, {String status = 'draft', String title = 'Paper', int target = 40}) => {
  'id': id,
  'title': '$title $id',
  'classLabel': '10 B',
  'subject': 'Physics',
  'durationMinutes': 90,
  'targetMarks': target,
  'totalMarks': 0,
  'questionCount': 0,
  'status': status,
  'hasSetB': false,
  'createdAt': '2026-11-20T10:00:00Z',
  'updatedAt': '2026-11-20T10:00:00Z',
};

/// A paper detail; [sections] are lists of question JSON for A, B and C.
Map<String, Object?> detailJson(int id, {String status = 'draft', List<List<Map<String, Object?>>>? sections, bool hasSetB = false, int target = 40, String title = 'Paper'}) {
  final secs = sections ?? [[], [], []];
  const names = [('Section A', 'Objective questions'), ('Section B', 'Short answers'), ('Section C', 'Long answers')];
  final items = secs.expand((s) => s).toList();
  final total = items.fold<int>(0, (n, q) => n + (q['points'] as int));
  return {
    ...summaryJson(id, status: status, target: target, title: title),
    'hasSetB': hasSetB,
    'totalMarks': total,
    'questionCount': items.length,
    'instructions': '',
    'sections': [
      for (var i = 0; i < secs.length; i++) {'name': names[i].$1, 'note': names[i].$2, 'marks': secs[i].fold<int>(0, (n, q) => n + (q['points'] as int)), 'items': secs[i]},
    ],
    'difficulty': {'easy': total, 'medium': 0, 'hard': 0},
    'estimatedMinutes': (total * 2.2).round(),
  };
}

/// Echoes `PUT /papers/{id}/sections` back as a detail built from [bank].
Object? Function(RequestOptions o) echoSections(int id, Map<int, Map<String, Object?>> bank, {String status = 'draft', int target = 40, String title = 'Paper'}) => (o) {
  final body = o.data as Map<String, dynamic>;
  final sections = [
    for (final s in body['sections'] as List) [for (final ref in (s as Map)['items'] as List) bank[(ref as Map)['questionId']]!],
  ];
  return detailJson(id, status: status, sections: sections, target: target, title: title);
};

// ---- The new types and groups ----

Map<String, Object?> _base(int id, String type, String text, {int points = 2, String difficulty = 'medium', String working = 'none'}) => {
  ...questionJson(id, type: type, points: points, difficulty: difficulty),
  'text': text,
  'options': <String>[],
  'answerIndex': null,
  'working': {'policy': working, 'methodMarks': 0},
};

Map<String, Object?> fillBlankJson(int id, {String working = 'none'}) => {
  ..._base(id, 'fill_blank', 'The SI unit of current is the {{1}}, and resistance is measured in {{2}}.', working: working),
  'blanks': [
    {
      'id': 1,
      'kind': 'text',
      'accepted': ['ampere'],
    },
    {
      'id': 2,
      'kind': 'text',
      'accepted': ['ohm', 'ohms'],
    },
  ],
};

Map<String, Object?> matchJson(int id, {bool matrix = false}) => {
  ..._base(id, 'match', 'Match each quantity in List I with its SI unit in List II.', points: 3),
  'left': ['Current', 'Potential difference', 'Power'],
  'right': ['watt', 'ohm', 'ampere', 'volt'],
  'pairs': matrix
      ? [
          [0, 2],
          [1, 3],
          [1, 1],
          [2, 0],
        ]
      : [
          [0, 2],
          [1, 3],
          [2, 0],
        ],
  'matchMode': matrix ? 'many_to_many' : 'one_to_one',
};

Map<String, Object?> orderingJson(int id) => {
  ..._base(id, 'ordering', "Put the steps for verifying Ohm's law in order.", points: 3),
  'items': ['Connect the ammeter in series', 'Close the key and note both readings', 'Change the current and repeat', 'Plot V against I'],
};

/// A group of an MCQ (1), a numerical asking for working (2) and a written part with its own
/// difficulty (3, hard). The group itself is medium.
Map<String, Object?> groupJson(int id) {
  final parts = [
    {
      ...questionJson(id * 10 + 1, type: 'mcq', difficulty: ''),
      'text': 'The two resistors carry the same',
      'options': ['current', 'voltage'],
      'answerIndex': 0,
    },
    {..._base(id * 10 + 2, 'nat', 'Find the potential difference across the 4 Ω resistor.', difficulty: '', working: 'required'), 'answer': '4 V'},
    {..._base(id * 10 + 3, 'subjective', 'What happens if the 2 Ω resistor is replaced by a 6 Ω one?', points: 3, difficulty: 'hard'), 'idealAnswer': 'It falls to 0.6 A'},
  ];
  return {
    ...questionJson(id, type: 'group', points: 6, difficulty: 'medium'),
    'text': '',
    'options': <String>[],
    'answerIndex': null,
    'title': 'Series circuit',
    'stimulus': 'A 6 V battery, a 2 Ω and a 4 Ω resistor are in series with an ammeter.',
    'children': [
      for (final (i, p) in parts.indexed) {...p, 'groupId': id, 'position': i + 1},
    ],
  };
}
