import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/classes/state/assignments_cubit.dart';
import 'package:tarklo/features/classes/state/classes_cubit.dart';
import 'package:tarklo/features/classes/state/load_status.dart';
import 'package:tarklo/features/classes/state/marking_cubit.dart';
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
      expect(cubit.state.writtenPending, 2);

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
      expect(cubit.state.writtenPending, 1);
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
      expect(cubit.state.writtenPending, 2);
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
}
