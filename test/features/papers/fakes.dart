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
