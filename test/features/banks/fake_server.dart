import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// A recorded request.
class Call {
  Call(this.method, this.path, this.query, this.body);

  final String method;
  final String path;
  final Map<String, dynamic> query;
  final Object? body;

  @override
  String toString() => '$method $path';
}

typedef Handler = Object? Function(Call call);

/// Answers requests from a route table: `'GET /banks'` → handler returning JSON (or a
/// [Reply] for a status). Unknown routes answer 404.
class FakeServer implements HttpClientAdapter {
  FakeServer(this.routes);

  final Map<String, Handler> routes;
  final List<Call> calls = [];

  Dio dio() => Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = this;

  List<Call> callsTo(String method, String path) => [
    for (final c in calls)
      if (c.method == method && c.path == path) c,
  ];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final path = Uri.parse(options.path).path;
    final call = Call(options.method, path, options.queryParameters, options.data);
    calls.add(call);
    final handler = routes['${options.method} $path'];
    if (handler == null) return _json({'error': 'Not found'}, 404);
    final out = handler(call);
    if (out is Reply) {
      if (out.offline) throw DioException.connectionError(requestOptions: options, reason: 'offline');
      return out.body == null ? ResponseBody.fromString('', out.status) : _json(out.body, out.status);
    }
    return _json(out, options.method == 'POST' && path.startsWith('/banks') ? 201 : 200);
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

class Reply {
  const Reply(this.status, [this.body]) : offline = false;
  const Reply.offline() : status = 0, body = null, offline = true;

  final int status;
  final Object? body;
  final bool offline;
}

const ts = '2026-11-20T10:00:00Z';

Map<String, dynamic> bankJson(
  int id,
  String name, {
  int count = 0,
  Map<String, int>? mix,
  int points = 0,
  String subject = 'Physics',
  String grade = '10',
  List<String> tags = const [],
}) => {
  'id': id,
  'name': name,
  'subject': subject,
  'grade': grade,
  'tags': tags,
  'questionCount': count,
  'typeMix': mix ?? {'mcq': 0, 'msq': 0, 'nat': 0, 'subjective': 0},
  'totalPoints': points,
  'createdAt': ts,
  'updatedAt': ts,
};

Map<String, dynamic> questionJson(
  String type,
  int id,
  int bankId, {
  String text = 'A question',
  int points = 1,
  String difficulty = 'medium',
  List<String> options = const [],
  int? answerIndex,
  List<int> answerIndices = const [],
  String? answer,
  bool hasVariables = false,
  String updatedAt = ts,
}) => {
  'type': type,
  'id': id,
  'bankId': bankId,
  'bankName': 'Bank $bankId',
  'text': text,
  'points': points,
  'difficulty': difficulty,
  'tags': <String>[],
  'options': options,
  'answerIndex': answerIndex,
  'answerIndices': answerIndices,
  'answer': answer,
  'idealAnswer': null,
  'criteria': <String>[],
  'hasVariables': hasVariables,
  'updatedAt': updatedAt,
};
