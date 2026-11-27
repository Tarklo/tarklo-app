import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/features/student/work/state/draft_saver.dart';
import 'package:tarklo/features/student/work/state/work_cubit.dart';
import 'package:tarklo/features/student/work/state/work_state.dart';

import 'fake_work_server.dart';

void main() {
  late FakeWorkServer server;

  WorkCubit cubit() => WorkCubit(assignmentId: assignmentId, api: server.api, saveDelay: const Duration(milliseconds: 10));

  Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 40));

  setUp(() => server = FakeWorkServer());

  test('loads drafts and flags into the attempt', () async {
    server.detail = detailJson(
      drafts: {
        101: {
          'response': {'choice': 1},
          'flagged': true,
        },
      },
    );
    final c = cubit();
    await c.load();
    expect(c.state.view, WorkView.attempt);
    expect(c.state.items.length, 6);
    expect(c.state.responses[101], {'choice': 1});
    expect(c.state.flags, {101});
    expect(c.state.answeredCount, 1);
    await c.close();
  });

  test('answers save after a pause, once per question, keeping working photos', () async {
    final c = cubit();
    await c.load();
    c.answer(103, {'value': '2'});
    c.answer(103, {'value': '24 Ω'});
    expect(c.state.save, SaveStatus.saving);
    await settle();
    final saves = server.saves();
    expect(saves.length, 1);
    expect(saves.single.path, '/me/assignments/$assignmentId/answers/103');
    expect(saves.single.data, {
      'response': {'value': '24 Ω'},
      'flagged': false,
    });
    expect(c.state.save, SaveStatus.saved);

    await c.addPhoto(103, bytes: Uint8List(10), name: 'working.jpg');
    await settle();
    expect(server.where('POST', '/uploads'), hasLength(1));
    expect(c.state.responses[103], {
      'value': '24 Ω',
      'attachments': [55],
    });
    c.answer(103, {'value': '24'});
    expect(c.state.responses[103]!['attachments'], [55]);
    c.removePhoto(103, 55);
    expect(c.state.responses[103]!.containsKey('attachments'), isFalse);
    await c.close();
  });

  test('a photo that is not an image or PDF is refused before uploading', () async {
    final c = cubit();
    await c.load();
    await c.addPhoto(103, bytes: Uint8List(10), name: 'notes.docx');
    expect(c.state.photoErrors[103], contains('PNG'));
    expect(server.where('POST', '/uploads'), isEmpty);
    await c.close();
  });

  test('flagging a group flags every part', () async {
    final c = cubit();
    await c.load();
    c.toggleFlag(c.state.items[4]);
    expect(c.state.flags, {105, 106});
    await settle();
    expect(server.saves().map((r) => (r.data as Map)['flagged']), [true, true]);
    await c.close();
  });

  test('a failed save stays queued and says so', () async {
    final c = cubit();
    await c.load();
    server.offline = true;
    c.answer(101, {'choice': 0});
    await settle();
    expect(c.state.save, SaveStatus.failed);
    expect(c.state.saveError, saveFailed);
    server.offline = false;
    expect(await c.saveNow(), isTrue);
    expect(c.state.save, SaveStatus.saved);
    await c.close();
  });

  test('submit saves what is left, then hands in the drafts with no body', () async {
    final c = cubit();
    await c.load();
    c.answer(101, {'choice': 1});
    expect(await c.submit(), isTrue);
    expect(server.saves(), hasLength(1));
    final submit = server.where('POST', '/me/assignments/$assignmentId/submit').single;
    expect(submit.data, isNull);
    expect(c.state.view, WorkView.handedIn);
    await c.close();
  });

  test('nothing is handed in while an answer will not save', () async {
    final c = cubit();
    await c.load();
    server.offline = true;
    c.answer(101, {'choice': 1});
    expect(await c.submit(), isFalse);
    expect(c.state.submitError, contains("haven't saved"));
    server.offline = false;
    await c.close();
  });

  test('released marks show the result with the last three in the class', () async {
    server.detail = detailJson(submission: releasedSubmission(), status: 'marked', score: 2, percent: 50);
    final c = cubit();
    await c.load();
    await settle();
    expect(c.state.view, WorkView.result);
    expect(c.state.responses[103], {'value': '6 Ω'});
    expect(c.state.lastThree, [80, 60, 50]);
    await c.close();
  });

  test('Ask about this mark sends a mark query on that question', () async {
    server.detail = detailJson(submission: releasedSubmission(), status: 'marked');
    final c = cubit();
    await c.load();
    await c.askAboutMark(103, 'Why did this lose a mark?');
    final body = server.where('POST', '/doubts').single.data as Map;
    expect(body['kind'], 'mark_query');
    expect(body['assignmentId'], assignmentId);
    expect(body['questionId'], 103);
    expect(body['classId'], 3);
    expect(c.state.queries[103]!.sent, isTrue);
    await c.close();
  });
}
