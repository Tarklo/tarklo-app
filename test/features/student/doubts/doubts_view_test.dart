import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/student/doubts/state/doubts_cubit.dart';
import 'package:tarklo/features/student/doubts/student_doubts_page.dart';
import 'package:tarklo/features/student/doubts/widgets/doubt_thread.dart';
import 'package:tarklo/ui/ui.dart';

import 'doubts_fakes.dart';

Future<(GoRouter, DoubtsCubit)> pumpDoubts(WidgetTester tester, DoodleFakeServer server, {Size size = const Size(1440, 1000), String location = '/student/doubts'}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final cubit = DoubtsCubit(api: fakeApi(server));
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/student/doubts',
        builder: (_, state) => Scaffold(
          body: BlocProvider.value(
            value: cubit,
            child: StudentDoubtsView(doubtId: int.tryParse(state.uri.queryParameters['doubt'] ?? ''), tab: state.uri.queryParameters['tab']),
          ),
        ),
      ),
      GoRoute(
        path: '/student/doodle',
        builder: (_, state) => Scaffold(body: Text('doodle ${state.uri}')),
      ),
      GoRoute(
        path: '/student/doodle/question',
        builder: (_, state) => Scaffold(body: Text('question ${state.uri}')),
      ),
    ],
  );
  final q = Uri.parse(location).queryParameters;
  cubit.load(doubtId: int.tryParse(q['doubt'] ?? ''), tab: q['tab']);
  await tester.pumpWidget(
    MaterialApp.router(
      theme: TarkloTheme.day,
      routerConfig: router,
      builder: (context, child) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
    ),
  );
  await tester.pumpAndSettle();
  return (router, cubit);
}

String where(GoRouter router) => router.routerDelegate.currentConfiguration.uri.toString();

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('list with tabs and pills; the answered thread with Doodle note, reply and actions', (tester) async {
    await pumpDoubts(tester, standardDoubtsServer());
    expect(find.text('My doubts'), findsOneWidget);
    expect(find.text('Open · 3'), findsOneWidget);
    expect(find.text('Solved · 1'), findsOneWidget);
    expect(find.text('Answered'), findsWidgets);
    expect(find.text('Waiting'), findsOneWidget);
    expect(find.text('In class'), findsOneWidget);
    expect(find.textContaining('Found the total resistance correctly'), findsOneWidget);
    expect(find.text('Divide both sides by R: I = V / R.'), findsOneWidget);
    expect(find.text('Thanks, got it'), findsOneWidget);
    expect(find.text('Still confused'), findsOneWidget);
    expect(find.text('Try it again with Doodle'), findsOneWidget);
    expect(find.text('Open your chat with Doodle'), findsOneWidget);
    expect(find.textContaining('withdraw'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Still confused starts a follow-up; sending it reaches the teacher', (tester) async {
    final server = standardDoubtsServer();
    await pumpDoubts(tester, server);
    await tester.tap(find.text('Still confused'));
    await tester.pumpAndSettle();
    final field = find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == 'Reply to Ms Iyer');
    expect(tester.widget<TextField>(field).controller!.text, stillConfusedStart);
    await tester.enterText(field, '${stillConfusedStart}we divide by R');
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(body(server.sent('POST /doubts/1/messages').single)['text'], "I'm still not sure why we divide by R");
    expect(tester.widget<TextField>(field).controller!.text, isEmpty);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('Try it again with Doodle goes to the question; Ask Doodle first to Doodle', (tester) async {
    final (router, _) = await pumpDoubts(tester, standardDoubtsServer());
    await tester.tap(find.text('Try it again with Doodle'));
    await tester.pumpAndSettle();
    expect(where(router), '/student/doodle/question?assignment=11&question=31');
    router.go('/student/doubts');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ask Doodle first'));
    await tester.pumpAndSettle();
    expect(where(router), '/student/doodle');
  });

  testWidgets('a waiting doubt says who it waits for, honestly, and can be withdrawn', (tester) async {
    final server = standardDoubtsServer();
    final (router, _) = await pumpDoubts(tester, server);
    await tester.tap(find.text('Why do birds on a wire not get a shock?').first);
    await tester.pumpAndSettle();
    expect(where(router), '/student/doubts?doubt=2&tab=open');
    expect(find.text('Waiting for Ms Iyer. You get a notification when they reply.'), findsOneWidget);
    expect(find.textContaining('usually'), findsNothing);
    await tester.tap(find.text('I figured it out, withdraw this doubt'));
    await tester.pumpAndSettle();
    expect(server.sent('POST /doubts/2/withdraw'), hasLength(1));
    expect(find.text('Withdrawn'), findsWidgets);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('Solved tab from the URL', (tester) async {
    await pumpDoubts(tester, standardDoubtsServer(), location: '/student/doubts?tab=solved');
    expect(find.text('How do I factorise?'), findsWidgets);
    expect(find.text('Thanks, got it'), findsNothing);
  });

  testWidgets('narrow: list over thread, no overflow', (tester) async {
    await pumpDoubts(tester, standardDoubtsServer(), size: const Size(390, 900));
    expect(find.text('Open · 3'), findsOneWidget);
    expect(find.text('Ask Doodle first'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('no doubts: calm empty states', (tester) async {
    final server = standardDoubtsServer();
    server.on('GET /me/doubts', (_) => <Object?>[]);
    await pumpDoubts(tester, server);
    expect(find.text('Nothing open'), findsOneWidget);
    expect(find.text('No doubt open'), findsOneWidget);
  });
}
