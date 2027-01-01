import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/progress/progress_logic.dart';
import 'package:tarklo/features/student/progress/state/progress_cubit.dart';
import 'package:tarklo/features/student/progress/student_progress_page.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../doodle_home/language_check.dart';
import 'progress_fakes.dart';

Future<void> _pump(WidgetTester tester, Size size, {Map<String, Handler>? routes}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final api = apiFor(FakeServer(routes ?? progressRoutes()));
  final router = GoRouter(
    initialLocation: '/student/progress',
    routes: [
      GoRoute(
        path: '/student/progress',
        builder: (context, state) => Scaffold(
          body: StudentProgressView(api: api, today: today),
        ),
      ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      theme: TarkloTheme.day,
      routerConfig: router,
      builder: (context, child) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
    ),
  );
  await tester.pumpAndSettle();
}

/// My progress in Hindi, Marathi and Tamil: the lines built in code, and the whole page on a
/// desktop and a phone.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final lang in AppLocale.values) {
    test('the lines built in code read whole in ${lang.name}', () {
      inLanguage(lang);
      final lines = <String>[
        averageChangeLabel(6)!,
        averageChangeLabel(1)!,
        averageChangeLabel(-1)!,
        averageChangeLabel(-4)!,
        averageChangeLabel(0)!,
        onTimeNote(const OnTimeStats()),
        onTimeNote(const OnTimeStats(onTime: 9, total: 10, missed: 1)),
        onTimeNote(const OnTimeStats(onTime: 3, total: 3)),
        onTimeNote(const OnTimeStats(onTime: 2, total: 3)),
        daysLabel(1),
        daysLabel(4),
        streakNote(const Streak()),
        streakNote(const Streak(current: 0, best: 3)),
        streakNote(const Streak(current: 3, best: 3)),
        streakNote(const Streak(current: 2, best: 5)),
        activityTip(ActivityCell(date: DateTime(2026, 12, 1), count: 0, level: 0)),
        activityTip(ActivityCell(date: DateTime(2026, 12, 1), count: 1, level: 1)),
        activityTip(ActivityCell(date: DateTime(2026, 12, 1), count: 5, level: 3)),
        timesLabel(1),
        timesLabel(3),
        for (final type in QuestionType.values) lostTypeLabel(type),
        goalNote(null, 80),
        goalNote(82, 80),
        goalNote(82, 80, subject: 'Physics'),
        goalNote(79, 80),
        goalNote(70, 80, subject: 'Physics'),
        ProgressCubit.loadErrorText,
        ProgressCubit.goalErrorText,
        ProgressCubit.familyErrorText,
        t.student.progress.save.failed,
      ];
      lines.forEach(expectWhole);
      expect(goalNote(70, 80, subject: 'Physics'), contains('Physics'));
      expect(goalNote(70, 80), contains('10'));
      if (lang != AppLocale.en) {
        expect(goalNote(79, 80), isNot(contains('to go')));
        expect(averageChangeLabel(6), isNot(contains('Up')));
      }
    });
  }

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final (name, size) in languageSizes) {
      testWidgets('shows the whole page in ${lang.name} on $name', (tester) async {
        inLanguage(lang);
        final l = lang.strings.student.progress;
        final problems = await problemsIn(() async {
          await _pump(tester, Size(size.width, 4200));
          expect(find.text(l.page.title), findsOneWidget);
          expect(find.text(l.numbers.average), findsOneWidget);
          expect(find.text(l.numbers.notTracked), findsOneWidget);
          expect(find.text(l.numbers.changeUp(n: 6)), findsOneWidget);
          expect(find.text(l.marks.title), findsOneWidget);
          expect(find.text(l.chapters.title), findsOneWidget);
          expect(find.text(l.chapters.practise), findsNWidgets(2));
          expect(find.text(l.lost.title), findsOneWidget);
          expect(find.text(l.activity.title), findsOneWidget);
          expect(find.text(l.goal.title), findsOneWidget);
          expect(find.text(l.family.title), findsOneWidget);
          expect(find.text(l.family.weekly), findsOneWidget);
          expect(find.text('My progress'), findsNothing);
          expect(find.text('Practise with Doodle'), findsNothing);
        });
        expect(problems, isEmpty);
      });
    }

    testWidgets('the empty and failed states read in ${lang.name}', (tester) async {
      inLanguage(lang);
      final l = lang.strings.student.progress;
      final problems = await problemsIn(() async {
        await _pump(tester, const Size(1280, 1000), routes: {'GET /me/progress': (_) => throw StateError('no'), 'GET /me/settings': (_) => settingsJson()});
        expect(find.text(l.errors.load), findsWidgets);
      });
      expect(problems, isEmpty);
    });
  }
}
