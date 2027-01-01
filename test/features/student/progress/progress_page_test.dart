import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/student/progress/student_progress_page.dart';
import 'package:tarklo/ui/ui.dart';

import 'progress_fakes.dart';

Future<(GoRouter, FakeServer)> _pump(
  WidgetTester tester, {
  String location = '/student/progress',
  Size size = const Size(1280, 2000),
  Map<String, Handler>? routes,
  bool evening = false,
  bool motion = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final server = FakeServer(routes ?? progressRoutes());
  final api = apiFor(server);
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/student/progress',
        builder: (context, state) => Scaffold(
          body: StudentProgressView(api: api, classId: int.tryParse(state.uri.queryParameters['class'] ?? ''), today: today),
        ),
      ),
      GoRoute(
        path: '/student/profile',
        builder: (context, state) => Scaffold(body: Text('profile ${state.uri}')),
      ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      theme: evening ? TarkloTheme.evening : TarkloTheme.day,
      routerConfig: router,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: !motion),
        child: child!,
      ),
    ),
  );
  if (motion) {
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  } else {
    await tester.pumpAndSettle();
  }
  return (router, server);
}

String _uri(GoRouter r) => r.routerDelegate.currentConfiguration.uri.toString();

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final size in const [Size(1440, 1800), Size(1280, 1800), Size(1024, 2200), Size(760, 2800), Size(380, 4200)]) {
    testWidgets('lays out at ${size.width.toInt()}px', (tester) async {
      await _pump(tester, size: size);
      expect(tester.takeException(), isNull);
      expect(find.text('My progress'), findsOneWidget);
      expect(find.text('74%'), findsOneWidget);
      expect(find.text('Up 6 points on the 3 months before'), findsOneWidget);
      expect(find.text('9 / 10'), findsOneWidget);
      expect(find.text('Not tracked yet'), findsOneWidget);
      expect(find.text('4 days'), findsOneWidget);
      expect(find.text('Best: 11 days'), findsOneWidget);
      expect(find.text('Ray diagrams · Physics', findRichText: true), findsOneWidget);
      expect(find.text('Practise with Doodle'), findsNWidgets(2));
      expect(find.text('Written'), findsOneWidget);
      expect(find.text('States the unit'), findsOneWidget);
      expect(find.text('80%'), findsOneWidget, reason: 'the goal');
      expect(find.text('Weekly summary'), findsOneWidget);
      expect(find.textContaining('rank', findRichText: true), findsNothing);
      expect(find.textContaining('overdue', findRichText: true), findsNothing);
    });
  }

  testWidgets('lays out in the Evening theme', (tester) async {
    await _pump(tester, evening: true);
    expect(tester.takeException(), isNull);
    expect(find.text('My progress'), findsOneWidget);
  });

  testWidgets('with motion on, entrances, the chart and the filter run cleanly', (tester) async {
    final (router, _) = await _pump(tester, motion: true);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Maths'));
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(_uri(router), '/student/progress?class=2');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the subject filter goes through the URL and changes every panel', (tester) async {
    final (router, server) = await _pump(tester);
    await tester.tap(find.text('Maths'));
    await tester.pumpAndSettle();
    expect(_uri(router), '/student/progress?class=2');
    expect(server.calls, contains('GET /me/progress {classId: 2}'));
    expect(find.text('Maths average'), findsOneWidget);
    expect(find.text('Down 2 points on the 3 months before'), findsOneWidget);
    await tester.tap(find.text('All subjects'));
    await tester.pumpAndSettle();
    expect(_uri(router), '/student/progress');
    expect(find.text('My average'), findsOneWidget);
  });

  testWidgets('hovering the chart shows the piece of work and its mark', (tester) async {
    await _pump(tester);
    final chart = find.bySemanticsLabel(RegExp('^My marks on the last 4 pieces'));
    expect(chart, findsOneWidget);
    await tester.tapAt(tester.getTopRight(chart) + const Offset(-14, 120));
    await tester.pump();
    expect(find.text('Lens formula practice'), findsOneWidget);
    expect(find.text('70%'), findsOneWidget);
  });

  testWidgets('Practise with Doodle waits and says Doodle is not connected', (tester) async {
    await _pump(tester);
    await tester.tap(find.text('Practise with Doodle').first);
    await tester.pumpAndSettle();
    expect(find.byType(DoodleNotConnected), findsOneWidget);
    expect(find.byType(DoodleMascot), findsOneWidget);
  });

  testWidgets('the goal stepper saves and shows Saved', (tester) async {
    final (_, server) = await _pump(tester);
    await tester.tap(find.bySemanticsLabel('Raise my goal by 5'));
    await tester.pump();
    expect(find.text('85%'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pump();
    expect(find.text('Saved'), findsOneWidget);
    expect(server.calls.last, 'PUT /me/settings');
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Saved'), findsNothing);
  });

  testWidgets('the family link opens Profile on the Family section', (tester) async {
    final (router, _) = await _pump(tester);
    await tester.tap(find.text('Add or remove family in Profile'));
    await tester.pumpAndSettle();
    expect(_uri(router), '/student/profile?section=family');
  });

  testWidgets('a failed load says so and offers Try again', (tester) async {
    var fail = true;
    final routes = progressRoutes()..['GET /me/progress'] = (o) => fail ? serverError() : progressJson();
    await _pump(tester, routes: routes);
    expect(find.text("Couldn't load your progress. Check your connection and try again."), findsOneWidget);
    fail = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('74%'), findsOneWidget);
  });

  testWidgets('no classes yet offers Join a class', (tester) async {
    final routes = progressRoutes()..['GET /me/progress'] = (_) => {...progressJson(), 'classes': <Object>[]};
    await _pump(tester, routes: routes);
    expect(find.text('Nothing to show yet'), findsOneWidget);
    expect(find.text('Join a class'), findsOneWidget);
  });
}
