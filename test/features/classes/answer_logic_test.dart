import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/classes/state/answer_logic.dart';
import 'package:tarklo/features/classes/state/classes_logic.dart';

const _s = UserRef(id: 's1', name: 'Aarav Shah', initials: 'AS');

MarkingQuestion _q(int id, int position, {QuestionType type = QuestionType.mcq, int? group, String part = '', int points = 2, WorkingPolicy working = WorkingPolicy.none}) =>
    MarkingQuestion(questionId: id, position: position, type: type, text: '', groupId: group, part: part, points: points, working: working);

void main() {
  test('labels give a group\'s parts one number', () {
    final labels = questionLabels([_q(1, 1), _q(2, 2, group: 7, part: 'a'), _q(3, 3, group: 7, part: 'b'), _q(4, 4)]);
    expect(labels, {1: 'Q1', 2: 'Q2a', 3: 'Q2b', 4: 'Q3'});
  });

  test('teacher marks written answers and answers keeping method marks', () {
    expect(teacherMarks(_q(1, 1, type: QuestionType.subjective)), isTrue);
    expect(teacherMarks(_q(1, 1, type: QuestionType.nat)), isFalse);
    expect(
      teacherMarks(
        _q(
          1,
          1,
          type: QuestionType.nat,
          working: const WorkingPolicy(policy: WorkingMode.required, methodMarks: 1),
        ),
      ),
      isTrue,
    );
  });

  test('auto score line and starting score', () {
    final q = _q(
      1,
      1,
      type: QuestionType.nat,
      points: 3,
      working: const WorkingPolicy(policy: WorkingMode.required, methodMarks: 1),
    );
    const a = MarkingAnswer(answerId: 1, questionId: 1, student: _s, autoScore: 2);
    expect(autoScoreLine(q, a), 'Auto-marked 2 of 2 — the method mark is yours');
    final q2 = _q(
      1,
      1,
      type: QuestionType.fillBlank,
      points: 4,
      working: const WorkingPolicy(policy: WorkingMode.optional, methodMarks: 2),
    );
    expect(autoScoreLine(q2, const MarkingAnswer(answerId: 1, questionId: 1, student: _s, autoScore: 1.33)), 'Auto-marked 1.3 of 2 — the 2 method marks are yours');
    expect(autoScoreLine(_q(1, 1), a), isNull);
    expect(startingScore(const MarkingAnswer(answerId: 1, questionId: 1, student: _s, autoScore: 1.33)), 1);
    expect(startingScore(const MarkingAnswer(answerId: 1, questionId: 1, student: _s, autoScore: 1.33, score: 2.5)), 2.5);
    expect(startingScore(const MarkingAnswer(answerId: 1, questionId: 1, student: _s)), isNull);
  });

  group('fill in the blanks', () {
    test('runs and responses', () {
      final runs = blankRuns('Current is in {{1}} and resistance in {{ 2 }}.');
      expect(runs.map((r) => r.isBlank ? '#${r.blankId}' : r.text), ['Current is in ', '#1', ' and resistance in ', '#2', '.']);
      expect(parseBlankResponse('(1) ampere, (2) ohm'), {1: 'ampere', 2: 'ohm'});
      expect(parseBlankResponse('(1) 3, 4, (2) volt'), {1: '3, 4', 2: 'volt'});
      expect(parseBlankResponse(''), isEmpty);
    });

    test('marks like the server', () {
      const text = Blank(id: 1, accepted: ['Ampere', 'amp']);
      expect(blankCorrect(text, ' ampere '), isTrue);
      expect(blankCorrect(const Blank(id: 1, accepted: ['Ampere'], caseSensitive: true), 'ampere'), isFalse);
      const number = Blank(id: 2, kind: BlankKind.number, accepted: ['2.5'], tolerance: 0.1);
      expect(blankCorrect(number, '2.58 A'), isTrue);
      expect(blankCorrect(number, '2.7'), isFalse);
      expect(blankCorrect(text, ''), isFalse);
    });
  });

  test('match responses back to pairs and rows', () {
    const left = ['Ammeter', 'Voltmeter; digital'], right = ['current', 'potential difference', 'charge'];
    final pairs = parseMatchResponse('Ammeter → current; Voltmeter; digital → charge', left, right);
    expect(pairs, const [MatchPair(0, 0), MatchPair(1, 2)]);
    final rows = matchRows(2, pairs, const [MatchPair(0, 0), MatchPair(1, 1)]);
    expect(rows.map((r) => r.correct), [true, false]);
    expect(rows[1].key, [1]);
    expect(parseMatchResponse('', left, right), isEmpty);
  });

  test('ordering responses back to indices', () {
    const items = ['Switch on', 'Read the ammeter', 'Read'];
    expect(parseOrderResponse('Read the ammeter → Switch on → Read', items), [1, 0, 2]);
    expect(parseOrderResponse('Mystery → Read', items), [-1, 2]);
    expect(parseOrderResponse('', items), isEmpty);
  });

  group('attendance', () {
    final now = DateTime(2026, 11, 26, 12);
    test('day labels', () {
      final session = Session(id: 1, classId: 1, startsAt: DateTime(2026, 11, 26, 10), title: 'Lenses');
      expect(
        attendanceDayLabel(
          AttendanceDay(date: DateTime(2026, 11, 26), session: session),
          now: now,
        ),
        'Today · 10:00',
      );
      expect(attendanceDayLabel(AttendanceDay(date: DateTime(2026, 11, 26)), now: now), 'Today');
      expect(attendanceDayLabel(AttendanceDay(date: DateTime(2026, 11, 24)), now: now), 'Tue');
      expect(attendanceDayLabel(AttendanceDay(date: DateTime(2026, 11, 10)), now: now), 'Tue, 10 Nov');
    });

    test('overlay recounts', () {
      final sheet = AttendanceSheet(
        date: DateTime(2026, 11, 26),
        rows: const [
          AttendanceRow(student: _s, status: AttendanceStatus.present),
          AttendanceRow(
            student: UserRef(id: 's2', name: 'Diya', initials: 'D'),
          ),
        ],
      );
      final shown = overlayAttendance(sheet, {'s2': AttendanceStatus.late});
      expect(shown.rows[1].status, AttendanceStatus.late);
      expect([shown.counts.present, shown.counts.late, shown.counts.absent, shown.counts.unmarked], [1, 1, 0, 0]);
    });
  });
}
