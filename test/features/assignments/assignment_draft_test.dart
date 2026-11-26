import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/assignments/state/assignment_draft.dart';

PickedQuestion q(int id, QuestionType type, {int points = 1}) => PickedQuestion(
  ref: QuestionRef(type: type, questionId: id),
  text: 'Q$id',
  type: type,
  points: points,
);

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
      const d = AssignmentDraft();
      expect(optionsLine(d), 'Late work accepted · shuffled for each student · answers shown after it closes');
      expect(optionsLine(d.copyWith(allowLate: false, shuffle: false, showAnswers: false)), 'None');
      expect(optionsLine(d.copyWith(allowLate: false, shuffle: false, piloHints: true, showAnswers: false)), 'Pilo hints on');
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
      piloHints: true,
    );
    final json = d.toInput(assign: true).toJson();
    expect(json['classIds'], [3, 4]);
    expect(json['title'], 'Lens practice');
    expect(json.containsKey('instructions'), isFalse);
    expect(json['status'], 'assigned');
    expect(json['piloHints'], isTrue);
    expect(json['sourcePaperId'], 5);
    expect(json['dueAt'], DateTime(2026, 11, 27, 23, 59).toUtc().toIso8601String());
    expect(json['questions'], [
      {'type': 'mcq', 'questionId': 11, 'points': 1},
      {'type': 'nat', 'questionId': 12, 'points': 3},
    ]);
    expect(d.totalMarks, 4);
    expect(d.toInput(assign: false).toJson()['status'], 'draft');
  });
}
