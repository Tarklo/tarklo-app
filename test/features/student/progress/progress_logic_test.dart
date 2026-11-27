import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/progress/progress_logic.dart';

void main() {
  test('lost marks become shares of what was lost that add up to 100, biggest first', () {
    final shares = lostShares(const [
      LostMarks(type: QuestionType.mcq, lost: 1, possible: 10),
      LostMarks(type: QuestionType.subjective, lost: 1, possible: 10),
      LostMarks(type: QuestionType.nat, lost: 1, possible: 10),
      LostMarks(type: QuestionType.match, lost: 0, possible: 4),
    ]);
    expect(shares.length, 3);
    expect(shares.fold<int>(0, (a, s) => a + s.share), 100);
    expect(shares.first.share, 34);
    expect(lostShares(const [LostMarks(type: QuestionType.mcq, possible: 5)]), isEmpty);
  });

  test('activity fills 8 Monday-first weeks ending this week, with levels against the busiest day', () {
    final today = DateTime(2026, 12, 2); // a Wednesday
    final weeks = activityWeeks([
      ActivityDay(date: today, count: 9),
      ActivityDay(date: today.subtract(const Duration(days: 1)), count: 1),
      ActivityDay(date: today.subtract(const Duration(days: 2)), count: 5),
    ], today);
    expect(weeks.length, 8);
    expect(weeks.every((w) => w.length == 7), isTrue);
    final last = weeks.last;
    expect(last[0]!.date, DateTime(2026, 11, 30));
    expect(last[0]!.level, 2);
    expect(last[1]!.level, 1);
    expect(last[2]!.level, 3);
    expect(last[3], isNull, reason: 'days after today are left out');
    expect(weeks.first.first!.date, DateTime(2026, 10, 12));
    expect(weeks.expand((w) => w).whereType<ActivityCell>().every((c) => c.inRange), isTrue);
    expect(activityLevel(0, 10), 0);
    expect(activityLevel(10, 10), 3);
  });

  test('labels speak to the student about their own past', () {
    expect(averageChangeLabel(6.2), 'Up 6 points on the 3 months before');
    expect(averageChangeLabel(-1), 'Down 1 point on the 3 months before');
    expect(averageChangeLabel(.2), 'Same as the 3 months before');
    expect(averageChangeLabel(null), isNull);
    expect(onTimeNote(const OnTimeStats(onTime: 9, total: 10, missed: 1)), 'Missed 1');
    expect(onTimeNote(const OnTimeStats()), 'Nothing due yet');
    expect(onTimeValue(const OnTimeStats(onTime: 3, total: 3)), '3 / 3');
    expect(streakNote(const Streak(current: 4, best: 11)), 'Best: 11 days');
    expect(streakNote(const Streak(current: 5, best: 5)), 'Your best yet');
    for (final s in [averageChangeLabel(-9)!, onTimeNote(const OnTimeStats(onTime: 1, total: 4, missed: 3))]) {
      expect(s.toLowerCase(), isNot(contains('overdue')));
    }
  });

  test('goals start a step above the average and say how far there is to go', () {
    expect(suggestedGoal(72), 75);
    expect(suggestedGoal(75), 80);
    expect(suggestedGoal(30), 60);
    expect(suggestedGoal(99), 100);
    expect(suggestedGoal(null), 75);
    expect(goalNote(72, 80, subject: 'Physics'), 'You’re at 72% in Physics. 8 points to go.');
    expect(goalNote(84, 80), 'You’re at 84%. That’s at or above your goal.');
  });

  test('subject labels use the subject, and the class name when two share one', () {
    const a = ClassRef(id: 1, name: '10 B', subject: 'Physics');
    const b = ClassRef(id: 2, name: '10 A', subject: 'Physics');
    const c = ClassRef(id: 3, name: 'Maths club');
    expect(subjectLabel(a, const [a, c]), 'Physics');
    expect(subjectLabel(a, const [a, b]), 'Physics · 10 B');
    expect(subjectLabel(c, const [a, c]), 'Maths club');
    expect(isWeakChapter(65), isTrue);
    expect(isWeakChapter(66), isFalse);
    expect(isWeakChapter(null), isFalse);
    expect(shortTitle('Lens formula practice'), 'Lens formul…');
  });
}
