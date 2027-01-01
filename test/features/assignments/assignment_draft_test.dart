import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/assignments/state/assignment_draft.dart';

PickedQuestion q(int id, QuestionType type, {int points = 1}) => PickedQuestion(
  ref: QuestionRef(type: type, questionId: id),
  text: 'Q$id',
  type: type,
  points: points,
);

/// A picked group with [parts] one-mark parts.
PickedQuestion groupOf(int id, int parts) {
  final summary = QuestionSummary.fromJson({
    'type': 'group',
    'id': id,
    'title': 'Group $id',
    'points': parts,
    'children': [
      for (var i = 0; i < parts; i++) {'type': 'mcq', 'id': id * 10 + i, 'text': 'Part $i', 'points': 1, 'groupId': id, 'position': i + 1},
    ],
  });
  return PickedQuestion.fromSummary(summary);
}

void main() {
  // Thursday, 26 Nov 2026, 3 pm.
  final now = DateTime(2026, 11, 26, 15);

  group('due presets', () {
    test('tomorrow, next Monday and a week out', () {
      expect(presetDay(DuePreset.tomorrow, now), DateTime(2026, 11, 27));
      expect(presetDay(DuePreset.monday, now), DateTime(2026, 11, 30));
      expect(presetDay(DuePreset.week, now), DateTime(2026, 12, 3));
    });

    test('on a Monday, "Monday" means next week', () {
      expect(presetDay(DuePreset.monday, DateTime(2026, 11, 30, 9)), DateTime(2026, 12, 7));
    });

    test('a picked date maps back to its chip', () {
      expect(presetFor(DateTime(2026, 11, 30), now), DuePreset.monday);
      expect(presetFor(DateTime(2026, 12, 9), now), DuePreset.custom);
    });
  });

  group('first incomplete step', () {
    final full = AssignmentDraft.fresh(now, classIds: [3]).copyWith(questions: [q(1, QuestionType.mcq)], title: 'Lens practice');

    test('walks the steps in order', () {
      expect(firstIncompleteStep(AssignmentDraft.fresh(now), now), AssignStep.classes);
      expect(firstIncompleteStep(full.copyWith(questions: []), now), AssignStep.questions);
      expect(firstIncompleteStep(full.copyWith(title: '  '), now), AssignStep.settings);
      expect(firstIncompleteStep(full, now), AssignStep.review);
    });

    test('a due time that has passed sends you back to settings', () {
      final today9 = full.copyWith(dueDay: DateTime(2026, 11, 26), dueTime: DueTime.morning);
      expect(dueError(today9, now), duePassed);
      expect(firstIncompleteStep(today9, now), AssignStep.settings);
      expect(dueError(full.copyWith(dueDay: null), now), dueMissing);
    });
  });

  group('lines', () {
    test('assign button and names', () {
      expect(assignLabel(['10 B']), 'Assign to 10 B');
      expect(assignLabel(['10 B', '10 A', '9 C']), 'Assign to 3 classes');
      expect(joinNames(['10 B']), '10 B');
      expect(joinNames(['10 B', '10 A']), '10 B and 10 A');
      expect(joinNames(['10 B', '10 A', '9 C']), '10 B, 10 A and 9 C');
    });

    test('type mix and options', () {
      final qs = [q(1, QuestionType.mcq), q(2, QuestionType.mcq), q(3, QuestionType.nat), q(4, QuestionType.subjective)];
      expect(typeMixLine(qs), '2 MCQ, 1 numerical, 1 written');
      expect(
        typeMixLine([q(1, QuestionType.fillBlank), q(2, QuestionType.match), q(3, QuestionType.ordering), groupOf(9, 3)]),
        '1 fill in the blanks, 1 match the following, 1 put in order, 1 group of 3 parts',
      );
      const d = AssignmentDraft();
      expect(optionsLine(d), 'Late work accepted · shuffled for each student · answers shown after it closes');
      expect(optionsLine(d.copyWith(allowLate: false, shuffle: false, showAnswers: false)), 'None');
      expect(optionsLine(d.copyWith(allowLate: false, shuffle: false, doodleHints: true, showAnswers: false)), 'Doodle hints on');
    });

    test('dates in teacher and student voice', () {
      final due = DateTime(2026, 11, 27, 23, 59);
      expect(timeLabel(due), '11:59 pm');
      expect(dueLine(due), 'Fri, 27 Nov, 11:59 pm');
      expect(studentDue(due, now), 'Due tomorrow');
      expect(studentDue(DateTime(2026, 12, 1, 9), now), 'Due Tuesday');
      expect(studentDue(DateTime(2026, 12, 9, 9), now), 'Due Wed, 9 Dec');
    });
  });

  test('the request body sends every question with its points', () {
    final d = AssignmentDraft.fresh(now, classIds: [3, 4]).copyWith(
      questions: [q(11, QuestionType.mcq), q(12, QuestionType.nat, points: 2).withPoints(3)],
      title: ' Lens practice ',
      instructions: '  ',
      sourcePaperId: 5,
      doodleHints: true,
    );
    final json = d.toInput(assign: true).toJson();
    expect(json['classIds'], [3, 4]);
    expect(json['title'], 'Lens practice');
    expect(json.containsKey('instructions'), isFalse);
    expect(json['status'], 'assigned');
    expect(json['doodleHints'], isTrue);
    expect(json['sourcePaperId'], 5);
    expect(json['dueAt'], DateTime(2026, 11, 27, 23, 59).toUtc().toIso8601String());
    expect(json['questions'], [
      {'type': 'mcq', 'questionId': 11, 'points': 1},
      {'type': 'nat', 'questionId': 12, 'points': 3},
    ]);
    expect(d.totalMarks, 4);
    expect(d.toInput(assign: false).toJson()['status'], 'draft');
  });

  test('picking: a group replaces its parts, and its parts are held by it', () {
    final g = groupOf(9, 2);
    final part = q(90, QuestionType.mcq);
    final list = withPicked([part, q(5, QuestionType.nat)], g)!;
    expect(list.map((x) => x.ref.questionId), [5, 9]);
    expect(withPicked(list, part), isNull);
    expect(withPicked(list, g), isNull);
    final d = const AssignmentDraft().copyWith(questions: list);
    expect(d.groupHolding(part.ref)?.ref, g.ref);
    expect(d.questionCount, 3);
    expect(g.toInput().toJson(), {'type': 'group', 'questionId': 9});
  });

  test('fill-in-the-blanks text reads with gaps in lists', () {
    expect(plainText('The SI unit of current is the {{1}}, and of resistance the {{2}}.'), 'The SI unit of current is the ____, and of resistance the ____.');
  });

  test('saving as a paper sorts items into Objective, Short answers and Long answers', () {
    final sections = paperSections([q(1, QuestionType.subjective), q(2, QuestionType.fillBlank), groupOf(9, 2), q(3, QuestionType.mcq)]);
    expect([for (final s in sections) (s.name, s.note)], [('Section A', 'Objective'), ('Section B', 'Long answers')]);
    expect(sections[0].items.map((r) => r.questionId), [2, 3]);
    expect(sections[1].items.map((r) => r.toString()), ['subjective:1', 'group:9']);
  });

  test('the late-work line and its check against the due date', () {
    final d = AssignmentDraft.fresh(now).copyWith(lateUntilDay: DateTime(2026, 11, 26));
    expect(lateError(d), lateBeforeDue);
    final ok = d.copyWith(lateUntilDay: DateTime(2026, 11, 28));
    expect(lateError(ok), isNull);
    expect(ok.lateUntil, DateTime(2026, 11, 28, 23, 59));
    expect(ok.copyWith(allowLate: false).lateUntil, isNull);
    expect(kindHelp(AssignmentKind.test), "Doodle's hints start off for a test.");
  });
}
