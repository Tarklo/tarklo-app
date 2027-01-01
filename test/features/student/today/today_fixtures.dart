import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:tarklo/api/api.dart';

String iso(DateTime d) => d.toUtc().toIso8601String();

/// A homework row as `/me/today` and `/me/assignments` send it.
Map<String, dynamic> homeworkJson({
  required int id,
  required String title,
  int classId = 4,
  String className = '10 B',
  String subject = 'Physics',
  String teacher = 'Ms Iyer',
  String status = 'todo',
  DateTime? due,
  int questions = 5,
  int points = 10,
  int answered = 0,
  double? score,
  double? percent,
  String note = '',
  String kind = 'practice',
}) => {
  'id': id,
  'classId': classId,
  'className': className,
  'title': title,
  'dueAt': due == null ? null : iso(due),
  'points': points,
  'questionCount': questions,
  'status': status,
  'score': score,
  'percent': percent,
  'answered': answered,
  'kind': kind,
  'estimatedMinutes': 15,
  'lateUntil': null,
  'teacherName': teacher,
  'classSubject': subject,
  'fromDoubtId': null,
  'note': note,
};

/// A day like the wireframe's: Ohm's law in progress (2 of 5), two more to do, a marked lens practice,
/// two posts, three classes with Physics on now, and two doubts.
Map<String, dynamic> todayJson({DateTime? now, List<Map<String, dynamic>>? homework, Map<String, dynamic>? justMarked, int streak = 4}) {
  final n = now ?? DateTime.now();
  final today = DateTime(n.year, n.month, n.day);
  return {
    'firstName': 'Aarav',
    'date': '${today.year.toString().padLeft(4, '0')}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}',
    'streak': streak,
    'homework':
        homework ??
        [
          homeworkJson(id: 11, title: 'Ohm’s law practice', status: 'in_progress', answered: 2, due: today.add(const Duration(hours: 23, minutes: 59))),
          homeworkJson(
            id: 12,
            title: 'Quadratic equations worksheet',
            classId: 5,
            subject: 'Maths',
            teacher: 'Mr Rao',
            due: today.add(const Duration(days: 1, hours: 17)),
            questions: 10,
          ),
          homeworkJson(id: 13, title: 'Electricity · test 3', kind: 'test', due: today.add(const Duration(days: 2, hours: 9)), questions: 8, points: 16),
        ],
    'justMarked':
        justMarked ??
        homeworkJson(
          id: 20,
          title: 'Lens formula practice',
          status: 'marked',
          score: 7,
          percent: 70,
          note: 'Good diagrams. Watch the sign of f for concave lenses.',
          due: today.subtract(const Duration(days: 2)),
        ),
    'posts': [
      {
        'class': {'id': 4, 'name': '10 B', 'subject': 'Physics'},
        'post': {
          'id': 1,
          'author': {'id': 't1', 'name': 'Ms Iyer', 'initials': 'MI'},
          'title': '',
          'body': 'Unit test on Tuesday covers chapters 10 to 12. Bring your lab manual tomorrow.',
          'attachmentName': '',
          'pinned': false,
          'createdAt': iso(n.subtract(const Duration(hours: 2))),
        },
      },
      {
        'class': {'id': 5, 'name': '10 B Maths', 'subject': 'Maths'},
        'post': {
          'id': 2,
          'author': {'id': 't2', 'name': 'Mr Rao', 'initials': 'AR'},
          'title': 'Worksheet answers',
          'body': 'Answers are up in Materials. Check yours before Thursday’s class.',
          'attachmentName': 'answers.pdf',
          'pinned': true,
          'createdAt': iso(n.subtract(const Duration(days: 1))),
        },
      },
    ],
    'timetable': [
      {
        'session': {
          'id': 1,
          'classId': 6,
          'className': '10 B',
          'subject': 'Chemistry',
          'startsAt': iso(today.add(const Duration(hours: 9))),
          'durationMinutes': 45,
          'title': 'Reactions',
          'material': '',
        },
        'attendance': 'present',
        'now': false,
      },
      {
        'session': {
          'id': 2,
          'classId': 4,
          'className': '10 B',
          'subject': 'Physics',
          'startsAt': iso(today.add(const Duration(hours: 10))),
          'durationMinutes': 45,
          'title': 'Lab 2',
          'material': 'Script',
        },
        'attendance': null,
        'now': true,
      },
    ],
    'doubts': {
      'open': 1,
      'answered': 1,
      'latest': [
        {
          'id': 31,
          'kind': 'doubt',
          'status': 'answered',
          'student': {'id': 's1', 'name': 'Aarav Shah', 'initials': 'AS'},
          'class': {'id': 4, 'name': '10 B', 'subject': 'Physics'},
          'where': {'assignmentId': 11, 'assignmentTitle': 'Ohm’s law practice', 'questionId': 103, 'position': 3, 'questionText': 'Find R.'},
          'text': 'How do I get R from V and I?',
          'createdAt': iso(n.subtract(const Duration(hours: 3))),
          'lastMessageAt': iso(n.subtract(const Duration(minutes: 2))),
        },
      ],
    },
    'week': {'handedIn': 1, 'due': 4, 'average': 72.5},
  };
}

/// Ohm's law practice with Q1 and Q2 answered: Q3 is next.
Map<String, dynamic> detailJson({int id = 11, bool doodleHints = true, int answered = 2}) => {
  ...homeworkJson(id: id, title: 'Ohm’s law practice', status: 'in_progress', answered: answered),
  'instructions': 'Five short questions on series circuits.',
  'doodleHints': doodleHints,
  'questions': [
    for (var i = 1; i <= 5; i++)
      {
        'id': 100 + i,
        'position': i,
        'type': 'nat',
        'text': 'Question $i',
        'points': 2,
        'draft': i <= answered
            ? {
                'response': {'value': '6 V'},
                'flagged': false,
              }
            : null,
      },
  ],
  'submission': null,
  'answerKey': [],
};

class FakeAdapter implements HttpClientAdapter {
  FakeAdapter(this.respond);

  Future<ResponseBody> Function(RequestOptions options) respond;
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

/// A [TarkloApi] whose every request goes to [respond].
(TarkloApi, FakeAdapter) fakeApi(Future<ResponseBody> Function(RequestOptions options) respond) {
  final adapter = FakeAdapter(respond);
  final dio = Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = adapter;
  return (TarkloApi(dio: dio), adapter);
}
