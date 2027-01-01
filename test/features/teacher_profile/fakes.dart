// A fake server for the teacher Profile tests: it keeps the settings and merges each PUT the way
// the real server does, so a test can read back what the page saved.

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

  List<String> get calls => [for (final r in requests) '${r.method} ${r.path}'];

  /// The body of every PUT /me/settings, in order.
  List<Map<String, Object?>> get settingsPuts => [for (final r in requests.where((r) => r.method == 'PUT' && r.path == '/me/settings')) r.data as Map<String, Object?>];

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

ResponseBody serverError() => json({'error': 'boom'}, 500);

TarkloApi apiFor(FakeServer server) => TarkloApi(
  dio: Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = server,
);

/// What GET /me/settings returns for a teacher with the defaults.
Map<String, Object?> teacherSettingsJson() => {
  'firstName': 'Meera',
  'lastName': 'Iyer',
  'classmateName': 'Meera',
  'phone': '+91 98765 43210',
  'board': 'CBSE',
  'language': 'en',
  'doodleSpeed': 'normal',
  'englishLines': true,
  'notifications': {'newHomework': true, 'dueTomorrow': true, 'marks': true, 'doubtReplies': true, 'quietFrom': '21:00', 'quietTo': '07:00'},
  'privacy': {'teachersSeeDoodleChats': false, 'classmatesSeeFullName': false},
  'goal': null,
  'family': {'weeklySummary': false},
  'teacher': {
    'displayName': '',
    'bio': 'Physics, Classes 9 and 10.',
    'paperFormat': 'sections',
    'roundMarks': 'whole',
    'lateWork': 'seven_days',
    'folio': {'language': 'en', 'voiceSpeed': 'normal', 'draftMarks': true, 'groupDoubts': true, 'readDocuments': true},
    'notifications': {
      'channels': {
        'homeworkHandedIn': {'app': true, 'email': false},
        'studentsJoined': {'app': true, 'email': true},
        'classComments': {'app': true, 'email': false},
        'folioDraftedMarks': {'app': true, 'email': true},
        'extensionRequests': {'app': true, 'email': true},
        'markQuestions': {'app': true, 'email': true},
        'doubtsDigest': {'app': true, 'email': true},
        'urgentDoubts': {'app': true, 'email': false},
        'weeklySummary': {'app': false, 'email': true},
        'productNews': {'app': false, 'email': false},
      },
      'digestTime': '17:00',
      'weeklyDay': 'sunday',
      'quietHours': true,
    },
    'gstin': '',
    'billingName': '',
  },
};

Object? _merge(Object? into, Object? patch) {
  if (into is Map && patch is Map) {
    final out = <String, Object?>{...into.cast<String, Object?>()};
    patch.forEach((k, v) => out['$k'] = _merge(out['$k'], v));
    return out;
  }
  return patch;
}

/// The routes of a signed-in teacher's settings page. [settings] is the server's copy; a PUT merges into it.
Map<String, Handler> teacherRoutes({Map<String, Object?>? settings, List<String> subjects = const ['Physics'], Handler? onPut, Handler? onSubjects}) {
  var current = settings ?? teacherSettingsJson();
  return {
    'GET /me/settings': (o) => current,
    'PUT /me/settings': (o) async {
      if (onPut != null) {
        final r = await onPut(o);
        if (r != null) return r;
      }
      current = _merge(current, o.data) as Map<String, Object?>;
      return current;
    },
    'PUT /users/t1/teacher-profile': (o) {
      if (onSubjects != null) return onSubjects(o);
      return {'userId': 't1', 'subjects': (o.data as Map)['subjects']};
    },
    'GET /me/export': (o) => {'exportedAt': '2026-12-02T10:00:00Z'},
    'POST /auth/forgot-password': (o) => {'message': 'sent'},
  };
}
