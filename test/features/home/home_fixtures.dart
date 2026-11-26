import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:tarklo/api/api.dart';

/// A day like the wireframe's: 2 of 5 done, 9 written answers next, 3 classes tomorrow.
Map<String, dynamic> busyDayJson() => {
  'teacher': {
    'firstName': 'Meera',
    'lastName': 'Iyer',
    'subjects': ['Physics'],
  },
  'date': '2026-11-25',
  'tasks': {'done': 2, 'total': 5, 'minutesLeft': 40},
  'nextUp': {
    'assignmentId': 41,
    'title': "Ohm's law practice set",
    'classId': 7,
    'className': '10 B',
    'toMark': 9,
    'writtenToMark': 9,
    'estimateMinutes': 15,
    'sample': {'studentName': 'Diya S.', 'position': 3, 'response': 'R = V / I\n  = 12 / 0.5\n  = 24 A', 'score': 8, 'points': 10},
  },
  'tomorrow': {
    'date': '2026-11-26',
    'sessions': [
      {
        'id': 1,
        'classId': 7,
        'className': '10 B',
        'subject': 'Physics',
        'startsAt': '2026-11-26T09:30:00',
        'durationMinutes': 45,
        'title': 'Refraction, part 2',
        'material': 'Script',
      },
      {
        'id': 2,
        'classId': 8,
        'className': '9 A',
        'subject': 'Physics',
        'startsAt': '2026-11-26T11:00:00',
        'durationMinutes': 45,
        'title': 'The lens formula',
        'material': 'Script',
      },
      {
        'id': 3,
        'classId': 9,
        'className': '10 A',
        'subject': 'Physics',
        'startsAt': '2026-11-26T14:00:00',
        'durationMinutes': 45,
        'title': 'Going through the unit test',
        'material': 'Slides',
      },
    ],
  },
  'needsYou': {
    'classId': 8,
    'className': '9 A',
    'bankId': 12,
    'chapter': 'the lens formula',
    'average': 48.0,
    'students': [
      {'id': 'u-1', 'name': 'Aarav Kumar', 'initials': 'AK'},
      {'id': 'u-2', 'name': 'Diya Sen', 'initials': 'DS'},
      {'id': 'u-3', 'name': 'Kabir Rao', 'initials': 'KR'},
      {'id': 'u-4', 'name': 'Ishaan Mehta', 'initials': 'IM'},
    ],
  },
  'week': {
    'days': [
      {'date': '2026-11-23', 'marked': 70, 'autoMarked': 60},
      {'date': '2026-11-24', 'marked': 100, 'autoMarked': 88},
      {'date': '2026-11-25', 'marked': 50, 'autoMarked': 44},
    ],
    'estimatedMinutesSaved': 96,
  },
  'counts': {'classes': 3, 'students': 96, 'toMark': 14},
  'doubts': {
    'open': 14,
    'students': [
      {'id': 'u-5', 'name': 'Aarav Shah', 'initials': 'AS'},
      {'id': 'u-6', 'name': 'Sana Qureshi', 'initials': 'SQ'},
      {'id': 'u-7', 'name': 'Dev Singh', 'initials': 'DS'},
      {'id': 'u-8', 'name': 'Ishaan Rao', 'initials': 'IR'},
    ],
    'topGroup': {
      'key': '10b-q3',
      'class': {'id': 4, 'name': '10 B'},
      'where': {'assignmentId': 21, 'assignmentTitle': "Ohm's law practice", 'questionId': 301, 'position': 3, 'questionText': 'Find the current.'},
      'count': 6,
      'students': [
        {'id': 'u-5', 'name': 'Aarav Shah', 'initials': 'AS'},
        {'id': 'u-6', 'name': 'Sana Qureshi', 'initials': 'SQ'},
        {'id': 'u-7', 'name': 'Dev Singh', 'initials': 'DS'},
        {'id': 'u-8', 'name': 'Ishaan Rao', 'initials': 'IR'},
        {'id': 'u-9', 'name': 'Meher Das', 'initials': 'MD'},
        {'id': 'u-10', 'name': 'Riya Paul', 'initials': 'RP'},
      ],
      'doubtIds': [1, 2, 3, 4, 5, 6],
    },
  },
};

/// A teacher with classes but nothing waiting anywhere.
Map<String, dynamic> quietDayJson() => {
  'teacher': {'firstName': 'Meera', 'lastName': 'Iyer', 'subjects': <String>[]},
  'date': '2026-11-25',
  'tasks': {'done': 0, 'total': 0, 'minutesLeft': 0},
  'nextUp': null,
  'tomorrow': {'date': '2026-11-26', 'sessions': <Object>[]},
  'needsYou': null,
  'week': {'days': <Object>[], 'estimatedMinutesSaved': 0},
  'counts': {'classes': 2, 'students': 60, 'toMark': 0},
};

/// A brand-new teacher: no classes yet.
Map<String, dynamic> newTeacherJson() => {
  ...quietDayJson(),
  'counts': {'classes': 0, 'students': 0, 'toMark': 0},
};

HomeToday homeFrom(Map<String, dynamic> json) => HomeToday.fromJson(json);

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
