import 'dart:ui' show Tristate;

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/assignments/new_assignment_page.dart';
import 'package:tarklo/features/assignments/state/new_assignment_cubit.dart';
import 'package:tarklo/ui/ui.dart';

import 'fake_api.dart';

int? _int(String? v) => v == null ? null : int.tryParse(v);

/// The same shape as lib/router/router.dart: a shell, and one page key for every step.
GoRouter _router(String initial) => GoRouter(
  initialLocation: initial,
  routes: [
    GoRoute(
      path: '/classes',
      builder: (context, state) => Scaffold(body: Text('Classes page ${state.uri.query}')),
    ),
    ShellRoute(
      builder: (context, state, child) => Scaffold(body: child),
      routes: [
        GoRoute(
          path: '/assignments/new/:step',
          pageBuilder: (context, state) {
            final q = state.uri.queryParameters;
            return NoTransitionPage(
              key: const ValueKey('new-assignment'),
              child: NewAssignmentPage(step: state.pathParameters['step']!, classId: _int(q['class']), paperId: _int(q['paper'])),
            );
          },
        ),
      ],
    ),
  ],
);

void main() {
  late FakeServer server;
  late int created;

  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  setUp(() {
    server = FakeServer();
    created = 0;
    NewAssignmentCubit.clearParked();
    NewAssignmentPage.debugCreateCubit = () {
      created++;
      return NewAssignmentCubit(api: server.api, clock: () => DateTime(2026, 11, 26, 15), searchDelay: Duration.zero);
    };
  });

  tearDown(() => NewAssignmentPage.debugCreateCubit = null);

  Future<GoRouter> open(WidgetTester tester, String location, {Size size = const Size(1440, 1100)}) async {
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

  testWidgets('landing on a later step with nothing chosen goes back to the first incomplete step', (tester) async {
    final router = await open(tester, '/assignments/new/review');
    expect(where(router), '/assignments/new/class');
    expect(find.text('Who is it for?'), findsOneWidget);
  });

  testWidgets('one cubit for the whole flow: choices survive step changes, back and forward', (tester) async {
    final router = await open(tester, '/assignments/new/class?class=3');
    expect(find.text('Who is it for?'), findsOneWidget);

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(where(router), '/assignments/new/questions?class=3');
    expect(find.text('Which questions?'), findsOneWidget);

    // Continue without questions: inline error, no move.
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Add at least one question.'), findsOneWidget);
    expect(where(router), '/assignments/new/questions?class=3');

    // Browser back: the class step again, 10 B still ticked; tick 10 A too.
    router.go('/assignments/new/class?class=3');
    await tester.pumpAndSettle();
    expect(find.text('Who is it for?'), findsOneWidget);
    await tester.tap(find.text('10 A'));
    await tester.pumpAndSettle();

    // Browser forward: both classes are in the footer summary, still the same flow.
    router.go('/assignments/new/questions?class=3');
    await tester.pumpAndSettle();
    expect(find.textContaining('10 B, 10 A'), findsOneWidget);
    expect(created, 1);

    // The stepper skips ahead only as far as the first step that needs something.
    await tester.tap(find.text('Review'));
    await tester.pumpAndSettle();
    expect(where(router), '/assignments/new/questions?class=3');
  });

  testWidgets('a paper link lands on Review, assigns, and ends on the Assigned step', (tester) async {
    final router = await open(tester, '/assignments/new/review?class=3&paper=5');
    expect(where(router), '/assignments/new/review?class=3&paper=5');
    expect(find.text('Check and assign'), findsOneWidget);
    expect(find.text('What a student sees'.toUpperCase()), findsOneWidget);
    expect(find.text('Due tomorrow, 11:59 pm'), findsOneWidget);

    await tester.tap(find.text('Ask Folio to check it'));
    await tester.pumpAndSettle();
    expect(find.textContaining("Folio isn't connected yet"), findsOneWidget);

    await tester.tap(find.text('Assign to 10 B'));
    await tester.pumpAndSettle();
    expect(where(router), '/assignments/new/assigned?class=3&paper=5');
    expect(find.text('Assigned to 10 B'), findsOneWidget);
    expect(find.text('Assignment sent'), findsOneWidget);
    expect(find.text('Also save as a paper'), findsNothing); // it came from a paper

    await tester.tap(find.text('Open in Classes'));
    await tester.pumpAndSettle();
    expect(where(router), '/classes?class=3&tab=assignments&assignment=103');
  });

  testWidgets('browser back from Assigned starts a fresh assignment instead of re-sending', (tester) async {
    final router = await open(tester, '/assignments/new/review?class=3&paper=5');
    await tester.tap(find.text('Assign to 10 B'));
    await tester.pumpAndSettle();
    expect(where(router), '/assignments/new/assigned?class=3&paper=5');

    router.go('/assignments/new/review?class=3&paper=5');
    await tester.pumpAndSettle();
    // Same class, no questions yet, and the paper isn't reloaded.
    expect(where(router), '/assignments/new/questions?class=3');
    expect(find.text('Questions you pick show up here.'), findsOneWidget);
    expect(server.requests.where((r) => r.method == 'POST'), hasLength(1));
    expect(created, 1);
  });

  testWidgets('Set another keeps the class and goes back to the first step', (tester) async {
    final router = await open(tester, '/assignments/new/review?class=3&paper=5');
    await tester.tap(find.text('Assign to 10 B'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Set another'));
    await tester.pumpAndSettle();
    expect(where(router), '/assignments/new/class?class=3');
    expect(find.text('New assignment'), findsOneWidget);
    expect(find.textContaining('10 B · 0 questions'), findsOneWidget);
  });

  // The test font is about twice as wide as Lexend, so passing here leaves room to spare.
  for (final width in [380.0, 720.0, 1000.0, 1440.0]) {
    testWidgets('every step and source lays out at ${width.toInt()}px', (tester) async {
      server.bankQuestions = [
        ...server.bankQuestions,
        groupJson(7, 'Series circuit', 'A 6 V battery, a 2 Ω and a 4 Ω resistor are in series with an ammeter.', [
          question(30, 'fill_blank', 'The SI unit of current is the {{1}}.', 1),
          question(31, 'nat', 'Find the potential difference across the 4 Ω resistor.', 2),
        ]),
      ];
      final router = await open(tester, '/assignments/new/class?class=3&paper=5', size: Size(width, 900));
      final compact = width < 560;
      Future<void> tap(String text) async {
        await tester.ensureVisible(find.text(text));
        await tester.tap(find.text(text));
        await tester.pumpAndSettle();
      }

      for (final step in ['questions', 'settings', 'review']) {
        router.go('/assignments/new/$step?class=3&paper=5');
        await tester.pumpAndSettle();
        expect(where(router), '/assignments/new/$step?class=3&paper=5');
        if (step == 'questions') {
          await tap('All papers');
          expect(find.text("Ohm's law quiz"), findsWidgets);
          await tap(compact ? 'Banks' : 'Question banks');
          expect(find.text('Find the power of a lens of focal length 50 cm.'), findsOneWidget);
          expect(find.textContaining('Group · 2 parts · 3 marks'), findsOneWidget);
          await tap('Series circuit');
          await tap(compact ? 'Past work' : 'Past assignments');
          expect(find.textContaining('got it right'), findsOneWidget);
        }
      }
      await tap('Assign to 10 B');
      expect(find.text('Assigned to 10 B'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Settings: kind chips (Test turns Doodle hints off) and a late-work date; Review shows the kind', (tester) async {
    final router = await open(tester, '/assignments/new/settings?class=3&paper=5');
    expect(where(router), '/assignments/new/settings?class=3&paper=5');
    for (final k in ['Practice', 'Worksheet', 'Test', 'Quiz', 'Practice set']) {
      expect(find.text(k), findsOneWidget);
    }
    await tester.ensureVisible(find.text('Let Doodle give hints'));
    await tester.tap(find.text('Let Doodle give hints'));
    await tester.pumpAndSettle();
    var doodle = find.ancestor(of: find.text('Let Doodle give hints'), matching: find.byType(Semantics)).first;
    expect(tester.getSemantics(doodle).flagsCollection.isToggled, Tristate.isTrue);
    await tester.ensureVisible(find.text('Test'));
    await tester.tap(find.text('Test'));
    await tester.pumpAndSettle();
    expect(find.text("Doodle's hints start off for a test."), findsOneWidget);
    doodle = find.ancestor(of: find.text('Let Doodle give hints'), matching: find.byType(Semantics)).first;
    expect(tester.getSemantics(doodle).flagsCollection.isToggled, Tristate.isFalse);

    expect(find.text('Accept late work until'), findsOneWidget);
    expect(find.text('Any time'), findsOneWidget);

    router.go('/assignments/new/review?class=3&paper=5');
    await tester.pumpAndSettle();
    expect(find.text('Kind'), findsOneWidget);
    expect(find.text('Test'), findsNWidgets(2), reason: 'the summary row and the student preview pill');
    expect(tester.takeException(), isNull);
  });
}
