import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/papers/state/papers_cubit.dart';

import 'fakes.dart';

void main() {
  late FakeServer server;
  late Map<int, Map<String, Object?>> bank;
  final exported = <(int, bool, bool)>[];

  Future<String> exporter(PaperDetail p, {required bool answerKey, required bool setB}) async {
    exported.add((p.id, answerKey, setB));
    return 'paper.pdf';
  }

  PapersCubit cubit() => PapersCubit(api: fakeApi(server), exporter: exporter);

  setUp(() {
    exported.clear();
    server = FakeServer();
    bank = {for (var i = 1; i <= 6; i++) i: questionJson(i, points: i)};
    server
      ..on('GET /papers', (_) => [summaryJson(1), summaryJson(2, status: 'ready')])
      ..on(
        'GET /papers/1',
        (_) => detailJson(
          1,
          sections: [
            [bank[1]!, bank[2]!, bank[3]!],
            [],
            [],
          ],
        ),
      )
      ..on('GET /papers/2', (_) => detailJson(2, status: 'ready'))
      ..on('PUT /papers/1/sections', echoSections(1, bank))
      ..on('PUT /papers/2/sections', echoSections(2, bank));
  });

  test('load opens the first paper, or the one in the URL', () async {
    final c = cubit();
    await c.load();
    expect(c.state.status, LoadStatus.loaded);
    expect(c.state.papers.length, 2);
    expect(c.state.selectedId, 1);
    expect(c.state.detail!.questionCount, 3);
    expect(c.state.draftCount, 1);

    final d = cubit();
    await d.load(selectId: 2);
    expect(d.state.selectedId, 2);
    expect(d.state.detail!.status, PaperStatus.ready);
  });

  test('a failed list load says what to do next', () async {
    server.on('GET /papers', (_) => const FakeError(0));
    final c = cubit();
    await c.load();
    expect(c.state.status, LoadStatus.error);
    expect(c.state.error, "Couldn't load your papers. Check your connection and try again.");
  });

  test('a missing paper says it may have been deleted', () async {
    final c = cubit();
    await c.load(selectId: 99);
    expect(c.state.detailStatus, LoadStatus.error);
    expect(c.state.detailError, contains('may have been deleted'));
  });

  test('moving a question shows at once and saves every section', () async {
    final c = cubit();
    await c.load();
    final save = c.moveQuestion(0, 2, -1);
    expect([for (final q in c.state.detail!.sections[0].items) q.id], [1, 3, 2], reason: 'optimistic');
    await save;
    final body = server.sent('PUT /papers/1/sections').single.data as Map<String, dynamic>;
    final refs = [for (final r in (body['sections'] as List)[0]['items'] as List) r['questionId']];
    expect(refs, [1, 3, 2]);
    expect((body['sections'] as List).length, 3);
    expect([for (final q in c.state.detail!.sections[0].items) q.id], [1, 3, 2]);
    expect(c.state.saveError, isNull);
  });

  test('a failed save rolls back and shows an inline error', () async {
    server.on('PUT /papers/1/sections', (_) => const FakeError(0));
    final c = cubit();
    await c.load();
    await c.moveQuestion(0, 0, 1);
    expect([for (final q in c.state.detail!.sections[0].items) q.id], [1, 2, 3]);
    expect(c.state.saveError, "Couldn't save that change. Check your connection and try again.");
  });

  test('editing a ready paper moves it back to draft in the list too', () async {
    final c = cubit();
    await c.load(selectId: 2);
    final save = c.addQuestions(1, [QuestionSummary.fromJson(bank[4]!)]);
    expect(c.state.detail!.status, PaperStatus.draft);
    expect(c.state.papers.firstWhere((p) => p.id == 2).status, PaperStatus.draft);
    expect(await save, 1);
    await pumpEventQueue();
    expect(c.state.detail!.totalMarks, 4);
    expect(c.state.flash.single.questionId, 4);
  });

  test('adding skips questions already in the paper', () async {
    final c = cubit();
    await c.load();
    final added = await c.addQuestions(2, [QuestionSummary.fromJson(bank[2]!), QuestionSummary.fromJson(bank[5]!)]);
    expect(added, 1);
    await pumpEventQueue();
    expect([for (final q in c.state.detail!.sections[2].items) q.id], [5]);
    expect(c.state.detail!.totalMarks, 1 + 2 + 3 + 5);
  });

  test('remove and Undo put the question back in its place', () async {
    final c = cubit();
    await c.load();
    final removed = await c.removeQuestion(0, 1);
    expect([for (final q in c.state.detail!.sections[0].items) q.id], [1, 3]);
    await pumpEventQueue();
    await c.restoreQuestion(removed!);
    expect([for (final q in c.state.detail!.sections[0].items) q.id], [1, 2, 3]);
    expect(c.state.flash.single.questionId, 2);
    expect(server.sent('PUT /papers/1/sections').length, 2);
  });

  test('only the latest save replaces local state', () async {
    var calls = 0;
    server.on('PUT /papers/1/sections', (o) {
      calls++;
      return echoSections(1, bank)(o);
    });
    final c = cubit();
    await c.load();
    final a = c.moveQuestion(0, 0, 1); // [2,1,3]
    final b = c.moveQuestion(0, 1, 1); // [2,3,1]
    await Future.wait([a, b]);
    expect(calls, 2);
    expect([for (final q in c.state.detail!.sections[0].items) q.id], [2, 3, 1]);
  });

  test('renaming a section keeps its questions', () async {
    final c = cubit();
    await c.load();
    await c.renameSectionAt(0, 'Part A', 'Pick one');
    final body = server.sent('PUT /papers/1/sections').single.data as Map<String, dynamic>;
    expect((body['sections'] as List)[0]['name'], 'Part A');
    expect((body['sections'] as List)[0]['note'], 'Pick one');
    expect(((body['sections'] as List)[0]['items'] as List).length, 3);
  });

  test('Make Set B records hasSetB and shows Set B with Folio’s note', () async {
    server.on('PUT /papers/1', (_) => {...detailJson(1), 'hasSetB': true});
    final c = cubit();
    await c.load();
    await c.makeSetB();
    final body = server.sent('PUT /papers/1').single.data as Map<String, dynamic>;
    expect(body, {'hasSetB': true});
    expect(c.state.detail!.hasSetB, isTrue);
    expect(c.state.detail!.questionCount, 3, reason: 'sections stay as they were');
    expect(c.state.showSetB, isTrue);
    expect(c.state.folioNote, FolioNote.setB);
  });

  test('Download makes the PDF of the set on show, then marks the paper ready', () async {
    server.on('PUT /papers/1', (_) => detailJson(1, status: 'ready'));
    final c = cubit();
    await c.load();
    c.toggleKey();
    final name = await c.download();
    expect(name, 'paper.pdf');
    expect(exported.single, (1, true, false));
    final body = server.sent('PUT /papers/1').single.data as Map<String, dynamic>;
    expect(body, {'status': 'ready'});
    expect(c.state.detail!.status, PaperStatus.ready);
    expect(c.state.papers.firstWhere((p) => p.id == 1).status, PaperStatus.ready);
    expect(c.state.downloaded, isTrue);
    await c.close();
  });

  test('a ready paper is not patched again on download', () async {
    final c = cubit();
    await c.load(selectId: 2);
    await c.download();
    expect(server.sent('PUT /papers/2'), isEmpty);
    await c.close();
  });

  test('create opens the new paper at the top of the list', () async {
    server.on('POST /papers', (o) => {...detailJson(7), 'title': (o.data as Map)['title']});
    final c = cubit();
    await c.load();
    c.setFilter(PaperFilter.ready);
    final p = await c.create(title: '  Monthly test  ', classLabel: ' ', durationMinutes: 45, targetMarks: 20, folioDraft: true);
    final body = server.sent('POST /papers').single.data as Map<String, dynamic>;
    expect(body, {'title': 'Monthly test', 'durationMinutes': 45, 'targetMarks': 20});
    expect(p!.id, 7);
    expect(c.state.papers.first.id, 7);
    expect(c.state.selectedId, 7);
    expect(c.state.filter, PaperFilter.all);
    expect(c.state.folioNote, FolioNote.draft);
  });

  test('delete opens the next paper', () async {
    server.on('DELETE /papers/1', (_) => null);
    final c = cubit();
    await c.load();
    final r = await c.deleteSelected();
    expect(r, (ok: true, next: 2));
    expect(c.state.papers.map((p) => p.id), [2]);
    await pumpEventQueue();
    expect(c.state.selectedId, 2);
  });

  test('a failed delete keeps the paper and says so', () async {
    server.on('DELETE /papers/1', (_) => const FakeError(403, 'forbidden'));
    final c = cubit();
    await c.load();
    final r = await c.deleteSelected();
    expect(r.ok, isFalse);
    expect(c.state.papers.length, 2);
    expect(c.state.saveError, "Couldn't delete the paper. Forbidden.");
  });
}
