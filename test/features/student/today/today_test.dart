import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/today/state/today_copy.dart';
import 'package:tarklo/features/student/today/state/today_cubit.dart';
import 'package:tarklo/features/student/today/student_today_page.dart';
import 'package:tarklo/ui/ui.dart';

import 'today_fixtures.dart';

Future<ResponseBody> Function(RequestOptions) server({bool doodleHints = true, bool detailFails = false, Map<String, dynamic>? today}) => (o) async {
  if (o.path == '/me/today') return jsonBody(today ?? todayJson());
  if (o.path == '/me/assignments/11') return detailFails ? jsonBody({'error': 'gone'}, 404) : jsonBody(detailJson(doodleHints: doodleHints));
  return jsonBody({'error': 'not found'}, 404);
};

Future<void> pumpToday(WidgetTester tester, Future<ResponseBody> Function(RequestOptions) respond, {Size size = const Size(1280, 1600)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final (api, _) = fakeApi(respond);
  Widget landing(String name) => Scaffold(body: Builder(builder: (context) => Text('at ${GoRouterState.of(context).uri}')));
  final router = GoRouter(
    initialLocation: '/student',
    routes: [
      GoRoute(
        path: '/student',
        builder: (_, _) => Scaffold(
          body: BlocProvider(
            create: (_) => TodayCubit(api: api)..load(),
            child: const StudentTodayView(),
          ),
        ),
      ),
      for (final p in ['/student/homework', '/student/assignments/:id', '/student/doodle', '/student/doodle/question', '/student/classes', '/student/doubts'])
        GoRoute(path: p, builder: (_, _) => landing(p)),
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

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('copy', () {
    test('the week load counts what is still to hand in, never "overdue"', () {
      expect(weekLoadLine(const TodayWeek(handedIn: 1, due: 4)), '3 things due this week');
      expect(weekLoadLine(const TodayWeek(handedIn: 0, due: 1)), '1 thing due this week');
      expect(weekLoadLine(const TodayWeek(handedIn: 2, due: 2)), 'Everything due this week is handed in');
      expect(weekLoadLine(const TodayWeek()), 'Nothing due this week');
    });

    test('streak', () {
      expect(streakLine(0), isNull);
      expect(streakLine(1), 'Day 1 of a new streak');
      expect(streakLine(4), '4 days in a row');
      final line = todayLine(TodayStudent(date: DateTime(2026, 12, 2), streak: 4, week: const TodayWeek(handedIn: 0, due: 2)));
      expect(line, 'Wednesday, 2 December. 2 things due this week. 4 days in a row.');
    });

    test('resume point is the first question without a saved answer', () {
      final detail = StudentAssignmentDetail.fromJson(detailJson());
      expect(resumePointOf(detail), const ResumePoint(assignmentId: 11, doodleHints: true, questionId: 103, position: 3));
      final all = StudentAssignmentDetail.fromJson(detailJson(answered: 5));
      expect(resumePointOf(all).questionId, isNull);
    });

    test('the first homework goes to Doodle only when in progress with hints on', () {
      final doing = StudentAssignment.fromJson(homeworkJson(id: 11, title: 'Ohm', status: 'in_progress', answered: 2));
      final todo = StudentAssignment.fromJson(homeworkJson(id: 12, title: 'Quad'));
      const withDoodle = ResumePoint(assignmentId: 11, doodleHints: true, questionId: 103, position: 3);
      expect(primaryActionFor(doing, withDoodle), (label: 'Continue with Q3', location: '/student/doodle/question?assignment=11&question=103'));
      expect(primaryActionFor(doing, const ResumePoint(assignmentId: 11, doodleHints: false, questionId: 103, position: 3)), (
        label: 'Continue',
        location: '/student/assignments/11',
      ));
      expect(primaryActionFor(doing, null), (label: 'Continue', location: '/student/assignments/11'));
      expect(primaryActionFor(todo, withDoodle), (label: 'Start', location: '/student/assignments/12'));
    });
  });

  group('cubit', () {
    test('loads the day, then where the in-progress work picks up', () async {
      final (api, adapter) = fakeApi(server());
      final cubit = TodayCubit(api: api);
      await cubit.load();
      final state = cubit.state as TodayLoaded;
      expect(state.today.firstName, 'Aarav');
      expect(state.today.homework, hasLength(3));
      expect(state.resume, const ResumePoint(assignmentId: 11, doodleHints: true, questionId: 103, position: 3));
      expect(adapter.requests.map((r) => r.path), ['/me/today', '/me/assignments/11']);
      await cubit.close();
    });

    test('a missing detail keeps the plain Continue', () async {
      final (api, _) = fakeApi(server(detailFails: true));
      final cubit = TodayCubit(api: api);
      await cubit.load();
      expect((cubit.state as TodayLoaded).resume, isNull);
      await cubit.close();
    });

    test('offline reads as a load failure with what to do next', () async {
      final (api, _) = fakeApi((o) async => throw DioException.connectionError(requestOptions: o, reason: 'refused'));
      final cubit = TodayCubit(api: api);
      await cubit.load();
      expect(cubit.state, TodayError(TodayCubit.loadFailedMessage));
      await cubit.close();
    });

    test("a 4xx keeps the server's words", () async {
      final (api, _) = fakeApi((_) async => jsonBody({'error': 'Only students have this page'}, 403));
      final cubit = TodayCubit(api: api);
      await cubit.load();
      expect(cubit.state, const TodayError('Only students have this page'));
      await cubit.close();
    });
  });

  group('page', () {
    for (final size in const [Size(1440, 1600), Size(1280, 1600), Size(820, 2600), Size(380, 4200)]) {
      testWidgets('lays out every section without overflow at ${size.width.toInt()}px', (tester) async {
        await pumpToday(tester, server(), size: size);
        expect(find.text('Namaste, Aarav'), findsOneWidget);
        expect(find.textContaining('3 things due this week. 4 days in a row.'), findsOneWidget);
        expect(find.text('Continue with Q3'), findsOneWidget);
        expect(find.text('Lens formula practice'), findsOneWidget);
        expect(find.textContaining('Watch the sign of f'), findsOneWidget);
        expect(find.text('Stuck? Ask Doodle.'), findsOneWidget);
        expect(find.text('Now'), findsOneWidget);
        expect(find.text('Present'), findsOneWidget);
        expect(find.text('How do I get R from V and I?'), findsOneWidget);
        expect(find.text('Not tracked yet'), findsOneWidget);
        expect(find.textContaining('overdue', findRichText: true), findsNothing);
      });
    }

    testWidgets('Continue with Q3 opens the question with Doodle', (tester) async {
      await pumpToday(tester, server());
      await tester.tap(find.text('Continue with Q3'));
      await tester.pumpAndSettle();
      expect(find.text('at /student/doodle/question?assignment=11&question=103'), findsOneWidget);
    });

    testWidgets('with Doodle off, Continue opens the work', (tester) async {
      await pumpToday(tester, server(doodleHints: false));
      expect(find.text('Continue with Q3'), findsNothing);
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
      expect(find.text('at /student/assignments/11'), findsOneWidget);
    });

    testWidgets('a post opens its class', (tester) async {
      await pumpToday(tester, server());
      await tester.tap(find.text('Worksheet answers'));
      await tester.pumpAndSettle();
      expect(find.text('at /student/classes?class=5'), findsOneWidget);
    });

    testWidgets('See feedback opens the marked work', (tester) async {
      await pumpToday(tester, server());
      await tester.tap(find.text('See feedback'));
      await tester.pumpAndSettle();
      expect(find.text('at /student/assignments/20'), findsOneWidget);
    });

    testWidgets('a quiet day says so', (tester) async {
      final quiet = todayJson(homework: [], streak: 0)
        ..['justMarked'] = null
        ..['posts'] = []
        ..['timetable'] = []
        ..['doubts'] = {'open': 0, 'answered': 0, 'latest': []}
        ..['week'] = {'handedIn': 0, 'due': 0, 'average': null};
      await pumpToday(tester, server(today: quiet), size: const Size(380, 3000));
      expect(find.textContaining('Nothing due this week.'), findsOneWidget);
      expect(find.text('Nothing to do right now. New homework shows up here.'), findsOneWidget);
      expect(find.text('Just marked'), findsNothing);
      expect(find.text('No new posts from your classes.'), findsOneWidget);
      expect(find.text('No classes on the timetable today.'), findsOneWidget);
      expect(find.textContaining('No doubts yet.'), findsOneWidget);
    });

    testWidgets('an error offers Try again', (tester) async {
      var fail = true;
      await pumpToday(tester, (o) async {
        if (fail) throw DioException.connectionError(requestOptions: o, reason: 'refused');
        return server()(o);
      });
      expect(find.text(TodayCubit.loadFailedMessage), findsOneWidget);
      fail = false;
      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();
      expect(find.text('Namaste, Aarav'), findsOneWidget);
    });
  });
}
