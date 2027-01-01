import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/doubts/state/doubts_cubit.dart';
import 'package:tarklo/features/doubts/state/doubts_logic.dart';
import 'package:tarklo/features/doubts/state/doubts_state.dart';

import 'doubts_fakes.dart';

DoubtsCubit cubitOn(DoubtsFakeServer server) => DoubtsCubit(api: server.api(), leaveDelay: Duration.zero);

void main() {
  test('loads classes, counts, groups and both lists', () async {
    final server = standardServer();
    final cubit = cubitOn(server);
    await cubit.start();
    final s = cubit.state;
    expect(s.status, DoubtsLoad.ready);
    expect(s.classes.map((c) => c.name), ['10 B', '10 A']);
    expect(s.stats!.open, 4);
    expect(s.groups.length, 2);
    expect(s.open.length, 4);
    expect(s.answered.single.id, 9);
    expect(server.callsTo('GET', '/doubts').map((c) => c.query['status']), containsAll(['open', 'answered']));
    await cubit.close();
  });

  test('a failed load says what to do, and Try again recovers', () async {
    var fail = true;
    final server = standardServer(
      extra: {
        'GET /doubts/stats': (_) => fail ? const Fail.offline() : {'open': 0, 'answeredThisWeek': 0, 'medianReplyMinutes': null, 'settledByDoodle': null},
      },
    );
    final cubit = cubitOn(server);
    await cubit.start();
    expect(cubit.state.status, DoubtsLoad.failed);
    expect(cubit.state.error, DoubtsCubit.loadErrorText);
    fail = false;
    await cubit.retry();
    expect(cubit.state.status, DoubtsLoad.ready);
    await cubit.close();
  });

  test('the class filter goes to every request and clears the selection', () async {
    final server = standardServer();
    final cubit = cubitOn(server);
    await cubit.start();
    cubit.toggleGroupFilter('class-1');
    cubit.chooseClass(2);
    await cubit.stream.firstWhere((s) => s.status == DoubtsLoad.ready);
    expect(cubit.state.classId, 2);
    expect(cubit.state.groupKey, isNull);
    expect(server.callsTo('GET', '/doubts/groups').last.query['classId'], 2);
    expect(server.callsTo('GET', '/doubts/stats').last.query['classId'], 2);
    expect(cubit.state.route, '/doubts?class=2');
    await cubit.close();
  });

  test('Show their doubts filters the inbox to the group', () async {
    final cubit = cubitOn(standardServer());
    await cubit.start();
    cubit.toggleGroupFilter('class-1-question-31');
    expect(cubit.state.inbox.map((d) => d.id), [1, 2, 3]);
    cubit.toggleGroupFilter('class-1-question-31');
    expect(cubit.state.inbox.length, 4);
    await cubit.close();
  });

  test('opening a doubt loads its thread and shared chat, and lives in the route', () async {
    final cubit = cubitOn(standardServer());
    await cubit.start(doubtId: 1);
    if (cubit.state.detailStatus != DoubtsLoad.ready) await cubit.stream.firstWhere((s) => s.detailStatus == DoubtsLoad.ready);
    expect(cubit.state.route, '/doubts?doubt=1');
    expect(cubit.state.detail?.chat.length, 2);
    cubit.toggle(1);
    expect(cubit.state.openId, isNull);
    expect(cubit.state.route, '/doubts');
    await cubit.close();
  });

  test('a link to an answered doubt opens the Answered tab', () async {
    final cubit = cubitOn(standardServer());
    await cubit.start(doubtId: 9);
    expect(cubit.state.tab, InboxTab.answered);
    await cubit.close();
  });

  test('replying answers the doubt: it leaves Open, the counts and group shrink', () async {
    final server = standardServer();
    final cubit = cubitOn(server);
    await cubit.start();
    cubit.open(2);
    final ok = await cubit.reply(2, '  Divide V by R.  ');
    expect(ok, isTrue);
    expect(server.callsTo('POST', '/doubts/2/messages').single.body, {'text': 'Divide V by R.'});
    final s = cubit.state;
    expect(s.open.map((d) => d.id), [1, 3, 4]);
    expect(s.answered.first.id, 2);
    expect(s.answered.first.status, DoubtStatus.answered);
    expect(s.openId, isNull);
    final g = s.groupFor('class-1-question-31')!;
    expect(g.count, 2);
    expect(g.students.map((u) => u.name), ['Aarav Shah']);
    expect(s.notice, 'Sana sees your reply in their doubts');
    await cubit.close();
  });

  test('a failed reply stays inline and keeps the doubt open', () async {
    final server = standardServer(extra: {'POST /doubts/2/messages': (_) => const Fail.offline()});
    final cubit = cubitOn(server);
    await cubit.start();
    final ok = await cubit.reply(2, 'Try again');
    expect(ok, isFalse);
    expect(cubit.state.errors[DoubtKeys.reply(2)], DoubtsCubit.sendErrorText);
    expect(cubit.state.open.length, 4);
    expect(cubit.state.busy, isEmpty);
    await cubit.close();
  });

  test('I’ll teach it in class sends the group’s ids and removes the group', () async {
    final server = standardServer();
    final cubit = cubitOn(server);
    await cubit.start();
    cubit.toggleGroupFilter('class-1-question-31');
    await cubit.groupInClass('class-1-question-31');
    expect(server.callsTo('POST', '/doubts/in-class').single.body, {
      'ids': [1, 2, 3],
    });
    expect(cubit.state.groups.map((g) => g.key), ['class-1']);
    expect(cubit.state.groupKey, isNull);
    expect(cubit.state.answered.where((d) => d.status == DoubtStatus.inClass).length, 3);
    expect(cubit.state.notice, contains('The 2 students get a note'));
    await cubit.close();
  });

  test('Reply to all sends one reply to every doubt in the group', () async {
    final server = standardServer();
    final cubit = cubitOn(server);
    await cubit.start();
    cubit.openComposer('class-1-question-31');
    expect(cubit.state.composing, 'class-1-question-31');
    await cubit.groupReply('class-1-question-31', 'V goes on top.');
    expect(server.callsTo('POST', '/doubts/reply-all').single.body, {
      'ids': [1, 2, 3],
      'text': 'V goes on top.',
    });
    expect(cubit.state.composing, isNull);
    expect(cubit.state.open.map((d) => d.id), [4]);
    await cubit.close();
  });

  test('opening a doubt closes a Reply to all box, so one primary shows at a time', () async {
    final cubit = cubitOn(standardServer());
    await cubit.start();
    cubit.openComposer('class-1');
    cubit.open(1);
    expect(cubit.state.composing, isNull);
    cubit.openComposer('class-1');
    expect(cubit.state.openId, isNull);
    await cubit.close();
  });

  test("Folio reads the biggest group from the students' own words", () async {
    final server = standardServer();
    final cubit = cubitOn(server);
    await cubit.start();
    await pumpEventQueue();
    expect(cubit.state.folioRead?.groupKey, 'class-1-question-31');
    expect(cubit.state.folioRead?.reteach, 'Rearrange V = I R before putting numbers in.');
    final sent = server.callsTo('POST', '/folio/agents/doubt_groups').single.body as Map;
    expect(sent['className'], '10 B');
    expect((sent['doubts'] as List).map((d) => (d as Map)['studentName']), contains('Aarav Shah'));
    await cubit.close();
  });

  test('Folio drafts replies, and says so when it cannot', () async {
    final server = standardServer();
    final cubit = cubitOn(server);
    await cubit.start();
    expect(await cubit.draftGroupReply('class-1-question-31'), 'Start from V = I R and divide both sides by R.');
    expect(await cubit.draftReply(1), 'Start from V = I R and divide both sides by R.');
    server.routes['POST /folio/agents/doubt_reply'] = (_) => Fail(503, 'down');
    expect(await cubit.draftReply(1), isNull);
    expect(cubit.state.folioFailed[DoubtKeys.draft(1)], isTrue);
    await cubit.close();
  });

  test('a practice set for a group goes to a Folio chat with the students attached', () async {
    final server = standardServer();
    final cubit = cubitOn(server);
    await cubit.start();
    await cubit.groupPractice('class-1-question-31');
    expect(cubit.state.folioAsks['class-1-question-31']?.chatId, 70);
    final chat = server.callsTo('POST', '/folio/chats').single.body as Map;
    expect((chat['context'] as List).map((c) => (c as Map)['label']), containsAll(['10 B', 'Aarav Shah', 'Sana Qureshi']));
    await cubit.close();
  });

  group('logic', () {
    test('names and labels', () {
      expect(namesList(['Aarav Shah']), 'Aarav');
      expect(namesList(['Aarav Shah', 'Sana Q']), 'Aarav and Sana');
      expect(namesList(['A x', 'B x', 'C x', 'D x', 'E x', 'F x']), 'A, B, C and 3 more');
      expect(whereLabel(null), 'Not in an assignment');
      expect(whereLabel(const DoubtWhere(assignmentId: 1, assignmentTitle: 'Lens practice', questionId: 2, position: 5)), 'Lens practice · Q5');
      expect(doubtsRoute(classId: 3, doubtId: 12), '/doubts?class=3&doubt=12');
      expect(doubtsRoute(), '/doubts');
      expect(kindLabel(DoubtKind.doubt), isNull);
      expect(kindLabel(DoubtKind.markQuery), 'Asks about a mark');
    });

    test('the summary line counts from the server, and says when all is done', () {
      const g = DoubtGroup(
        key: 'k',
        classInfo: ClassRef(id: 1, name: '10 B'),
        where: DoubtWhere(assignmentId: 1, assignmentTitle: 'Ohm’s law practice', questionId: 2, position: 3),
        count: 6,
        students: [
          UserRef(id: 'a', name: 'A', initials: 'A'),
          UserRef(id: 'b', name: 'B', initials: 'B'),
        ],
      );
      expect(summaryHeadline(open: 8, groups: [g]), '8 open doubts, in 1 place. The most: 2 students in 10 B on Ohm’s law practice · Q3.');
      expect(summaryHeadline(open: 0, groups: const []), startsWith('All caught up'));
    });

    test('groupsWithout drops empty groups and re-sorts by count', () {
      UserRef u(String id) => UserRef(id: id, name: id, initials: id);
      Doubt d(int id, String s) => Doubt(
        id: id,
        student: u(s),
        classInfo: const ClassRef(id: 1, name: '10 B'),
        createdAt: DateTime(2026),
        lastMessageAt: DateTime(2026),
      );
      final groups = [
        DoubtGroup(
          key: 'a',
          classInfo: const ClassRef(id: 1, name: '10 B'),
          count: 3,
          students: [u('x'), u('y')],
          doubtIds: const [1, 2, 3],
        ),
        DoubtGroup(
          key: 'b',
          classInfo: const ClassRef(id: 1, name: '10 B'),
          count: 2,
          students: [u('z')],
          doubtIds: const [4, 5],
        ),
        DoubtGroup(
          key: 'c',
          classInfo: const ClassRef(id: 1, name: '10 B'),
          count: 1,
          students: [u('w')],
          doubtIds: const [6],
        ),
      ];
      final left = groupsWithout(groups, {1, 2, 6}, [d(3, 'y'), d(4, 'z'), d(5, 'z')]);
      expect(left.map((g) => g.key), ['b', 'a']);
      expect(left.last.students.map((s) => s.id), ['y']);
      expect(left.last.count, 1);
    });
  });
}
