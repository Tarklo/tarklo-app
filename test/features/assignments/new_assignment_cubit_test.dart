import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/assignments/state/assignment_draft.dart';
import 'package:tarklo/features/assignments/state/new_assignment_cubit.dart';
import 'package:tarklo/features/assignments/state/new_assignment_state.dart';

import 'fake_api.dart';

void main() {
  final now = DateTime(2026, 11, 26, 15);
  late FakeServer server;

  NewAssignmentCubit make() => NewAssignmentCubit(api: server.api, clock: () => now, searchDelay: Duration.zero);

  setUp(() {
    server = FakeServer();
    NewAssignmentCubit.clearParked();
  });

  test('class and paper from the route: ticked, questions added, title taken from the paper', () async {
    final c = make();
    await c.start(classId: 3, paperId: 5);
    final s = c.state;
    expect(s.booting, isFalse);
    expect(s.draft.classIds, [3]);
    expect(s.pickedClassNames, ['10 B']);
    expect(s.draft.questions.map((q) => q.ref.questionId), [11, 12]);
    expect(s.draft.totalMarks, 3);
    expect(s.draft.sourcePaperId, 5);
    expect(s.draft.title, "Ohm's law quiz");
    expect(s.draft.instructions, 'Show your working.');
    expect(s.source, QuestionSource.paper);
    expect(s.openPaperId, 5);
    expect(s.firstIncomplete(now), AssignStep.review);
    await c.close();
  });

  test('a class id the teacher does not teach is dropped once classes load', () async {
    final c = make();
    await c.start(classId: 99);
    expect(c.state.draft.classIds, isEmpty);
    expect(c.state.firstIncomplete(now), AssignStep.classes);
    await c.close();
  });

  test('classes that fail to load keep you on the class step with the error', () async {
    server.failClasses = true;
    final c = make();
    await c.start(classId: 3);
    expect(c.state.classes.hasError, isTrue);
    expect(c.state.classes.error, "Couldn't load your classes. Check your connection and try again.");
    expect(c.state.firstIncomplete(now), AssignStep.classes);
    await c.close();
  });

  test('validation shows inline errors, shakes again on each try, and clears on change', () async {
    final c = make();
    await c.start();
    expect(c.validate(AssignStep.classes), isFalse);
    expect(c.state.errors.classes, isTrue);
    expect(c.validate(AssignStep.classes), isFalse);
    expect(c.state.errors.shake, 2);
    c.toggleClass(3);
    expect(c.state.errors.classes, isFalse);
    expect(c.validateBefore(AssignStep.review), AssignStep.questions);
    expect(c.state.errors.questions, isTrue);
    await c.close();
  });

  test('the running list: toggle, reorder, points, remove', () async {
    final c = make();
    await c.start(classId: 3, paperId: 5);
    final extra = PickedQuestion(
      ref: const QuestionRef(type: QuestionType.nat, questionId: 21),
      text: 'Lens power',
      type: QuestionType.nat,
      points: 2,
    );
    c.toggleQuestion(extra);
    expect(c.state.draft.questions.length, 3);
    c.moveQuestion(2, 0);
    expect(c.state.draft.questions.first.ref.questionId, 21);
    c.setPoints(extra.ref, 0);
    expect(c.state.draft.questions.first.points, 1);
    c.setPoints(extra.ref, 5);
    expect(c.state.draft.totalMarks, 8);
    c.toggleQuestion(extra);
    expect(c.state.draft.questions.length, 2);
    for (final q in [...c.state.draft.questions]) {
      c.removeQuestion(q.ref);
    }
    expect(c.state.draft.sourcePaperId, isNull);
    await c.close();
  });

  test('using a paper twice adds nothing new', () async {
    final c = make();
    await c.start(classId: 3);
    expect(await c.usePaper(5), 2);
    expect(await c.usePaper(5), 0);
    expect(c.state.draft.questions.length, 2);
    await c.close();
  });

  test('banks load on first view and search goes to the server', () async {
    final c = make();
    await c.start(classId: 3);
    c.setSource(QuestionSource.bank);
    await pumpEventQueue();
    expect(c.state.banks.data?.single.name, "Ohm's law");
    expect(c.state.bankQuestions.data?.single.id, 21);
    c.setTypeFilter(QuestionType.nat);
    c.setSearch('lens');
    await pumpEventQueue();
    final req = server.lastRequest('GET', '/questions');
    expect(req.queryParameters, {'type': 'nat', 'q': 'lens'});
    await c.close();
  });

  test('past assignments pick the first one and reuse the bank question', () async {
    final c = make();
    await c.start(classId: 3);
    c.setSource(QuestionSource.past);
    await pumpEventQueue();
    expect(c.state.pastId, 40);
    final pq = PickedQuestion.fromPast(c.state.selectedPast!.questions.single);
    expect(pq.ref, const QuestionRef(type: QuestionType.mcq, questionId: 11));
    await c.close();
  });

  test('assign sends the draft, keeps the result and forgets any parked draft', () async {
    final c = make();
    await c.start(classId: 3, paperId: 5);
    c.toggleClass(4);
    c.setOptions(piloHints: true);
    expect(await c.assign(), isNull);
    expect(c.state.assignStatus, SubmitStatus.success);
    expect(c.state.result!.map((r) => r.id), [103, 104]);
    final body = server.lastRequest('POST', '/assignments').data as Map<String, dynamic>;
    expect(body['status'], 'assigned');
    expect(body['classIds'], [3, 4]);
    expect(body['piloHints'], isTrue);
    expect(body['sourcePaperId'], 5);
    expect(body['dueAt'], DateTime(2026, 11, 27, 23, 59).toUtc().toIso8601String());
    await c.close();
    expect(NewAssignmentCubit.parked, isNull);
  });

  test('assign stops at the first step that needs something', () async {
    final c = make();
    await c.start(classId: 3, paperId: 5);
    c.setTitle('');
    expect(await c.assign(), AssignStep.settings);
    expect(c.state.errors.title, titleMissing);
    expect(server.requests.where((r) => r.method == 'POST'), isEmpty);
    await c.close();
  });

  test('a server refusal shows its message inline and lets you try again', () async {
    server
      ..assignStatus = 400
      ..assignError = 'Pick a due date in the future.';
    final c = make();
    await c.start(classId: 3, paperId: 5);
    await c.assign();
    expect(c.state.assignStatus, SubmitStatus.idle);
    expect(c.state.submitError, 'Pick a due date in the future.');
    await c.close();
  });

  test('save as draft needs a title but not a due date', () async {
    final c = make();
    await c.start(classId: 3, paperId: 5);
    c.pickDueDate(DateTime(2026, 11, 26));
    c.setDueTime(DueTime.morning);
    expect(await c.saveDraft(), isNull);
    final body = server.lastRequest('POST', '/assignments').data as Map<String, dynamic>;
    expect(body['status'], 'draft');
    expect(body.containsKey('dueAt'), isFalse);
    expect(c.state.draftStatus, SubmitStatus.success);
    await c.close();
  });

  test('an unfinished draft is kept for the next visit, but not for another class', () async {
    final first = make();
    await first.start(classId: 3, paperId: 5);
    await first.close();
    expect(NewAssignmentCubit.parked?.questions.length, 2);

    final other = make();
    await other.start(classId: 4);
    expect(other.state.restoredDraft, isFalse);
    expect(other.state.draft.questions, isEmpty);
    await other.close();

    final again = make();
    await again.start(classId: 3);
    expect(again.state.restoredDraft, isTrue);
    expect(again.state.draft.title, "Ohm's law quiz");
    expect(NewAssignmentCubit.parked, isNull);
    await again.close();
  });

  test('set another keeps the classes and clears the rest', () async {
    final c = make();
    await c.start(classId: 3, paperId: 5);
    await c.assign();
    c.startAnother();
    expect(c.state.draft.classIds, [3]);
    expect(c.state.draft.questions, isEmpty);
    expect(c.state.draft.title, isEmpty);
    expect(c.state.result, isNull);
    expect(c.state.assignStatus, SubmitStatus.idle);
    await c.close();
  });

  test('also save as a paper splits objective and written questions', () async {
    final c = make();
    await c.start(classId: 3, paperId: 5);
    await c.assign();
    await c.saveAsPaper();
    expect(c.state.paperSave, SubmitStatus.success);
    final body = server.lastRequest('POST', '/papers').data as Map<String, dynamic>;
    expect(body['title'], "Ohm's law quiz");
    expect(body['targetMarks'], 3);
    expect((body['sections'] as List).single['name'], 'Section A');
    await c.close();
  });
}
