import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/home/state/home_copy.dart';

import 'home_fixtures.dart';

void main() {
  group('greeting', () {
    test('day part by hour', () {
      expect(dayPartOf(4), DayPart.evening);
      expect(dayPartOf(5), DayPart.morning);
      expect(dayPartOf(11), DayPart.morning);
      expect(dayPartOf(12), DayPart.afternoon);
      expect(dayPartOf(16), DayPart.afternoon);
      expect(dayPartOf(17), DayPart.evening);
      expect(dayPartOf(23), DayPart.evening);
    });

    test('names the teacher, or greets without a name', () {
      expect(greetingLine(DayPart.evening, 'Meera'), 'Evening, Meera.');
      expect(greetingLine(DayPart.morning, '  '), 'Morning.');
    });

    test('first names from display names and email fallbacks', () {
      expect(firstNameOf('Aarav Kumar'), 'Aarav');
      expect(firstNameOf('  Diya  '), 'Diya');
      expect(firstNameOf('kabir@school.in'), 'kabir');
      expect(firstNameOf(''), '');
    });

    test('the desk line follows the day', () {
      expect(deskLine(homeFrom(busyDayJson())), ("Let's ", 'clear the desk.'));
      expect(deskLine(homeFrom(quietDayJson())), ('The desk ', 'is clear.'));
      expect(deskLine(homeFrom(newTeacherJson())), ("Let's ", 'get you set up.'));
    });
  });

  group('progress', () {
    test('progress that ends', () {
      expect(progressCopy(const HomeTasks(done: 2, total: 5, minutesLeft: 40)), ('2 of 5 done today', 'About 40 minutes left. Then the evening is yours.'));
      expect(progressCopy(const HomeTasks(done: 5, total: 5)), ('5 of 5 done today', 'Nothing else is waiting. The evening is yours.'));
      expect(progressCopy(const HomeTasks()), ('Nothing on today', 'No marking or classes waiting. The evening is yours.'));
    });

    test('minutes left in words', () {
      expect(minutesLeftLine(0), 'Only a few minutes left.');
      expect(minutesLeftLine(1), 'About 1 minute left.');
      expect(minutesLeftLine(59), 'About 59 minutes left.');
      expect(minutesLeftLine(60), 'About 1 hour left.');
      expect(minutesLeftLine(120), 'About 2 hours left.');
      expect(minutesLeftLine(80), 'About 1 h 20 min left.');
    });

    test('open tasks never go below zero', () {
      expect(openTasks(const HomeTasks(done: 2, total: 5)), 3);
      expect(openTasks(const HomeTasks(done: 9, total: 5)), 0);
    });
  });

  group('next up', () {
    final n = homeFrom(busyDayJson()).nextUp!;

    test('title, context, waiting line and estimate', () {
      expect(nextUpTitle(n), 'Mark 9 written answers');
      expect(nextUpContext(n), "Ohm's law practice set · 10 B");
      expect(nextUpWaiting(n), '9 hand-ins are waiting for you.');
      expect(nextUpOverline(n), 'Up next · about 15 min');
    });

    test('falls back to hand-ins when nothing written is waiting', () {
      const only = NextUp(assignmentId: 1, title: 'Quiz', classId: 2, toMark: 1);
      expect(nextUpTitle(only), 'Mark 1 hand-in');
      expect(nextUpWaiting(only), '1 hand-in is waiting for you.');
      expect(nextUpOverline(only), 'Up next');
      expect(nextUpWaiting(const NextUp(assignmentId: 1, title: 'Quiz', classId: 2)), '');
    });

    test('Start marking opens the batch in Classes', () {
      expect(markingRoute(n), '/classes?class=7&tab=assignments&assignment=41');
    });
  });

  group('Folio', () {
    test('question by time of day', () {
      expect(folioQuestion(DayPart.evening), 'What should we make tonight?');
      expect(folioQuestion(DayPart.morning), 'What should we make today?');
    });

    test('suggestions come from the day first', () {
      expect(folioSuggestions(homeFrom(busyDayJson())), [
        'A 10-minute recap on the lens formula for 9 A',
        "Feedback drafts for Ohm's law practice set",
        'A warm-up quiz for Refraction, part 2',
      ]);
    });

    test('a quiet day still offers three', () {
      expect(folioSuggestions(homeFrom(quietDayJson())), ['A 10-question practice set', 'A unit test from my banks', 'Report cards for a class']);
    });
  });

  group('tomorrow', () {
    Session s(String material) => Session(id: 1, classId: 1, className: '10 B', subject: 'Physics', startsAt: DateTime(2026, 11, 26, 9, 30), material: material);

    test('headline counts ready material', () {
      expect(tomorrowHeadline([]), 'No classes tomorrow');
      expect(tomorrowHeadline([s('Script')]), '1 class, ready');
      expect(tomorrowHeadline([s('Script'), s('Slides'), s('Script')]), '3 classes, all ready');
      expect(tomorrowHeadline([s('Script'), s(''), s('Slides')]), '3 classes, 2 ready');
      expect(tomorrowHeadline([s(''), s(' ')]), '2 classes to prepare');
    });

    test('session label', () {
      expect(sessionLabel(s('')), '10 B · Physics');
    });
  });

  group('doubts from Doodle', () {
    final d = homeFrom(busyDayJson()).doubts;

    test('headline, names and meter label from the top question', () {
      expect(doubtsHeadline(d), '6 students in 10 B asked about Q3');
      expect(doubtsNames(d), 'Aarav, Sana, Dev, Ishaan');
      expect(doubtsMeterLabel(d), "6 of 14 open doubts are on Ohm's law practice, Q3");
      expect(doubtsShare(d), closeTo(6 / 14, 1e-9));
    });

    test('one student by name, no group, none open', () {
      final one = HomeDoubts(
        open: 1,
        students: [d.students.first],
        topGroup: DoubtGroup(
          key: 'k',
          classInfo: const ClassRef(id: 4, name: '10 B'),
          where: d.topGroup!.where,
          count: 1,
          students: [d.students.first],
        ),
      );
      expect(doubtsHeadline(one), 'Aarav in 10 B asked about Q3');
      expect(doubtsMeterLabel(one), "1 open doubt, on Ohm's law practice");
      expect(doubtsHeadline(const HomeDoubts(open: 4)), '4 open doubts from your students');
      expect(doubtsShare(const HomeDoubts(open: 4)), 1);
      expect(doubtsHeadline(const HomeDoubts()), 'No open doubts');
      expect(doubtsHeadline(homeFrom(quietDayJson()).doubts), 'No open doubts');
    });
  });

  group('given back', () {
    test('line under the number', () {
      expect(givenBackLine(const HomeWeek()), startsWith('Objective answers are marked for you'));
      expect(givenBackLine(homeFrom(busyDayJson()).week), 'From 192 answers marked for you.');
      expect(
        givenBackLine(HomeWeek(days: [HomeDay(date: DateTime(2026, 11, 23), autoMarked: 400)], estimatedMinutesSaved: 200)),
        'One whole evening, from 400 answers marked for you.',
      );
    });

    test('seven columns, Monday first, today marked and later days empty', () {
      final bars = weekBars(homeFrom(busyDayJson()).week, DateTime(2026, 11, 25));
      expect(bars.map((b) => b.label), ['M', 'T', 'Today', 'T', 'F', 'S', 'S']);
      expect(bars.map((b) => b.value), [60, 88, 44, 0, 0, 0, 0]);
      expect(bars.where((b) => b.isFuture).length, 4);
      expect(bars[2].isToday, isTrue);
      expect(bars.first.date, DateTime(2026, 11, 23));
    });

    test('a Sunday closes the week', () {
      final bars = weekBars(const HomeWeek(), DateTime(2026, 11, 29));
      expect(bars.first.date, DateTime(2026, 11, 23));
      expect(bars.last.label, 'Today');
      expect(bars.any((b) => b.isFuture), isFalse);
    });
  });
}
