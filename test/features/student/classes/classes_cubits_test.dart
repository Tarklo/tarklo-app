import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/classes/state/class_detail_cubit.dart';
import 'package:tarklo/features/student/classes/state/classes_logic.dart';
import 'package:tarklo/features/student/classes/state/join_cubit.dart';
import 'package:tarklo/features/student/classes/state/student_classes_cubit.dart';

import 'fakes.dart';

void main() {
  group('StudentClassesCubit', () {
    test('loads classes, work and this week’s sessions', () async {
      final (api, server) = fakeApi(busyStudent());
      final c = StudentClassesCubit(api: api);
      await c.load();
      expect(c.state.status, LoadStatus.loaded);
      expect(c.state.classes, hasLength(3));
      expect(c.state.assignments, hasLength(6));
      expect(c.state.sessions, hasLength(4));
      final q = server.requests.firstWhere((r) => r.path == '/sessions').queryParameters;
      expect(q.keys, containsAll(['from', 'to']));
      await c.close();
    });

    test('a failed load says so; a failed timetable does not block the page', () async {
      final (api, server) = fakeApi(busyStudent());
      server.failing.add('GET /me/assignments');
      final c = StudentClassesCubit(api: api);
      await c.load();
      expect(c.state.status, LoadStatus.error);
      expect(c.state.error, loadClassesError);
      server.failing
        ..clear()
        ..add('GET /sessions');
      await c.load();
      expect(c.state.status, LoadStatus.loaded);
      expect(c.state.sessions, isNull);
      await c.close();
    });

    test('mute is instant and rolls back with a notice when refused', () async {
      final (api, server) = fakeApi(busyStudent());
      final c = StudentClassesCubit(api: api);
      await c.load();
      expect(await c.setMuted(1, true), isTrue);
      expect(c.state.byId(1)!.muted, isTrue);
      expect((server.requests.last.data as Map)['muted'], true);
      server.failing.add('PUT /classes/1/membership');
      final pending = c.setMuted(1, false);
      expect(c.state.byId(1)!.muted, isFalse, reason: 'optimistic');
      expect(await pending, isFalse);
      expect(c.state.byId(1)!.muted, isTrue);
      expect(c.state.notice, contains("Couldn't unmute Physics · 10 B"));
      c.dismissNotice();
      expect(c.state.notice, isNull);
      await c.close();
    });

    test('leaving removes the class and its work only once the server agrees', () async {
      final (api, server) = fakeApi(busyStudent());
      final c = StudentClassesCubit(api: api);
      await c.load();
      server.failing.add('DELETE /classes/1/membership');
      expect(await c.leave(1), isFalse);
      expect(c.state.byId(1), isNotNull);
      expect(c.state.notice, contains("Couldn't leave"));
      server.failing.clear();
      expect(await c.leave(1), isTrue);
      expect(c.state.byId(1), isNull);
      expect(c.state.assignments.where((a) => a.classId == 1), isEmpty);
      await c.close();
    });

    test('a joined class is added with the fresh work', () async {
      final (api, _) = fakeApi(busyStudent());
      final c = StudentClassesCubit(api: api);
      await c.load();
      c.addJoined(ClassSummary.fromJson(klass(4, '10 C', 'English')), [StudentAssignment.fromJson(work(40, 4, 'Essay'))]);
      expect(c.state.classes.last.id, 4);
      expect(c.state.assignments.single.title, 'Essay');
      await c.close();
    });
  });

  group('JoinCubit', () {
    test('a short code is an inline error that shakes again on repeat', () async {
      final (api, server) = fakeApi(busyStudent());
      final j = JoinCubit(api: api);
      j.setCode('k4x');
      await j.find();
      expect(j.state.error, codeTooShort);
      final n = j.state.errorCount;
      await j.find();
      expect(j.state.errorCount, n + 1);
      expect(server.calls, isEmpty);
      j.setCode('k4x92');
      expect(j.state.error, isNull, reason: 'typing clears it');
      await j.close();
    });

    test('an unknown code says to check it with the teacher', () async {
      final (api, _) = fakeApi(busyStudent());
      final j = JoinCubit(api: api)..setCode('ZZZZZZ');
      await j.find();
      expect(j.state.step, JoinStep.code);
      expect(j.state.error, noClassForCode);
      await j.close();
    });

    test('a code from a link looks the class up, then join shows what is waiting', () async {
      final (api, server) = fakeApi(busyStudent());
      final j = JoinCubit(api: api);
      await j.prefill('k4x-92q');
      expect(j.state.step, JoinStep.found);
      expect(j.state.preview!.teacherName, 'Priya Menon');
      expect(server.requests.last.queryParameters['code'], 'K4X92Q');
      server.on('GET /me/assignments', (_) => [work(40, 4, 'Essay plan', days: 0), work(41, 4, 'Reading log', days: 4), work(11, 1, 'Other class')]);
      await j.join();
      expect(j.state.step, JoinStep.joined);
      expect(j.state.joined!.id, 4);
      expect((server.requests.firstWhere((r) => r.path == '/classes/join').data as Map)['code'], 'K4X92Q');
      expect(j.state.waiting.map((a) => a.title), ['Essay plan', 'Reading log']);
      expect(j.state.work, hasLength(3));
      j.reset();
      expect(j.state.step, JoinStep.code);
      expect(j.state.code, '');
      await j.close();
    });

    test('a failed join stays on the found step with an inline error', () async {
      final (api, server) = fakeApi(busyStudent());
      server.failing.add('POST /classes/join');
      final j = JoinCubit(api: api);
      await j.prefill('K4X92Q');
      await j.join();
      expect(j.state.step, JoinStep.found);
      expect(j.state.error, "Couldn't join 10 C. Check your connection and try again.");
      await j.close();
    });
  });

  group('ClassDetailCubit', () {
    test('loads each tab once, posts pinned first', () async {
      final (api, server) = fakeApi(busyStudent());
      final d = ClassDetailCubit(classId: 1, api: api);
      await d.ensure(StudentClassTab.stream);
      await d.ensure(StudentClassTab.stream);
      expect(server.calls.where((c) => c == 'GET /classes/1/posts'), hasLength(1));
      expect(d.state.posts.data!.first.pinned, isTrue);
      await d.ensure(StudentClassTab.people);
      expect(d.state.people.data!.students, hasLength(6));
      await d.ensure(StudentClassTab.classwork);
      expect(d.state.materials.idle, isTrue);
      await d.close();
    });

    test('a comment appears at once and is replaced by the saved one', () async {
      final (api, _) = fakeApi(busyStudent());
      final d = ClassDetailCubit(classId: 1, api: api);
      await d.loadPosts();
      final pending = d.addComment(
        103,
        '  Got it  ',
        me: const UserRef(id: 's1', name: 'Aarav Shah', initials: 'AS'),
      );
      Post p() => d.state.posts.data!.firstWhere((p) => p.id == 103);
      expect(p().comments.last.id, lessThan(0));
      expect(await pending, isTrue);
      expect(p().comments.last.id, 9);
      expect(p().comments.last.body, 'Got it');
      expect(await d.addComment(103, '   '), isFalse);
      await d.close();
    });

    test('a refused comment is taken back with an inline error', () async {
      final (api, server) = fakeApi(busyStudent());
      server.failing.add('POST /posts/103/comments');
      final d = ClassDetailCubit(classId: 1, api: api);
      await d.loadPosts();
      expect(await d.addComment(103, 'Hello'), isFalse);
      expect(d.state.posts.data!.firstWhere((p) => p.id == 103).comments, hasLength(1));
      expect(d.state.commentErrors[103], contains("Couldn't post your comment"));
      d.clearCommentError(103);
      expect(d.state.commentErrors, isEmpty);
      await d.close();
    });

    test('an attachment finds its material, loading materials first', () async {
      final (api, _) = fakeApi(busyStudent());
      final d = ClassDetailCubit(classId: 1, api: api);
      expect((await d.materialFor('Series and parallel notes.pdf'))?.id, 1);
      expect(await d.materialFor('Something else.pdf'), isNull);
      await d.close();
    });

    test('a failed tab load has a message for Try again', () async {
      final (api, server) = fakeApi(busyStudent());
      server.failing.add('GET /classes/1/materials');
      final d = ClassDetailCubit(classId: 1, api: api);
      await d.ensure(StudentClassTab.materials);
      expect(d.state.materials.status, LoadStatus.error);
      expect(d.state.materials.error, contains("Couldn't load the materials"));
      await d.close();
    });
  });
}
