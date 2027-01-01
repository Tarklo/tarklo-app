// Fake server for the Reports tests: JSON shaped like CONTRACT §2 and §5.

import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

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

Dio fakeDio(Future<ResponseBody> Function(RequestOptions options) respond) =>
    Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (status) => status != null && status < 500))..httpClientAdapter = FakeAdapter(respond);

Map<String, Object?> user(String id, String name) {
  final parts = name.split(' ');
  return {'id': id, 'name': name, 'initials': '${parts.first[0]}${parts.last[0]}'};
}

Map<String, Object?> classJson(int id, String name, {int students = 3}) => {
  'id': id,
  'name': name,
  'subject': 'Physics',
  'tags': <String>[],
  'joinCode': 'ABC234',
  'isOwner': true,
  'teacher': user('t-1', 'Meera Iyer'),
  'coTeachers': <Object>[],
  'studentCount': students,
  'toMarkCount': 0,
  'nextDue': null,
  'studentsPreview': <Object>[],
  'archived': false,
  'createdAt': '2026-06-01T09:00:00Z',
};

final classes = [classJson(1, '10 B', students: 14), classJson(2, '10 A', students: 12), classJson(3, '9 C', students: 13)];

Map<String, Object?> studentRow(String id, String name, String roll) => {
  'student': user(id, name),
  'email': '${name.split(' ').first.toLowerCase()}@school.test',
  'rollNo': roll,
  'average': 64.5,
  'onTimeRate': 90.0,
  'trend': [70.0, 66.0, 61.0],
  'flags': <String>[],
  'lastSeenAt': null,
  'joinedAt': '2026-06-02T09:00:00Z',
};

final rosters = <int, List<Map<String, Object?>>>{
  1: [studentRow('s-kabir', 'Kabir Mehta', '01'), studentRow('s-ishita', 'Ishita Rao', '02')],
  2: [studentRow('s-aditya', 'Aditya Menon', '01')],
  3: [studentRow('s-meher', 'Meher Singh', '01')],
};

Map<String, Object?> overviewJson({int? classId, int weeks = 12}) {
  final scope = classId == null ? classes : classes.where((c) => c['id'] == classId).toList();
  final start = DateTime(2026, 9, 7);
  String d(DateTime x) => '${x.year}-${x.month.toString().padLeft(2, '0')}-${x.day.toString().padLeft(2, '0')}';
  return {
    'classes': [
      for (final c in scope) {'id': c['id'], 'name': c['name'], 'studentCount': c['studentCount']},
    ],
    'weeks': weeks,
    'from': d(start),
    'to': d(start.add(Duration(days: weeks * 7 - 1))),
    'average': 66.4,
    'averageChange': 3.2,
    'onTimeRate': 88.0,
    'onTimeChange': -1.5,
    'answersMarked': 412,
    'autoMarked': 260,
    'weekly': [
      for (var i = 0; i < weeks; i++)
        {
          'weekStart': d(start.add(Duration(days: 7 * i))),
          'overall': i == 3 ? null : 60.0 + i * .8,
          'byClass': [
            for (final c in scope) {'classId': c['id'], 'average': i == 3 ? null : 52.0 + (c['id'] as int) * 6 + i * .7},
          ],
        },
    ],
    'chapters': [
      {'bankId': 11, 'name': 'Ray diagrams', 'average': 48.0, 'answered': 120},
      {'bankId': 12, 'name': 'Lens formula', 'average': 57.5, 'answered': 98},
      {'bankId': 13, 'name': "Ohm's law", 'average': 78.0, 'answered': 210},
    ],
    'weakestChapter': {'bankId': 11, 'name': 'Ray diagrams', 'average': 48.0, 'classId': classId ?? 1, 'className': '10 B'},
    'latestTest': {
      'assignmentId': 7,
      'title': 'Electricity unit test',
      'className': '10 B',
      'dueAt': '2026-11-20T10:00:00Z',
      'scores': [34.0, 52.0, 61.0, 64.0, 66.0, 71.0, 72.0, 78.0, 88.0, 92.0, 100.0],
    },
    'byType': {'mcq': 78.0, 'msq': null, 'nat': 64.0, 'subjective': 55.0},
    'watchlist': [
      {
        'student': user('s-ishita', 'Ishita Rao'),
        'classId': 1,
        'className': '10 B',
        'average': 44.0,
        'drop': 18.0,
        'trend': [62.0, 55.0, 49.0, 44.0],
        'weakestChapter': 'Ray diagrams',
      },
    ],
  };
}

Map<String, Object?> studentJson(String id, int classId) => {
  'student': user(id, id == 's-kabir' ? 'Kabir Mehta' : 'Ishita Rao'),
  'email': 'kabir@school.test',
  'rollNo': '07',
  'class': {'id': classId, 'name': '10 B', 'subject': 'Physics'},
  'average': 71.0,
  'classAverage': 64.0,
  'averageChange': 4.0,
  'handIns': {'total': 6, 'onTime': 4, 'late': 1, 'missing': 1},
  'standing': {'rank': 3, 'of': 14},
  'work': [
    {'assignmentId': 1, 'title': 'Units recap', 'dueAt': '2026-09-10T10:00:00Z', 'percent': 80.0, 'classAverage': 70.0, 'status': 'in'},
    {'assignmentId': 2, 'title': 'Current basics quiz', 'dueAt': '2026-09-24T10:00:00Z', 'percent': 65.0, 'classAverage': 62.0, 'status': 'late'},
    {'assignmentId': 3, 'title': 'Electricity unit test', 'dueAt': '2026-10-08T10:00:00Z', 'percent': null, 'classAverage': 58.0, 'status': 'missing'},
    {'assignmentId': 4, 'title': "Ohm's law quiz", 'dueAt': '2026-10-22T10:00:00Z', 'percent': 74.0, 'classAverage': 66.0, 'status': 'in'},
    {'assignmentId': 5, 'title': 'Refraction worksheet', 'dueAt': '2026-11-12T10:00:00Z', 'percent': 68.0, 'classAverage': 61.0, 'status': 'in'},
    {'assignmentId': 6, 'title': 'Lens practice set', 'dueAt': '2026-12-02T10:00:00Z', 'percent': null, 'classAverage': null, 'status': 'none'},
  ],
  'chapters': [
    {'bankId': 11, 'name': 'Ray diagrams', 'percent': 52.0, 'classAverage': 48.0},
    {'bankId': 13, 'name': "Ohm's law", 'percent': 84.0, 'classAverage': 78.0},
  ],
  'lostMarks': [
    {'type': 'mcq', 'lost': 4, 'possible': 30},
    {'type': 'nat', 'lost': 9, 'possible': 25},
    {'type': 'subjective', 'lost': 12.5, 'possible': 40},
  ],
  'folioRead': null,
  'practice': null,
};

/// Routes every reports request to the fixtures. [onOverview] can delay or fail a call.
Future<ResponseBody> Function(RequestOptions) reportsServer({List<Map<String, Object?>>? classList, Future<ResponseBody>? Function(RequestOptions o)? override}) => (o) async {
  final custom = override?.call(o);
  if (custom != null) return custom;
  final p = o.path;
  if (p == '/classes') return jsonBody(classList ?? classes);
  final students = RegExp(r'^/classes/(\d+)/students$').firstMatch(p);
  if (students != null) return jsonBody(rosters[int.parse(students.group(1)!)] ?? []);
  if (p == '/reports/overview') {
    final q = o.queryParameters;
    return jsonBody(overviewJson(classId: q['classId'] as int?, weeks: (q['weeks'] as int?) ?? 12));
  }
  final student = RegExp(r'^/reports/students/(.+)$').firstMatch(p);
  if (student != null) return jsonBody(studentJson(student.group(1)!, o.queryParameters['classId'] as int));
  return jsonBody({'error': 'Not found'}, 404);
};
