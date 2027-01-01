import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/doubts/state/doubts_cubit.dart';
import 'package:tarklo/features/student/doubts/state/doubts_logic.dart';
import 'package:tarklo/features/student/doubts/state/doubts_state.dart';
import 'package:tarklo/ui/ui.dart';

import 'doubts_fakes.dart';

Doubt doubt(Map<String, Object?> json) => Doubt.fromJson(json);

void main() {
  group('logic', () {
    test('tabs: open, answered and in class are open; solved and withdrawn are solved', () {
      expect(DoubtsTab.of(doubt(doubtJson(1))), DoubtsTab.open);
      expect(DoubtsTab.of(doubt(doubtJson(1, status: 'answered'))), DoubtsTab.open);
      expect(DoubtsTab.of(doubt(doubtJson(1, status: 'in_class'))), DoubtsTab.open);
      expect(DoubtsTab.of(doubt(doubtJson(1, status: 'solved'))), DoubtsTab.solved);
      expect(DoubtsTab.of(doubt(doubtJson(1, status: 'withdrawn'))), DoubtsTab.solved);
      expect(DoubtsTab.fromWire('solved'), DoubtsTab.solved);
      expect(DoubtsTab.fromWire('nope'), isNull);
    });

    test('status pills are calm: never coral or danger', () {
      for (final s in DoubtStatus.values) {
        expect([TkTone.coral, TkTone.danger], isNot(contains(doubtLook(s).tone)));
      }
      expect(doubtLook(DoubtStatus.open).label, 'Waiting');
      expect(doubtLook(DoubtStatus.answered).label, 'Answered');
      expect(doubtLook(DoubtStatus.inClass).label, 'In class');
      expect(doubtLook(DoubtStatus.solved).label, 'Solved');
    });

    test('where it came from', () {
      expect(whereLabel(doubt(doubtJson(1, where: whereJson()))), "Q3 · Ohm's law practice");
      expect(whereLabel(doubt(doubtJson(1, kind: 'mark_query', where: whereJson()))), "Q3 · Ohm's law practice · about a mark");
      expect(whereLabel(doubt(doubtJson(1, kind: 'extension', where: whereJson()))), "More time for Ohm's law practice");
      expect(whereLabel(doubt(doubtJson(1, doodleChatId: 4))), 'From a chat with Doodle');
      expect(whereLabel(doubt(doubtJson(1))), 'Not from homework');
    });

    test('withdraw only while open and before any teacher reply', () {
      expect(canWithdraw(doubt(doubtJson(1))), isTrue);
      expect(canWithdraw(doubt(doubtJson(1, status: 'answered'))), isFalse);
      final reopened = doubt(doubtJson(1, answeredAt: DateTime.now()));
      expect(canWithdraw(reopened), isFalse);
      final withReply = DoubtDetail.fromJson(doubtJson(1, thread: [messageJson(1, 'Hi')]));
      expect(canWithdraw(withReply, withReply.thread), isFalse);
    });

    test('teacher name: from the class, else whoever replied, else "your teacher"', () {
      final d = DoubtDetail.fromJson(doubtJson(1, thread: [messageJson(1, 'Hi', name: 'Mr Rao')]));
      expect(teacherFor(d, {7: 'Ms Iyer'}, d.thread), 'Ms Iyer');
      expect(teacherFor(d, const {}, d.thread), 'Mr Rao');
      expect(teacherFor(d, const {}), 'your teacher');
    });

    test('a first thread message that repeats the doubt is not shown twice', () {
      final d = DoubtDetail.fromJson(
        doubtJson(
          1,
          text: 'Why?',
          thread: [
            messageJson(1, 'Why?', role: 'student'),
            messageJson(2, 'Because.'),
          ],
        ),
      );
      expect(replies(d, d.thread).map((m) => m.text), ['Because.']);
    });
  });

  group('cubit', () {
    test('load opens the first open doubt, with teacher names from classes', () async {
      final cubit = DoubtsCubit(api: fakeApi(standardDoubtsServer()));
      await cubit.load();
      final s = cubit.state;
      expect(s.status, DoubtsLoad.loaded);
      expect(s.tab, DoubtsTab.open);
      expect(s.count(DoubtsTab.open), 3);
      expect(s.count(DoubtsTab.solved), 1);
      expect(s.selectedId, 1);
      expect(s.detail?.thread.single.text, 'Divide both sides by R: I = V / R.');
      expect(s.teachers[7], 'Ms Iyer');
      await cubit.close();
    });

    test('a doubt in the URL picks its own tab', () async {
      final cubit = DoubtsCubit(api: fakeApi(standardDoubtsServer()));
      await cubit.load(doubtId: 4);
      expect(cubit.state.tab, DoubtsTab.solved);
      expect(cubit.state.selectedId, 4);
      await cubit.close();
    });

    test('switching tabs opens the first doubt there', () async {
      final cubit = DoubtsCubit(api: fakeApi(standardDoubtsServer()));
      await cubit.load();
      await cubit.selectTab(DoubtsTab.solved);
      expect(cubit.state.selectedId, 4);
      expect(cubit.state.visible.map((d) => d.id), [4]);
      await cubit.close();
    });

    test('Thanks, got it: solved at once, and back if the server refuses', () async {
      final server = standardDoubtsServer();
      final cubit = DoubtsCubit(api: fakeApi(server));
      await cubit.load();
      await cubit.solve();
      expect(server.sent('POST /doubts/1/solve'), hasLength(1));
      expect(cubit.state.detail?.status, DoubtStatus.solved);
      expect(cubit.state.count(DoubtsTab.solved), 2);

      server.on('POST /doubts/3/solve', (_) => const FakeFailure(0));
      await cubit.select(3);
      await cubit.solve();
      expect(cubit.state.detail?.status, DoubtStatus.inClass);
      expect(cubit.state.actionError, solveError);
      await cubit.close();
    });

    test('a follow-up on an answered doubt opens it again', () async {
      final server = standardDoubtsServer();
      final cubit = DoubtsCubit(api: fakeApi(server));
      await cubit.load();
      final ok = await cubit.reply("  I'm still not sure why we divide  ");
      expect(ok, isTrue);
      expect(body(server.sent('POST /doubts/1/messages').single), {'text': "I'm still not sure why we divide"});
      // The server copy comes back after the reply; the optimistic status said open.
      expect(cubit.state.replied, 1);
      expect(cubit.state.busy, isNull);
      await cubit.close();
    });

    test('a reply that fails is taken back and says so', () async {
      final server = standardDoubtsServer();
      server.on('POST /doubts/1/messages', (_) => const FakeFailure(0));
      final cubit = DoubtsCubit(api: fakeApi(server));
      await cubit.load();
      final ok = await cubit.reply('Still confused');
      expect(ok, isFalse);
      expect(cubit.state.detail?.thread, hasLength(1));
      expect(cubit.state.detail?.status, DoubtStatus.answered);
      expect(cubit.state.actionError, replyError);
      await cubit.close();
    });

    test('withdraw works only before a teacher reply', () async {
      final server = standardDoubtsServer();
      final cubit = DoubtsCubit(api: fakeApi(server));
      await cubit.load();
      await cubit.withdraw();
      expect(server.sent('POST /doubts/1/withdraw'), isEmpty);

      await cubit.select(2);
      await cubit.withdraw();
      expect(server.sent('POST /doubts/2/withdraw'), hasLength(1));
      expect(cubit.state.detail?.status, DoubtStatus.withdrawn);
      expect(cubit.state.count(DoubtsTab.open), 2);
      await cubit.close();
    });

    test('a failed load can be tried again; a missing doubt says so', () async {
      final server = standardDoubtsServer();
      final ok = server.routes['GET /me/doubts']!;
      server.on('GET /me/doubts', (_) => const FakeFailure(0));
      final cubit = DoubtsCubit(api: fakeApi(server));
      await cubit.load();
      expect(cubit.state.status, DoubtsLoad.error);
      expect(cubit.state.error, doubtsLoadError);
      server.on('GET /me/doubts', ok);
      await cubit.load(doubtId: 99);
      expect(cubit.state.status, DoubtsLoad.loaded);
      expect(cubit.state.detailError, doubtMissing);
      await cubit.close();
    });
  });
}
