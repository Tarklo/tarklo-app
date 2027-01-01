import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';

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

ResponseBody json(Object? data, [int status = 200]) => ResponseBody.fromString(
  jsonEncode(data),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

Dio fakeDio(Future<ResponseBody> Function(RequestOptions options) respond) =>
    Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (status) => status != null && status < 500))..httpClientAdapter = FakeAdapter(respond);

RequestOptions lastRequest(Dio dio) => (dio.httpClientAdapter as FakeAdapter).requests.last;

void main() {
  test('per-type question endpoints use the type path segment', () async {
    final dio = fakeDio((_) async => json({'id': 3, 'bankId': 1, 'question': 'Q', 'blanks': []}));
    final api = TarkloApi(dio: dio).questions;
    final created = await api.createFillBlank(1, const FillBlankInput(question: 'Q {{1}}', points: 1));
    expect(created.type, QuestionType.fillBlank);
    expect(lastRequest(dio).method, 'POST');
    expect(lastRequest(dio).path, '/banks/1/fill-blank');
    expect(lastRequest(dio).data, {'question': 'Q {{1}}', 'points': 1});

    final any = await api.get(const QuestionRef(type: QuestionType.fillBlank, questionId: 3));
    expect(any, isA<FillBlankQuestion>());
    expect(lastRequest(dio).path, '/fill-blank/3');

    await api.update(3, const OrderingInput(items: ['a', 'b']));
    expect(lastRequest(dio).method, 'PUT');
    expect(lastRequest(dio).path, '/ordering/3');

    await api.delete(const QuestionRef(type: ItemType.group, questionId: 5));
    expect(lastRequest(dio).method, 'DELETE');
    expect(lastRequest(dio).path, '/groups/5');
    expect(() => api.get(const QuestionRef(type: ItemType.group, questionId: 5)), throwsArgumentError);
  });

  test('setGroupChildren sends refs and tolerates an empty body', () async {
    final dio = fakeDio((_) async => ResponseBody.fromString('', 204));
    final group = await BanksApi(dio: dio).setGroupChildren(5, const [QuestionRef(type: QuestionType.match, questionId: 12)]);
    expect(group, isNull);
    expect(lastRequest(dio).path, '/groups/5/children');
    expect(lastRequest(dio).data, {
      'children': [
        {'type': 'match', 'questionId': 12},
      ],
    });
  });

  test('saveAnswer, submit without a body and the student note', () async {
    final dio = fakeDio((options) async {
      if (options.path.contains('/answers/')) return json({'questionId': 101, 'savedAt': '2026-11-26T10:00:00Z'});
      if (options.path.endsWith('/note')) return ResponseBody.fromString('', 204);
      return json({'id': 9, 'classId': 12, 'title': 'Circuits', 'status': 'handed_in'});
    });
    final api = AssignmentsApi(dio: dio);

    final saved = await api.saveAnswer(9, AnswerInput.ordering(101, [2, 0, 1]), flagged: true);
    expect(saved.questionId, 101);
    expect(lastRequest(dio).method, 'PUT');
    expect(lastRequest(dio).path, '/me/assignments/9/answers/101');
    expect(lastRequest(dio).data, {
      'response': {
        'order': [2, 0, 1],
      },
      'flagged': true,
    });

    final detail = await api.submit(9);
    expect(detail.status, StudentAssignmentStatus.handedIn);
    expect(lastRequest(dio).data, isNull);

    await api.submit(9, [AnswerInput.mcq(100, 1)]);
    expect((lastRequest(dio).data as Map)['answers'], hasLength(1));

    await api.setStudentNote(9, 'u-1', 'Well done');
    expect(lastRequest(dio).path, '/assignments/9/students/u-1/note');
    expect(lastRequest(dio).data, {'note': 'Well done'});
  });

  test('upload sends multipart and download returns bytes', () async {
    final dio = fakeDio((options) async {
      if (options.method == 'POST') return json({'id': 77, 'name': 'w.png', 'mimeType': 'image/png', 'sizeBytes': 3, 'url': '/api/v1/uploads/77'}, 201);
      return ResponseBody.fromBytes(
        [1, 2, 3],
        200,
        headers: {
          Headers.contentTypeHeader: ['image/png'],
        },
      );
    });
    final api = UploadsApi(dio: dio);

    final upload = await api.upload([1, 2, 3], 'w.png', classId: 12, visibility: UploadVisibility.classMembers);
    expect(upload.id, 77);
    final form = lastRequest(dio).data as FormData;
    expect(form.files.single.key, 'file');
    expect(form.files.single.value.filename, 'w.png');
    expect(form.files.single.value.contentType.toString(), 'image/png');
    expect(Map.fromEntries(form.fields), {'classId': '12', 'visibility': 'class'});

    expect(await api.download(77), [1, 2, 3]);
    expect(lastRequest(dio).path, '/uploads/77');
    expect(api.uploadUrl(77), 'http://test/api/v1/uploads/77');
    expect(UploadsApi.mimeTypeFor('scan.PDF'), 'application/pdf');
    expect(UploadsApi.mimeTypeFor('notes.txt'), isNull);
  });

  test('byte downloads surface the server error message', () async {
    final dio = fakeDio((_) async => json({'error': 'Not found'}, 404));
    await expectLater(
      SettingsApi(dio: dio).exportData(),
      throwsA(isA<ApiException>().having((e) => e.message, 'message', 'Not found').having((e) => e.statusCode, 'statusCode', 404)),
    );
  });

  test('class membership, attendance and lookup', () async {
    final dio = fakeDio((options) async {
      if (options.path == '/classes/lookup') return json({'name': '10 A', 'subject': 'Physics', 'teacherName': 'Ms Iyer', 'studentCount': 32});
      if (options.path.endsWith('/attendance')) return json({'date': '2026-11-26', 'counts': {}, 'rows': []});
      return ResponseBody.fromString('', 204);
    });
    final api = ClassesApi(dio: dio);

    await api.setMuted(12, true);
    expect(lastRequest(dio).method, 'PUT');
    expect(lastRequest(dio).path, '/classes/12/membership');
    expect(lastRequest(dio).data, {'muted': true});

    await api.leaveClass(12);
    expect(lastRequest(dio).method, 'DELETE');

    final preview = await api.lookupByCode('ABC234');
    expect(preview.teacherName, 'Ms Iyer');
    expect(lastRequest(dio).queryParameters, {'code': 'ABC234'});

    await api.saveAttendance(
      12,
      date: DateTime(2026, 11, 26),
      records: const [AttendanceRecordInput(studentId: 'u-1', status: AttendanceStatus.late)],
      allPresent: true,
    );
    expect(lastRequest(dio).data, {
      'date': '2026-11-26',
      'records': [
        {'studentId': 'u-1', 'status': 'late'},
      ],
      'allPresent': true,
    });

    await api.getAttendance(12, date: DateTime(2026, 11, 25));
    expect(lastRequest(dio).queryParameters, {'date': '2026-11-25'});
  });

  test('doubts and Doodle', () async {
    final dio = fakeDio((options) async {
      if (options.path == '/doubts') return json([]);
      if (options.path.startsWith('/doodle')) {
        return json({
          'message': {'id': 1, 'role': 'student', 'text': 'Hi', 'hint': null, 'createdAt': '2026-11-26T10:00:00Z'},
          'reply': null,
        }, 201);
      }
      return ResponseBody.fromString('', 204);
    });
    final api = TarkloApi(dio: dio);

    await api.doubts.listDoubts(classId: 12, status: DoubtStatus.open);
    expect(lastRequest(dio).queryParameters, {'classId': 12, 'status': 'open'});

    await api.doubts.replyAll([1, 2], 'Covered in class');
    expect(lastRequest(dio).path, '/doubts/reply-all');
    expect(lastRequest(dio).data, {
      'ids': [1, 2],
      'text': 'Covered in class',
    });

    final sent = await api.doodle.sendMessage(4, 'Hi');
    expect(sent.reply, isNull);
    expect(sent.message.role, DoodleRole.student);
    expect(lastRequest(dio).path, '/doodle/chats/4/messages');
  });
}
