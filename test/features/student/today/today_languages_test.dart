import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/today/state/today_copy.dart';
import 'package:tarklo/features/student/today/state/today_text.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../work/language_support.dart';
import 'today_fixtures.dart';
import 'today_test.dart' show pumpToday, server;

/// The student's Today in Hindi, Marathi and Tamil: the page and every section in each language,
/// and the lines the code builds.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final lang in indicLanguages) {
    test('the lines built in code read whole in ${lang.name}', () {
      useLanguage(lang);
      final now = DateTime(2026, 12, 2, 10);
      final today = DateTime(2026, 12, 2);
      expectWhole([
        todayLine(TodayStudent(date: today, streak: 4, week: const TodayWeek(handedIn: 0, due: 2))),
        todayLine(TodayStudent(date: today, streak: 1, week: const TodayWeek(handedIn: 2, due: 2))),
        weekLoadLine(const TodayWeek()),
        weekLoadLine(const TodayWeek(handedIn: 1, due: 2)),
        weekLoadLine(const TodayWeek(handedIn: 0, due: 3)),
        streakLine(1)!,
        streakLine(5)!,
        for (final offset in [-2, -1, 0, 1, 2, 12]) todayDue(today.add(Duration(days: offset, hours: 17)), now: now),
        todayDue(null),
        for (final minutes in [0, 12, 130, 3000]) todayAgo(now.subtract(Duration(minutes: minutes)), now: now),
        questionsText(1),
        questionsText(8),
        for (final s in DoubtStatus.values) doubtStatus(s).label,
        primaryActionFor(
          StudentAssignment.fromJson(homeworkJson(id: 11, title: 'Ohm', status: 'in_progress', answered: 2)),
          const ResumePoint(assignmentId: 11, doodleHints: true, questionId: 103, position: 3),
        ).label,
        homeworkMeta(
          StudentAssignment.fromJson(homeworkJson(id: 11, title: 'Ohm', status: 'in_progress', answered: 2)),
          now: now,
        ),
        homeworkMeta(StudentAssignment.fromJson(homeworkJson(id: 12, title: 'Quad', questions: 10)), now: now),
      ]);
    });

    for (final (name, size) in screenSizes) {
      testWidgets('shows Today in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final l = lang.strings.student.today;
        final problems = await problemsIn(() async {
          await pumpToday(tester, server(), size: Size(size.width, 2600));
          expect(find.text(l.page.namasteName(name: 'Aarav')), findsOneWidget);
          expect(find.text(l.homework.title), findsOneWidget);
          expect(find.text(l.homework.continueQ(n: 3)), findsOneWidget);
          expect(find.text(l.marked.seeFeedback), findsOneWidget);
          expect(find.text(l.posts.title), findsOneWidget);
          expect(find.text(l.doodle.title), findsOneWidget);
          expect(find.text(l.timetable.title), findsOneWidget);
          expect(find.text(l.doubts.title), findsOneWidget);
          expect(find.text(l.week.title), findsOneWidget);
          expect(find.text('Namaste, Aarav'), findsNothing);
        });
        expect(problems, isEmpty);
      });

      testWidgets('shows a quiet Today in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final l = lang.strings.student.today;
        final problems = await problemsIn(() async {
          await pumpToday(
            tester,
            server(today: todayJson(homework: const [], justMarked: null, streak: 0)),
            size: Size(size.width, 2600),
          );
          expect(find.text(l.homework.empty), findsOneWidget);
        });
        expect(problems, isEmpty);
      });
    }
  }
}
