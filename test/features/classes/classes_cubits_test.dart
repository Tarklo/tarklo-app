import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/classes/state/assignments_cubit.dart';
import 'package:tarklo/features/classes/state/attendance_cubit.dart';
import 'package:tarklo/features/classes/state/classes_cubit.dart';
import 'package:tarklo/features/classes/state/load_status.dart';
import 'package:tarklo/features/classes/state/marking_cubit.dart';
import 'package:tarklo/features/classes/state/materials_cubit.dart';
import 'package:tarklo/features/classes/state/stream_cubit.dart';
import 'package:tarklo/features/classes/state/students_cubit.dart';

/// Answers requests by "METHOD /path"; anything unrouted is a 404.
class _FakeServer implements HttpClientAdapter {
  final Map<String, Object? Function(RequestOptions o)> routes = {};
  final List<String> calls = [];
  final Set<String> failing = {};

  void on(String key, Object? Function(RequestOptions o) handler) => routes[key] = handler;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final key = '${options.method} ${options.path}';
    calls.add(key);
    if (failing.contains(key)) return _json({'error': 'Server said no'}, 500);
    final handler = routes[key];
    if (handler == null) return _json({'error': 'Not found'}, 404);
    final body = handler(options);
    return body == null ? ResponseBody.fromString('', 204) : _json(body, 200);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(Object? data, int status) => ResponseBody.fromString(
  jsonEncode(data),
  status,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);

(TarkloApi, _FakeServer) _api() {
  final server = _FakeServer();
  final dio = Dio(BaseOptions(baseUrl: 'http://test/api/v1', validateStatus: (s) => s != null && s < 500))..httpClientAdapter = server;
  return (TarkloApi(dio: dio), server);
}

Map<String, dynamic> _user(String id, String name) => {'id': id, 'name': name, 'initials': name.split(' ').map((w) => w[0]).join()};

Map<String, dynamic> _class(int id, String name, {String code = 'K4X92Q'}) => {
  'id': id,
  'name': name,
  'subject': 'Physics',
  'tags': ['board exam'],
  'joinCode': code,
  'isOwner': true,
  'teacher': _user('t1', 'Meera Iyer'),
  'coTeachers': [],
  'studentCount': 14,
  'toMarkCount': 3,
  'nextDue': null,
  'studentsPreview': [],
  'archived': false,
  'createdAt': '2026-11-01T10:00:00Z',
};

Map<String, dynamic> _post(int id, String createdAt, {bool pinned = false}) => {
  'id': id,
  'classId': 1,
  'author': _user('t1', 'Meera Iyer'),
  'authorRole': 'teacher',
  'kind': 'post',
  'title': '',
  'body': 'Post $id',
  'attachmentName': '',
  'pinned': pinned,
  'assignment': null,
  'comments': [],
  'createdAt': createdAt,
  'updatedAt': createdAt,
};

Map<String, dynamic> _student(String id, String name, String roll) => {
  'student': _user(id, name),
  'email': '',
  'rollNo': roll,
  'average': 70,
  'onTimeRate': 90,
  'trend': [60, 70],
  'flags': [],
  'lastSeenAt': null,
  'joinedAt': '2026-11-01T10:00:00Z',
};

Future<void> _settle() async {
  for (var i = 0; i < 5; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  group('ClassesCubit', () {
    test('loads, makes a class, and takes a new join code', () async {
      final (api, server) = _api();
      server.on('GET /classes', (_) => [_class(1, '10 B')]);
      server.on('POST /classes', (o) => _class(2, (o.data as Map)['name'] as String));
      server.on('POST /classes/1/join-code', (_) => {'joinCode': 'P7M3RT'});
      final cubit = ClassesCubit(api: api);
      await cubit.load();
      expect(cubit.state.status, LoadStatus.loaded);
      expect(cubit.state.classes.single.name, '10 B');

      final made = await cubit.createClass(name: '9 C');
      expect(made.id, 2);
      expect(cubit.state.classes.map((c) => c.name), ['10 B', '9 C']);

      expect(await cubit.newJoinCode(1), 'P7M3RT');
      expect(cubit.state.byId(1)!.joinCode, 'P7M3RT');
      await cubit.close();
    });

    test('shows the load error copy and keeps it through other changes', () async {
      final (api, server) = _api();
      server.failing.add('GET /classes');
      final cubit = ClassesCubit(api: api);
      await cubit.load();
      expect(cubit.state.status, LoadStatus.error);
      expect(cubit.state.error, loadClassesError);
      cubit.dismissNotice();
      expect(cubit.state.error, loadClassesError);
      await cubit.close();
    });

    test('archive puts the class back with a notice when the server refuses', () async {
      final (api, server) = _api();
      server.on('GET /classes', (_) => [_class(1, '10 B'), _class(2, '10 A')]);
      server.failing.add('PUT /classes/1');
      final cubit = ClassesCubit(api: api);
      await cubit.load();
      final archiving = cubit.archive(1);
      expect(cubit.state.classes.map((c) => c.id), [2]);
      await archiving;
      expect(cubit.state.classes.map((c) => c.id), [1, 2]);
      expect(cubit.state.notice, contains("Couldn't archive 10 B"));
      await cubit.close();
    });
  });

  group('StreamCubit', () {
    test('sorts pinned first and rolls a failed pin back', () async {
      final (api, server) = _api();
      server.on('GET /classes/1/posts', (_) => [_post(1, '2026-11-20T10:00:00Z'), _post(2, '2026-11-24T10:00:00Z'), _post(3, '2026-11-01T10:00:00Z', pinned: true)]);
      server.failing.add('PUT /posts/1');
      final cubit = StreamCubit(classId: 1, api: api);
      await cubit.load();
      expect(cubit.state.posts.map((p) => p.id), [3, 2, 1]);

      final pinning = cubit.togglePin(1);
      expect(cubit.state.posts.map((p) => p.id), [1, 3, 2], reason: 'optimistic: post 1 is pinned straight away, newest pinned first');
      await pinning;
      expect(cubit.state.posts.map((p) => p.id), [3, 2, 1]);
      expect(cubit.state.notice, contains("Couldn't pin"));
      await cubit.close();
    });

    test('a deleted post waits out the Undo window; Undo keeps it', () async {
      final (api, server) = _api();
      server.on('GET /classes/1/posts', (_) => [_post(1, '2026-11-20T10:00:00Z'), _post(2, '2026-11-24T10:00:00Z')]);
      server.on('DELETE /posts/1', (_) => null);
      server.on('DELETE /posts/2', (_) => null);
      final cubit = StreamCubit(classId: 1, api: api, undoWindow: const Duration(milliseconds: 30));
      await cubit.load();

      cubit.deletePost(2);
      expect(cubit.state.posts.map((p) => p.id), [1]);
      cubit.undoDeletePost(2);
      expect(cubit.state.posts.map((p) => p.id), [2, 1]);

      cubit.deletePost(1);
      await Future<void>.delayed(const Duration(milliseconds: 60));
      await _settle();
      expect(server.calls, contains('DELETE /posts/1'));
      expect(server.calls, isNot(contains('DELETE /posts/2')));
      expect(cubit.state.posts.map((p) => p.id), [2]);
      await cubit.close();
    });

    test('pending deletes are sent when the stream closes', () async {
      final (api, server) = _api();
      server.on('GET /classes/1/posts', (_) => [_post(1, '2026-11-20T10:00:00Z')]);
      server.on('DELETE /posts/1', (_) => null);
      final cubit = StreamCubit(classId: 1, api: api);
      await cubit.load();
      cubit.deletePost(1);
      await cubit.close();
      await _settle();
      expect(server.calls, contains('DELETE /posts/1'));
    });

    test('a comment is added from the server reply', () async {
      final (api, server) = _api();
      server.on('GET /classes/1/posts', (_) => [_post(1, '2026-11-20T10:00:00Z')]);
      server.on('POST /posts/1/comments', (o) => {'id': 9, 'author': _user('t1', 'Meera Iyer'), 'body': (o.data as Map)['body'], 'createdAt': '2026-11-26T10:00:00Z'});
      final cubit = StreamCubit(classId: 1, api: api);
      await cubit.load();
      expect(await cubit.addComment(1, '  Yes, two of them.  '), isNull);
      expect(cubit.state.posts.single.comments.single.body, 'Yes, two of them.');
      await cubit.close();
    });
  });

  group('AssignmentsCubit', () {
    Map<String, dynamic> detail() => {
      'id': 5,
      'classId': 1,
      'title': 'Refraction worksheet',
      'status': 'coming_up',
      'points': 15,
      'studentCount': 3,
      'handedIn': 1,
      'createdAt': '2026-11-01T10:00:00Z',
      'students': [
        {'student': _user('s1', 'Aarav Sharma'), 'status': 'in', 'score': null, 'toMark': 1},
        {'student': _user('s2', 'Ananya Iyer'), 'status': 'none'},
        {'student': _user('s3', 'Kabir Mehta'), 'status': 'missing'},
      ],
    };

    test('remind returns the count and marks who was reminded', () async {
      final (api, server) = _api();
      server.on('GET /classes/1/assignments', (_) => [detail()]);
      server.on('GET /assignments/5', (_) => detail());
      server.on('POST /assignments/5/remind', (_) => {'reminded': 2});
      final cubit = AssignmentsCubit(classId: 1, api: api);
      await cubit.load();
      await cubit.ensureDetail(5);
      expect(cubit.state.details[5]!.students.length, 3);
      expect(await cubit.remind(5), 2);
      expect(cubit.state.reminded[5], {'s2', 's3'});
      await cubit.close();
    });

    test('a detail that fails to load can be retried', () async {
      final (api, server) = _api();
      server.failing.add('GET /assignments/5');
      final cubit = AssignmentsCubit(classId: 1, api: api);
      await cubit.ensureDetail(5);
      expect(cubit.state.detailErrors[5], loadAssignmentError);
      server.failing.clear();
      server.on('GET /assignments/5', (_) => detail());
      await cubit.ensureDetail(5, force: true);
      expect(cubit.state.detailErrors, isEmpty);
      expect(cubit.state.details[5]!.title, 'Refraction worksheet');
      await cubit.close();
    });
  });

  group('StudentsCubit', () {
    test('remove waits for Undo, then tells the page', () async {
      final (api, server) = _api();
      var removed = 0;
      server.on('GET /classes/1/students', (_) => [_student('s1', 'Aarav Sharma', '01'), _student('s2', 'Ananya Iyer', '02')]);
      server.on('DELETE /classes/1/students/s1', (_) => null);
      final cubit = StudentsCubit(classId: 1, api: api, onRemoved: () => removed++, undoWindow: const Duration(milliseconds: 20));
      await cubit.load();
      cubit.search('ana');
      expect(cubit.state.visible.map((s) => s.student.id), ['s2']);
      cubit.search('');

      cubit.remove('s2');
      cubit.undoRemove('s2');
      cubit.remove('s1');
      expect(cubit.state.students.map((s) => s.student.id), ['s2']);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await _settle();
      expect(server.calls.where((c) => c.startsWith('DELETE')), ['DELETE /classes/1/students/s1']);
      expect(removed, 1);
      await cubit.close();
    });
  });

  group('MarkingCubit', () {
    Map<String, dynamic> sheet() => {
      'questions': [
        {'questionId': 11, 'position': 1, 'type': 'mcq', 'text': 'Pick one', 'points': 1, 'criteria': [], 'pending': 0, 'total': 2},
        {
          'questionId': 12,
          'position': 2,
          'type': 'subjective',
          'text': 'Why does a pencil look bent?',
          'points': 3,
          'criteria': ['Bends at the surface', 'Away from the normal', 'Eye traces back'],
          'pending': 2,
          'total': 2,
        },
      ],
      'answers': [
        {'answerId': 101, 'questionId': 12, 'student': _user('s1', 'Aarav Sharma'), 'response': 'Light bends.', 'score': null, 'criteriaMet': [], 'feedback': ''},
        {'answerId': 102, 'questionId': 12, 'student': _user('s2', 'Ananya Iyer'), 'response': 'Refraction.', 'score': null, 'criteriaMet': [], 'feedback': ''},
        {'answerId': 103, 'questionId': 11, 'student': _user('s1', 'Aarav Sharma'), 'response': '(b) Ammeter', 'isCorrect': true, 'score': 1, 'autoMarked': true},
      ],
    };

    test('opens on the written question, follows ticks until the stepper is used, and saves', () async {
      final (api, server) = _api();
      server.on('GET /assignments/5/marking', (_) => sheet());
      server.on('PUT /answers/101/mark', (o) {
        final body = o.data as Map;
        return {
          'answerId': 101,
          'questionId': 12,
          'student': _user('s1', 'Aarav Sharma'),
          'response': 'Light bends.',
          'score': body['score'],
          'criteriaMet': body['criteriaMet'],
          'feedback': body['feedback'],
          'markedAt': '2026-11-26T10:00:00Z',
        };
      });
      final cubit = MarkingCubit(assignmentId: 5, api: api, successHold: const Duration(milliseconds: 10));
      await cubit.load();
      expect(cubit.state.selectedQuestionId, 12);
      expect(cubit.state.selectedAnswers.map((a) => a.answerId), [101, 102]);
      expect(cubit.state.toMarkPending, 2);

      final a = cubit.state.selectedAnswers.first;
      cubit.toggleCriterion(a, 0);
      cubit.toggleCriterion(a, 2);
      expect(cubit.state.draftFor(a).score, 2);
      cubit.setScore(a, 2.5);
      cubit.toggleCriterion(a, 1);
      expect(cubit.state.draftFor(a).score, 2.5, reason: 'the stepper wins once used');
      cubit.setFeedback(a, 'Right idea. Say which way it bends.');

      await cubit.save(a);
      final put = server.calls.where((c) => c.startsWith('PUT'));
      expect(put, ['PUT /answers/101/mark']);
      expect(cubit.state.saving[101], SaveStatus.saved);
      expect(cubit.state.savedCount, 1);
      expect(cubit.state.toMarkPending, 1);
      expect(cubit.state.answers.firstWhere((x) => x.answerId == 101).score, 2.5);
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(cubit.state.saving[101], isNull);
      await cubit.close();
    });

    test('a failed save keeps the draft and shows why', () async {
      final (api, server) = _api();
      server.on('GET /assignments/5/marking', (_) => sheet());
      server.failing.add('PUT /answers/102/mark');
      final cubit = MarkingCubit(assignmentId: 5, api: api);
      await cubit.load();
      final a = cubit.state.selectedAnswers.last;
      cubit.setScore(a, 1);
      await cubit.save(a);
      expect(cubit.state.saveErrors[102], isNotNull);
      expect(cubit.state.draftFor(a).score, 1);
      expect(cubit.state.savedCount, 0);
      expect(cubit.state.toMarkPending, 2);
      await cubit.close();
    });

    test('pickQuestion prefers written work waiting to be marked', () {
      const q = [
        MarkingQuestion(questionId: 1, position: 1, type: QuestionType.mcq, text: '', pending: 1),
        MarkingQuestion(questionId: 2, position: 2, type: QuestionType.subjective, text: ''),
        MarkingQuestion(questionId: 3, position: 3, type: QuestionType.subjective, text: '', pending: 4),
      ];
      expect(MarkingCubit.pickQuestion(q)?.questionId, 3);
      expect(MarkingCubit.pickQuestion(q.take(2).toList())?.questionId, 1);
      expect(MarkingCubit.pickQuestion(const []), isNull);
    });
  });

  group('MarkingCubit with method marks', () {
    test('a numerical question keeping a method mark is the teacher\'s, starting from the auto part', () async {
      final (api, server) = _api();
      server.on(
        'GET /assignments/5/marking',
        (_) => {
          'questions': [
            {
              'questionId': 21,
              'position': 1,
              'type': 'nat',
              'text': 'Find the current.',
              'points': 3,
              'pending': 1,
              'total': 1,
              'working': {'policy': 'required', 'methodMarks': 1},
            },
          ],
          'answers': [
            {
              'answerId': 201,
              'questionId': 21,
              'student': _user('s1', 'Aarav Sharma'),
              'response': '2 A',
              'score': null,
              'autoScore': 2,
              'attachments': [],
              'workingMissing': true,
            },
          ],
        },
      );
      final cubit = MarkingCubit(assignmentId: 5, api: api);
      await cubit.load();
      expect(cubit.state.toMarkTotal, 1);
      expect(cubit.state.toMarkPending, 1);
      final a = cubit.state.selectedAnswers.single;
      expect(a.workingMissing, isTrue);
      expect(cubit.state.draftFor(a).score, 2);
      expect(cubit.state.draftFor(a).differsFrom(a), isTrue);
      expect(cubit.state.answersOf('s1').keys, [21]);
      expect(cubit.state.labels, {21: 'Q1'});
      final kept = MarkingCubit.withPending(cubit.state.questions.single, 0);
      expect(kept.working.methodMarks, 1);
      expect(kept.pending, 0);
      await cubit.close();
    });
  });

  group('AttendanceCubit', () {
    Map<String, dynamic> row(String id, String name, String? status) => {
      'student': _user(id, name),
      'rollNo': '0${id.substring(1)}',
      'status': status,
      'monthRate': 90,
      'last5': ['present', null, 'absent'],
    };
    Map<String, dynamic> sheetJson(String date, Map<String, String?> statuses) => {
      'date': date,
      'session': null,
      'counts': {
        'present': statuses.values.where((s) => s == 'present').length,
        'late': statuses.values.where((s) => s == 'late').length,
        'absent': statuses.values.where((s) => s == 'absent').length,
        'unmarked': statuses.values.where((s) => s == null).length,
      },
      'rows': [for (final e in statuses.entries) row(e.key, 'Student ${e.key}', e.value)],
    };

    test('loads the days and today, marks at once, and rolls back a refused change', () async {
      final (api, server) = _api();
      final register = <String, String?>{'s1': null, 's2': null, 's3': 'absent'};
      server.on('GET /classes/1/attendance/days', (o) {
        expect(o.queryParameters['limit'], 3);
        return [
          {'date': '2026-11-26', 'session': null, 'marked': true},
          {'date': '2026-11-24', 'session': null, 'marked': true},
        ];
      });
      server.on('GET /classes/1/attendance', (o) => sheetJson(o.queryParameters['date'] as String? ?? '2026-11-26', register));
      server.on('PUT /classes/1/attendance', (o) {
        final body = o.data as Map;
        for (final r in body['records'] as List) {
          register[(r as Map)['studentId'] as String] = r['status'] as String;
        }
        if (body['allPresent'] == true) {
          for (final k in register.keys.toList()) {
            register[k] ??= 'present';
          }
        }
        return sheetJson(body['date'] as String, register);
      });
      final cubit = AttendanceCubit(classId: 1, api: api);
      await cubit.load();
      expect(cubit.state.days.length, 2);
      expect(cubit.state.sheet!.counts.unmarked, 2);

      final saving = cubit.mark('s1', AttendanceStatus.late);
      expect(cubit.state.sheet!.rows.first.status, AttendanceStatus.late, reason: 'shows straight away');
      expect(cubit.state.sheet!.counts.late, 1);
      expect(await saving, isTrue);
      expect(register['s1'], 'late');

      server.failing.add('PUT /classes/1/attendance');
      final refused = cubit.mark('s2', AttendanceStatus.absent);
      expect(cubit.state.sheet!.rows[1].status, AttendanceStatus.absent);
      expect(await refused, isFalse);
      expect(cubit.state.sheet!.rows[1].status, isNull, reason: 'rolled back');
      expect(cubit.state.notice, saveAttendanceError);

      server.failing.clear();
      expect(await cubit.allPresent(), isTrue);
      expect(cubit.state.sheet!.counts.unmarked, 0);
      expect(cubit.state.sheet!.rows[2].status, AttendanceStatus.absent, reason: 'All present only fills the unmarked');
      expect(cubit.state.notice, isNull);

      await cubit.select(1);
      expect(server.calls.where((c) => c == 'GET /classes/1/attendance').length, 2);
      await cubit.close();
    });
  });

  group('MaterialsCubit', () {
    Map<String, dynamic> material(int id, String title, {String kind = 'link'}) => {
      'id': id,
      'classId': 1,
      'title': title,
      'kind': kind,
      'url': 'https://example.org/$id',
      'upload': null,
      'author': _user('t1', 'Meera Iyer'),
      'createdAt': '2026-11-20T10:00:00Z',
    };

    test('loads, adds a link and a file, and puts a refused delete back', () async {
      final (api, server) = _api();
      server.on('GET /classes/1/materials', (_) => [material(1, 'Lens notes')]);
      server.on('POST /classes/1/materials', (o) {
        final body = o.data as Map;
        return material(body['uploadId'] == null ? 2 : 3, body['title'] as String, kind: body['kind'] as String);
      });
      server.on('POST /uploads', (_) => {'id': 77, 'name': 'diagram.pdf', 'mimeType': 'application/pdf', 'sizeBytes': 3, 'url': '/api/v1/uploads/77'});
      final cubit = MaterialsCubit(classId: 1, api: api);
      await cubit.load();
      expect(cubit.state.items.single.title, 'Lens notes');

      expect(await cubit.addLink(title: 'Refraction video', kind: MaterialKind.video, url: 'https://youtu.be/x'), isNull);
      expect(
        await cubit.addFile(
          title: 'Diagram',
          file: const PickedFile(name: 'diagram.pdf', bytes: [1, 2, 3]),
        ),
        isNull,
      );
      expect(cubit.state.items.map((m) => m.title), ['Diagram', 'Refraction video', 'Lens notes']);
      expect(server.calls, contains('POST /uploads'));

      server.failing.add('DELETE /materials/1');
      await cubit.delete(1);
      expect(cubit.state.items.map((m) => m.id), [3, 2, 1]);
      expect(cubit.state.notice, contains("Couldn't delete Lens notes"));
      await cubit.close();
    });

    test('link and file checks', () {
      expect(linkProblem(''), 'Paste the link.');
      expect(linkProblem('example.org'), isNotNull);
      expect(linkProblem('https://example.org/a'), isNull);
      expect(fileProblem('notes.docx', 10), isNotNull);
      expect(fileProblem('scan.PDF', 10), isNull);
      expect(fileProblem('photo.jpg', UploadsApi.maxBytes + 1), contains('8 MB'));
      expect(titleFromFileName('lens_diagram.pdf'), 'lens diagram');
    });
  });

  group('AssignmentsCubit notes', () {
    test('saves an overall note and remembers it', () async {
      final (api, server) = _api();
      String? sent;
      server.on('PUT /assignments/9/students/s1/note', (o) {
        sent = (o.data as Map)['note'] as String;
        return null;
      });
      final cubit = AssignmentsCubit(classId: 1, api: api);
      expect(await cubit.saveNote(9, 's1', '  Good method. Check units.  '), isNull);
      expect(sent, 'Good method. Check units.');
      expect(cubit.state.noteFor(9, 's1'), 'Good method. Check units.');
      server.failing.add('PUT /assignments/9/students/s2/note');
      expect(await cubit.saveNote(9, 's2', 'x'), isNotNull);
      expect(cubit.state.noteFor(9, 's2'), '');
      await cubit.close();
    });
  });
}
