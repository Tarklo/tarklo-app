import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/classes/state/classes_logic.dart';

AssignmentSummary _a(int id, AssignmentStatus status, {DateTime? due, int students = 10, int handedIn = 0, DateTime? created}) =>
    AssignmentSummary(id: id, classId: 1, title: 'A$id', status: status, dueAt: due, studentCount: students, handedIn: handedIn, createdAt: created ?? DateTime(2026, 11, 1));

const _u = UserRef(id: 'u1', name: 'Kabir Mehta', initials: 'KM');

void main() {
  group('classesLocation', () {
    test('leaves out the default tab and keeps the assignment only on Assignments', () {
      expect(classesLocation(), '/classes');
      expect(classesLocation(classId: 4), '/classes?class=4');
      expect(classesLocation(classId: 4, tab: ClassTab.marks), '/classes?class=4&tab=marks');
      expect(classesLocation(classId: 4, tab: ClassTab.assignments, assignmentId: 9), '/classes?class=4&tab=assignments&assignment=9');
      expect(classesLocation(classId: 4, tab: ClassTab.students, assignmentId: 9), '/classes?class=4&tab=students');
    });

    test('tab wire values round-trip and fall back to stream', () {
      for (final t in ClassTab.values) {
        expect(ClassTab.fromWire(t.wire), t);
      }
      expect(ClassTab.fromWire('nope'), ClassTab.stream);
      expect(ClassTab.fromWire(null), ClassTab.stream);
    });
  });

  test('splitJoinCode splits six characters in two', () {
    expect(splitJoinCode('K4X92Q'), 'K4X 92Q');
    expect(splitJoinCode('ABC'), 'ABC');
  });

  test('typeMixLabel names each type in order', () {
    expect(typeMixLabel(const TypeMix(mcq: 4, nat: 3, subjective: 1)), '4 MCQ, 3 numerical, 1 written');
    expect(typeMixLabel(const TypeMix(msq: 2)), '2 MSQ');
    expect(typeMixLabel(const TypeMix()), 'No questions');
  });

  test('groupAssignments orders groups and items', () {
    final groups = groupAssignments([
      _a(1, AssignmentStatus.done, due: DateTime(2026, 11, 10)),
      _a(2, AssignmentStatus.comingUp, due: DateTime(2026, 12, 3)),
      _a(3, AssignmentStatus.toMark, due: DateTime(2026, 11, 20)),
      _a(4, AssignmentStatus.comingUp, due: DateTime(2026, 11, 28)),
      _a(5, AssignmentStatus.done, due: DateTime(2026, 11, 18)),
      _a(6, AssignmentStatus.draft),
      _a(7, AssignmentStatus.toMark, due: DateTime(2026, 11, 15)),
    ]);
    expect(groups.map((g) => g.$1), [AssignmentGroup.toMark, AssignmentGroup.comingUp, AssignmentGroup.done, AssignmentGroup.drafts]);
    expect(groups[0].$2.map((a) => a.id), [7, 3]);
    expect(groups[1].$2.map((a) => a.id), [4, 2]);
    expect(groups[2].$2.map((a) => a.id), [5, 1]);
    expect(groupAssignments([_a(1, AssignmentStatus.done)]).map((g) => g.$1), [AssignmentGroup.done]);
  });

  test('dueInLabel counts whole days', () {
    final now = DateTime(2026, 11, 26, 20);
    expect(dueInLabel(DateTime(2026, 11, 26, 23), now: now), 'Due today');
    expect(dueInLabel(DateTime(2026, 11, 27, 9), now: now), 'Due tomorrow');
    expect(dueInLabel(DateTime(2026, 11, 30, 9), now: now), 'Due in 4 days');
    expect(dueInLabel(null, now: now), 'No due date');
  });

  test('sortPosts puts pinned first, then newest', () {
    Post p(int id, DateTime at, {bool pinned = false}) => Post(id: id, classId: 1, author: _u, pinned: pinned, createdAt: at, updatedAt: at);
    final sorted = sortPosts([p(1, DateTime(2026, 11, 1)), p(2, DateTime(2026, 11, 3)), p(3, DateTime(2026, 10, 1), pinned: true), p(4, DateTime(2026, 11, 2))]);
    expect(sorted.map((x) => x.id), [3, 2, 4, 1]);
  });

  test('nudgeTarget picks the soonest coming-up work with students still to hand in', () {
    final t = nudgeTarget([
      _a(1, AssignmentStatus.comingUp, due: DateTime(2026, 12, 1), handedIn: 2),
      _a(2, AssignmentStatus.comingUp, due: DateTime(2026, 11, 28), handedIn: 10),
      _a(3, AssignmentStatus.comingUp, due: DateTime(2026, 11, 29), handedIn: 4),
      _a(4, AssignmentStatus.toMark, due: DateTime(2026, 11, 20), handedIn: 1),
    ]);
    expect(t?.id, 3);
    expect(nudgeTarget([_a(1, AssignmentStatus.comingUp, due: DateTime(2026, 12, 1), handedIn: 10)]), isNull);
  });

  test('scoreFromCriteria gives equal weight per point in half marks', () {
    expect(scoreFromCriteria(met: 2, total: 3, points: 3), 2);
    expect(scoreFromCriteria(met: 1, total: 3, points: 4), 1.5);
    expect(scoreFromCriteria(met: 3, total: 3, points: 5), 5);
    expect(scoreFromCriteria(met: 0, total: 0, points: 5), 0);
  });

  test('releasableCount counts fully marked, unreleased hand-ins', () {
    AssignmentStudent s(SubmissionStatus st, {double? score, int toMark = 0, bool released = false}) =>
        AssignmentStudent(student: _u, status: st, score: score, toMark: toMark, released: released);
    final d = AssignmentDetail(
      id: 1,
      classId: 1,
      title: 'x',
      createdAt: DateTime(2026),
      students: [
        s(SubmissionStatus.handedIn, score: 8),
        s(SubmissionStatus.late, score: 6),
        s(SubmissionStatus.handedIn, score: 7, released: true),
        s(SubmissionStatus.handedIn, toMark: 1),
        s(SubmissionStatus.missing),
      ],
    );
    expect(releasableCount(d), 2);
  });

  test('filterStudents and highlightParts match case-insensitively', () {
    final students = [
      ClassStudent(
        student: const UserRef(id: 'a', name: 'Ananya Iyer', initials: 'AI'),
        rollNo: '01',
        joinedAt: DateTime(2026),
      ),
      ClassStudent(
        student: const UserRef(id: 'b', name: 'Kabir Mehta', initials: 'KM'),
        rollNo: '02',
        email: 'kabir@school.in',
        joinedAt: DateTime(2026),
      ),
    ];
    expect(filterStudents(students, 'IYER').map((s) => s.student.id), ['a']);
    expect(filterStudents(students, '02').map((s) => s.student.id), ['b']);
    expect(filterStudents(students, '  ').length, 2);
    expect(highlightParts('Ananya Iyer', 'an'), [('An', true), ('an', true), ('ya Iyer', false)]);
    expect(highlightParts('Kabir', ''), [('Kabir', false)]);
  });

  group('marks grid', () {
    final grid = MarksGrid(
      assignments: [
        AssignmentRef(id: 1, title: 'Quiz, part 1', points: 10, dueAt: DateTime(2026, 11, 10)),
        const AssignmentRef(id: 2, title: 'Worksheet', points: 4),
      ],
      rows: const [
        MarksRow(
          student: UserRef(id: 'a', name: 'Ananya Iyer', initials: 'AI'),
          rollNo: '01',
          average: 80,
          cells: [
            MarksCell(assignmentId: 1, score: 8, percent: 80, status: SubmissionStatus.handedIn),
            MarksCell(assignmentId: 2, status: SubmissionStatus.handedIn),
          ],
        ),
        MarksRow(
          student: UserRef(id: 'b', name: 'Kabir "KB" Mehta', initials: 'KM'),
          rollNo: '02',
          average: 50,
          cells: [
            MarksCell(assignmentId: 1, score: 5, status: SubmissionStatus.late),
            MarksCell(assignmentId: 2, status: SubmissionStatus.missing),
          ],
        ),
      ],
      classAverage: 65,
    );

    test('cell kinds and percents', () {
      expect(cellKind(grid.rows[0].cells[0]), MarksCellKind.score);
      expect(cellKind(grid.rows[0].cells[1]), MarksCellKind.toMark);
      expect(cellKind(grid.rows[1].cells[1]), MarksCellKind.missing);
      expect(cellKind(const MarksCell(assignmentId: 1)), MarksCellKind.notIn);
      expect(cellPercent(grid.rows[1].cells[0], 10), 50);
    });

    test('column averages skip unmarked cells', () {
      expect(columnAverage(grid, 0, percent: true), 65);
      expect(columnAverage(grid, 0, percent: false), 6.5);
      expect(columnAverage(grid, 1, percent: true), isNull);
      expect(columnAverage(grid, 5, percent: true), isNull);
    });

    test('CSV quotes fields and writes words for unmarked cells', () {
      final csv = marksCsv(grid, percent: false).split('\r\n');
      expect(csv[0], 'Roll no,Student,"Quiz, part 1 (10 marks)",Worksheet (4 marks),Average (%)');
      expect(csv[1], '01,Ananya Iyer,8,To mark,80');
      expect(csv[2], '02,"Kabir ""KB"" Mehta",5,Missing,50');
      expect(csv[3], ',Class average (marks),6.5,,65');
      expect(marksCsv(grid, percent: true).split('\r\n')[2], '02,"Kabir ""KB"" Mehta",50,Missing,50');
    });

    test('file name is a slug', () {
      expect(marksFileName('10 B'), '10-b-marks.csv');
      expect(marksFileName('  '), 'class-marks.csv');
    });
  });

  test('duePresets are at 17:00 on later days', () {
    final p = duePresets(now: DateTime(2026, 11, 26, 9));
    expect(p.map((x) => x.$1), ['Tomorrow', 'In 3 days', 'In a week']);
    expect(p.first.$2, DateTime(2026, 11, 27, 17));
    expect(p.last.$2, DateTime(2026, 12, 3, 17));
  });
}
