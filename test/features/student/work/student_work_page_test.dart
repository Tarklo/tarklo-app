import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/student/work/state/work_cubit.dart';
import 'package:tarklo/features/student/work/student_work_page.dart';
import 'package:tarklo/ui/ui.dart';

import 'fake_work_server.dart';

/// The same shape as lib/router/router.dart: one page key per assignment, the step in the query.
GoRouter _router(String initial) => GoRouter(
  initialLocation: initial,
  routes: [
    ShellRoute(
      builder: (context, state, child) => Scaffold(body: child),
      routes: [
        GoRoute(path: '/student/homework', builder: (context, state) => const Text('Homework page')),
        GoRoute(path: '/student/doodle/question', builder: (context, state) => Text('Doodle question ${state.uri.query}')),
        GoRoute(path: '/student/doubts', builder: (context, state) => Text('Doubts ${state.uri.query}')),
        GoRoute(
          path: '/student/assignments/:id',
          pageBuilder: (context, state) {
            final id = int.parse(state.pathParameters['id']!);
            return NoTransitionPage(
              key: ValueKey('student-work-$id'),
              child: StudentWorkPage(assignmentId: id, step: state.uri.queryParameters['step']),
            );
          },
        ),
      ],
    ),
  ],
);

void main() {
  late FakeWorkServer server;

  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  setUp(() {
    server = FakeWorkServer();
    StudentWorkPage.debugCreateCubit = (id) => WorkCubit(assignmentId: id, api: server.api, saveDelay: const Duration(milliseconds: 10));
  });

  tearDown(() => StudentWorkPage.debugCreateCubit = null);

  Future<GoRouter> open(WidgetTester tester, String location, {Size size = const Size(1440, 1400)}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final router = _router(location);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router, theme: TarkloTheme.day));
    await tester.pumpAndSettle();
    return router;
  }

  String where(GoRouter router) => router.routerDelegate.currentConfiguration.uri.toString();

  testWidgets('answer, move through the steps, review, confirm and hand in', (tester) async {
    final router = await open(tester, '/student/assignments/$assignmentId?step=q1');
    expect(find.text('Electricity · test 3'), findsOneWidget);
    expect(find.text('The SI unit of resistance is'), findsOneWidget);
    expect(find.text('0 of 6 answered'), findsOneWidget);
    expect(find.text('Get a hint from Doodle'), findsOneWidget);

    await tester.tap(find.text('ohm'));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pumpAndSettle();
    expect(server.saves(), hasLength(1));
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('1 of 6 answered'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(where(router), '/student/assignments/$assignmentId?step=q2');
    expect(find.text('Blank 1', skipOffstage: false), findsNothing);
    expect(find.bySemanticsLabel('Blank 1'), findsOneWidget);

    await tester.tap(find.text('Review and submit').first);
    await tester.pumpAndSettle();
    expect(where(router), '/student/assignments/$assignmentId?step=review');
    expect(find.text('Review before you submit'), findsOneWidget);
    expect(find.textContaining('5 not answered'), findsOneWidget);

    await tester.tap(find.text('Submit test'));
    await tester.pumpAndSettle();
    expect(find.textContaining('You answered 1 of 6 questions'), findsOneWidget);
    expect(server.where('POST', '/me/assignments/$assignmentId/submit'), isEmpty, reason: 'nothing is sent before the confirm');

    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();
    expect(server.where('POST', '/me/assignments/$assignmentId/submit'), hasLength(1));
    expect(where(router), '/student/assignments/$assignmentId?step=done');
    expect(find.text('Submitted to Ms Iyer'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('Doodle off shows the lock pill; on, the hint opens the question with Doodle', (tester) async {
    server.detail = detailJson(doodleHints: false);
    await open(tester, '/student/assignments/$assignmentId?step=q1');
    expect(find.text('Doodle is off for this test'), findsOneWidget);
    expect(find.text('Get a hint from Doodle'), findsNothing);
  });

  testWidgets('a group step shows the stimulus and both parts', (tester) async {
    final router = await open(tester, '/student/assignments/$assignmentId?step=q5');
    expect(find.text('A 6 V battery and two resistors in series.'), findsOneWidget);
    expect(find.text('(a)'), findsOneWidget);
    expect(find.text('(b)'), findsOneWidget);
    await tester.tap(find.text('Get a hint from Doodle'));
    await tester.pumpAndSettle();
    expect(where(router), contains('/student/doodle/question?assignment=$assignmentId&question=105'));
  });

  testWidgets('handed in and waiting is calm', (tester) async {
    server.detail = detailJson(status: 'handed_in', submission: {'submittedAt': '2026-11-30T10:00:00Z', 'released': false, 'answers': <dynamic>[]});
    await open(tester, '/student/assignments/$assignmentId');
    expect(find.text('Handed in'), findsOneWidget);
    expect(find.textContaining('Marks come after Ms Iyer checks them'), findsOneWidget);
    await tester.tap(find.text('See my answers'));
    await tester.pumpAndSettle();
    expect(find.text("Your answers. You can't change them now."), findsOneWidget);
  });

  testWidgets('the result: score, note, where marks went, filter and Ask about this mark', (tester) async {
    server.detail = detailJson(submission: releasedSubmission(), status: 'marked', score: 2, percent: 50);
    final router = await open(tester, '/student/assignments/$assignmentId');
    expect(find.text('2 / 12'), findsOneWidget);
    expect(find.text('“Good work on units.”'), findsOneWidget);
    expect(find.text('Your last 3 in Physics'), findsOneWidget);
    expect(find.text('Found the current'), findsOneWidget);
    expect(find.text('Showed the working'), findsOneWidget);
    expect(find.textContaining('rank', findRichText: true), findsNothing);

    await tester.tap(find.text('Where I lost marks'));
    await tester.pumpAndSettle();
    expect(find.text('The SI unit of resistance is'), findsNothing);
    expect(find.text('Ask about this mark'), findsWidgets);

    await tester.tap(find.text('Ask about this mark').first);
    await tester.pumpAndSettle();
    expect(find.textContaining('The mark only changes if your teacher decides'), findsOneWidget);
    await tester.tap(find.text('Send to Ms Iyer'));
    await tester.pumpAndSettle();
    expect((server.where('POST', '/doubts').single.data as Map)['kind'], 'mark_query');
    expect(find.textContaining('Sent to Ms Iyer'), findsOneWidget);

    await tester.tap(find.text('Practise this with Doodle').first);
    await tester.pumpAndSettle();
    expect(where(router), contains('/student/doodle/question'));
  });

  testWidgets('holds up at phone width', (tester) async {
    await open(tester, '/student/assignments/$assignmentId?step=q4', size: const Size(390, 900));
    expect(tester.takeException(), isNull);
    expect(find.text('LIST I'), findsOneWidget);
    await open(tester, '/student/assignments/$assignmentId?step=review', size: const Size(390, 900));
    expect(tester.takeException(), isNull);
    server.detail = detailJson(submission: releasedSubmission(), status: 'marked', score: 2, percent: 50);
    await open(tester, '/student/assignments/$assignmentId', size: const Size(390, 900));
    expect(tester.takeException(), isNull);
    expect(find.text('Question by question'), findsOneWidget);
  });
}
