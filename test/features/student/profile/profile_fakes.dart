// A fake server for the student Profile tests: JSON shaped like CONTRACT2 §6.

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:tarklo/api/api.dart';

typedef Handler = FutureOr<Object?> Function(RequestOptions o);

class FakeServer implements HttpClientAdapter {
  FakeServer(this.routes);

  final Map<String, Handler> routes;
  final List<RequestOptions> requests = [];

  List<String> get calls => [for (final r in requests) '${r.method} ${r.path}${r.queryParameters.isEmpty ? '' : ' ${r.queryParameters}'}'];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    requests.add(options);
    final handler = routes['${options.method} ${options.path}'];
    if (handler == null) return json({'error': 'Not found'}, 404);
    final body = await handler(options);
    if (body is ResponseBody) return body;
    return body == null ? ResponseBody.fromString('', 204) : json(body);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody json(Object? data, [int status = 200]) => ResponseBody.fromString(
  jsonEncode(data),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

/// A 500 the client turns into an ApiException.
ResponseBody serverError() => json({'error': 'boom'}, 500);

TarkloApi apiFor(FakeServer server) => TarkloApi(
  dio: Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = server,
);

const classesJson = [
  {'id': 1, 'name': '10 B Physics', 'subject': 'Physics'},
  {'id': 2, 'name': '10 B Maths', 'subject': 'Maths'},
  {'id': 3, 'name': '10 B Chemistry', 'subject': 'Chemistry'},
];

final today = DateTime(2026, 12, 2);

Map<String, Object?> progressJson({int? classId}) => {
  'classes': classesJson,
  'average': classId == 1 ? 72.0 : 74.0,
  'averageChange': classId == 2 ? -2.0 : 6.0,
  'onTime': {'onTime': 9, 'total': 10, 'missed': 1},
  'streak': {'current': 4, 'best': 11},
  'marks': [
    for (final (i, (t, p)) in [('Refraction worksheet', 80), ('Acids quiz', 82), ('Polynomials test', 70), ('Lens formula practice', 70)].indexed)
      {'assignmentId': 10 + i, 'title': t, 'dueAt': '2026-11-${20 + i}T12:00:00Z', 'percent': p},
  ],
  'ownAverage': 75.5,
  'chapters': [
    {'bankId': 1, 'name': 'Ray diagrams', 'classId': 1, 'subject': 'Physics', 'percent': 48.0},
    {'bankId': 2, 'name': 'Quadratic equations', 'classId': 2, 'subject': 'Maths', 'percent': 62.0},
    {'bankId': 3, 'name': 'Electricity', 'classId': 1, 'subject': 'Physics', 'percent': 78.0},
  ],
  'lostMarks': [
    {'type': 'subjective', 'lost': 6, 'possible': 20},
    {'type': 'nat', 'lost': 3, 'possible': 10},
    {'type': 'mcq', 'lost': 0, 'possible': 8},
  ],
  'missedPoints': [
    {'text': 'States the unit', 'count': 3},
    {'text': 'Draws the normal', 'count': 1},
  ],
  'activity': [
    for (var d = 0; d < 56; d++) {'date': _date(today.subtract(Duration(days: 55 - d))), 'count': d % 3},
  ],
  'goal': null,
  'doodleMinutes': null,
};

String _date(DateTime d) => '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

Map<String, Object?> settingsJson({int? goal = 80, bool weekly = true}) => {
  'firstName': 'Aarav',
  'lastName': 'Shah',
  'classmateName': 'Aarav S.',
  'phone': '+91 98765 43210',
  'board': 'CBSE',
  'language': 'hi',
  'doodleSpeed': 'normal',
  'englishLines': true,
  'notifications': {'newHomework': true, 'dueTomorrow': true, 'marks': true, 'doubtReplies': true, 'quietFrom': '21:30', 'quietTo': '07:00'},
  'privacy': {'teachersSeeDoodleChats': false, 'classmatesSeeFullName': false},
  'goal': goal == null ? null : {'targetPercent': goal},
  'family': {'weeklySummary': weekly},
};

const guardiansJson = [
  {'id': 1, 'name': 'Rajesh Shah', 'relation': 'Father', 'contact': '+91 98000 00210', 'code': 'K4X92Q', 'linked': true, 'createdAt': '2026-11-01T10:00:00Z'},
];

/// Merges a PUT /me/settings body into [current] and returns it.
Map<String, Object?> applyPatch(Map<String, Object?> current, RequestOptions o) {
  final body = o.data is String ? jsonDecode(o.data as String) as Map<String, Object?> : Map<String, Object?>.from(o.data as Map);
  current.addAll(body);
  return current;
}

Map<String, Handler> progressRoutes({Map<String, Object?>? settings}) {
  final s = settings ?? settingsJson();
  return {
    'GET /me/progress': (o) => progressJson(classId: o.queryParameters['classId'] as int?),
    'GET /me/settings': (_) => s,
    'PUT /me/settings': (o) => applyPatch(s, o),
    'GET /me/guardians': (_) => guardiansJson,
  };
}

Map<String, Handler> profileRoutes({Map<String, Object?>? settings, List<Map<String, Object?>>? guardians}) {
  final s = settings ?? settingsJson();
  final g = guardians ?? [for (final x in guardiansJson) Map<String, Object?>.from(x)];
  var nextId = 10;
  return {
    'GET /me/settings': (_) => s,
    'PUT /me/settings': (o) => applyPatch(s, o),
    'GET /me/guardians': (_) => g,
    'POST /me/guardians': (o) {
      final body = Map<String, Object?>.from(o.data as Map);
      final made = {...body, 'id': nextId++, 'code': 'H7K2PZ', 'linked': false, 'createdAt': '2026-11-26T10:00:00Z'};
      g.add(made);
      return made;
    },
    'DELETE /me/guardians/1': (_) {
      g.removeWhere((x) => x['id'] == 1);
      return null;
    },
    'GET /me/export': (_) => {
      'profile': {'firstName': 'Aarav'},
    },
  };
}
