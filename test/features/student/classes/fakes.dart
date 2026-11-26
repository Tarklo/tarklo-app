import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:tarklo/api/api.dart';

/// Return from a route handler to answer 404.
const Object notFound = #notFound;

/// Answers requests by "METHOD /path"; anything unrouted is a 404.
class FakeServer implements HttpClientAdapter {
  FakeServer([Map<String, Object? Function(RequestOptions o)>? routes]) : routes = {...?routes};

  final Map<String, Object? Function(RequestOptions o)> routes;
  final List<String> calls = [];
  final List<RequestOptions> requests = [];
  final Set<String> failing = {};

  void on(String key, Object? Function(RequestOptions o) handler) => routes[key] = handler;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final key = '${options.method} ${options.path}';
    calls.add(key);
    requests.add(options);
    if (failing.contains(key)) return json({'error': 'Server said no'}, 500);
    final handler = routes[key];
    if (handler == null) return json({'error': 'Not found'}, 404);
    final body = handler(options);
    if (identical(body, notFound)) return json({'error': 'Not found'}, 404);
    return body == null ? ResponseBody.fromString('', 204) : json(body, 200);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody json(Object? data, int status) => ResponseBody.fromString(
  jsonEncode(data),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

(TarkloApi, FakeServer) fakeApi([Map<String, Object? Function(RequestOptions o)>? routes]) {
  final server = FakeServer(routes);
  final dio = Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = server;
  return (TarkloApi(dio: dio), server);
}

final now = DateTime.now();

/// [days] from today at [hour], as the server sends it.
String at(int days, [int hour = 17, int minute = 0]) => DateTime(now.year, now.month, now.day + days, hour, minute).toUtc().toIso8601String();

Map<String, dynamic> user(String id, String name) => {'id': id, 'name': name, 'initials': name.split(' ').map((w) => w[0]).take(2).join()};

Map<String, dynamic> klass(int id, String name, String subject, {String teacher = 'Meera Iyer', String teacherId = 't1', bool muted = false}) => {
  'id': id,
  'name': name,
  'subject': subject,
  'tags': [],
  'joinCode': '',
  'isOwner': false,
  'teacher': user(teacherId, teacher),
  'coTeachers': [],
  'studentCount': 14,
  'toMarkCount': 0,
  'nextDue': null,
  'studentsPreview': [],
  'archived': false,
  'createdAt': '2026-11-01T10:00:00Z',
  'muted': muted,
  'teacherName': teacher,
};

Map<String, dynamic> work(
  int id,
  int classId,
  String title, {
  String status = 'todo',
  int days = 2,
  String kind = 'worksheet',
  int points = 10,
  int questions = 5,
  double? score,
  String? lateUntil,
}) => {
  'id': id,
  'classId': classId,
  'className': '10 B',
  'title': title,
  'dueAt': at(days, 23, 59),
  'points': points,
  'questionCount': questions,
  'status': status,
  'score': score,
  'percent': score == null ? null : score / points * 100,
  'answered': status == 'in_progress' ? 2 : 0,
  'kind': kind,
  'estimatedMinutes': 15,
  'lateUntil': lateUntil,
  'teacherName': 'Meera Iyer',
  'classSubject': 'Physics',
  'fromDoubtId': null,
  'note': '',
};

Map<String, dynamic> comment(int id, Map<String, dynamic> author, String body, String createdAt) => {'id': id, 'author': author, 'body': body, 'createdAt': createdAt};

Map<String, dynamic> post(
  int id,
  int classId,
  String body, {
  bool pinned = false,
  int days = 0,
  String attachment = '',
  List<Map<String, dynamic>> comments = const [],
  Map<String, dynamic>? assignment,
}) => {
  'id': id,
  'classId': classId,
  'author': user('t1', 'Meera Iyer'),
  'authorRole': 'teacher',
  'kind': assignment == null ? 'post' : 'assignment',
  'title': '',
  'body': body,
  'attachmentName': attachment,
  'pinned': pinned,
  'assignment': assignment,
  'comments': comments,
  'createdAt': at(days, 8, 10),
  'updatedAt': at(days, 8, 10),
};

Map<String, dynamic> material(int id, int classId, String title, String kind, {String url = '', Map<String, dynamic>? upload}) => {
  'id': id,
  'classId': classId,
  'title': title,
  'kind': kind,
  'url': url,
  'upload': upload,
  'author': user('t1', 'Meera Iyer'),
  'createdAt': at(-1, 9),
};

Map<String, dynamic> session(int id, int classId, int days, int hour, {String title = ''}) => {
  'id': id,
  'classId': classId,
  'className': '10 B',
  'subject': 'Physics',
  'startsAt': at(days, hour),
  'durationMinutes': 45,
  'title': title,
  'material': '',
};

/// Aarav's three classes, with homework, a stream, materials and people for Physics.
Map<String, Object? Function(RequestOptions o)> busyStudent() => {
  'GET /classes': (_) => [
    klass(1, '10 B', 'Physics'),
    klass(2, '10 B', 'Maths', teacher: 'Arjun Rao', teacherId: 't2'),
    klass(3, '10 B', 'Chemistry', teacher: 'Fatima Sheikh', teacherId: 't3'),
  ],
  'GET /me/assignments': (_) => [
    work(11, 1, 'Ohm’s law practice', status: 'in_progress', days: 0, kind: 'practice'),
    work(12, 1, 'Electricity test 3', days: 2, kind: 'test', points: 16, questions: 8),
    work(13, 1, 'Lens formula practice', status: 'marked', days: -3, kind: 'practice', score: 7),
    work(14, 1, 'Ray diagrams quiz', status: 'missing', days: -10, kind: 'quiz', lateUntil: at(2)),
    work(15, 1, 'Acids quiz', status: 'handed_in', days: -5, kind: 'quiz'),
    work(21, 2, 'Quadratic equations worksheet', days: 1),
  ],
  'GET /sessions': (_) => [session(1, 1, 0, 10), session(2, 1, 2, 10), session(3, 1, 3, 12, title: 'Lab'), session(4, 2, 1, 11)],
  'GET /classes/1/posts': (_) => [
    post(102, 1, 'New homework: Electricity test 3, due Friday.', days: -1, assignment: {'id': 12, 'title': 'Electricity test 3', 'dueAt': at(2), 'points': 16}),
    post(
      103,
      1,
      'Notes from class on series circuits.',
      days: -2,
      attachment: 'Series and parallel notes.pdf',
      comments: [comment(1, user('s2', 'Dev Shah'), 'Thank you ma’am', at(-2, 9))],
    ),
    post(
      101,
      1,
      'Unit test on Tuesday covers chapters 10 to 12.',
      pinned: true,
      comments: [comment(2, user('s3', 'Sana Qureshi'), 'Will numericals be from the exercises?', at(0, 8, 30))],
    ),
  ],
  'GET /classes/3/posts': (_) => [],
  'POST /posts/103/comments': (o) => comment(9, user('s1', 'Aarav Shah'), (o.data as Map)['body'] as String, at(0, 9)),
  'GET /classes/1/materials': (_) => [
    material(
      1,
      1,
      'Series and parallel notes.pdf',
      'file',
      url: '/api/v1/uploads/5',
      upload: {'id': 5, 'name': 'notes.pdf', 'mimeType': 'application/pdf', 'sizeBytes': 2516582, 'url': '/api/v1/uploads/5'},
    ),
    material(2, 1, 'Ohm’s law video', 'video', url: 'https://example.org/ohm'),
  ],
  'GET /classes/1/people': (_) => {
    'teachers': [
      {'user': user('t1', 'Meera Iyer'), 'label': ''},
    ],
    'students': [
      for (final (i, n) in const ['Aarav', 'Sana', 'Dev', 'Tanvi', 'Om', 'Zoya'].indexed) {'id': 's${i + 1}', 'firstName': n, 'initials': n.substring(0, 2).toUpperCase()},
    ],
  },
  'PUT /classes/1/membership': (_) => null,
  'DELETE /classes/1/membership': (_) => null,
  'GET /classes/lookup': (o) => o.queryParameters['code'] == 'K4X92Q' ? {'name': '10 C', 'subject': 'English', 'teacherName': 'Priya Menon', 'studentCount': 31} : notFound,
  'POST /classes/join': (_) => klass(4, '10 C', 'English', teacher: 'Priya Menon', teacherId: 't4'),
};
