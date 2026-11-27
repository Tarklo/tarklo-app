import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/home/state/home_cubit.dart';
import 'package:tarklo/features/home/teacher_home_page.dart';
import 'package:tarklo/ui/ui.dart';

import 'home_fixtures.dart';

/// Pumps Today on a fake API at [size], with reduced motion so entrances settle at once.
Future<GoRouter> pumpHome(WidgetTester tester, Future<ResponseBody> Function(RequestOptions o) respond, {Size size = const Size(1280, 1400)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final (api, _) = fakeApi(respond);
  Widget landing(String name) => Scaffold(body: Builder(builder: (context) => Text('$name ${GoRouterState.of(context).uri}')));
  final router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/home',
        builder: (_, _) => Scaffold(
          body: BlocProvider(
            create: (_) => HomeCubit(api: api)..load(),
            child: const TeacherHomeView(),
          ),
        ),
      ),
      GoRoute(path: '/classes', builder: (_, _) => landing('classes')),
      GoRoute(path: '/zuro', builder: (_, _) => landing('zuro')),
      GoRoute(path: '/reports', builder: (_, _) => landing('reports')),
      GoRoute(path: '/doubts', builder: (_, _) => landing('doubts')),
      GoRoute(path: '/assignments/new', builder: (_, _) => landing('new work')),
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
  return router;
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('a busy day', () {
    for (final size in const [Size(1440, 1400), Size(1280, 1400), Size(1024, 1600), Size(820, 2200), Size(380, 3600)]) {
      testWidgets('lays out without overflow at ${size.width.toInt()}px', (tester) async {
        await pumpHome(tester, (_) async => jsonBody(busyDayJson()), size: size);
        expect(find.textContaining('Meera.'), findsOneWidget);
        expect(find.text('2 of 5 done today'), findsOneWidget);
        expect(find.text('About 40 minutes left. Then the evening is yours.'), findsOneWidget);
        expect(find.text('Mark 9 written answers'), findsOneWidget);
        expect(find.text('3 classes, all ready'), findsOneWidget);
        expect(find.text('6 students in 10 B asked about Q3'), findsOneWidget);
        expect(find.text('1h 36m'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('Start marking opens the batch in Classes', (tester) async {
      final router = await pumpHome(tester, (_) async => jsonBody(busyDayJson()));
      await tester.tap(find.text('Start marking'));
      await tester.pumpAndSettle();
      expect(router.routerDelegate.currentConfiguration.uri.toString(), '/classes?class=7&tab=assignments&assignment=41');
    });

    testWidgets('Later hides Next up for this visit, with Undo', (tester) async {
      await pumpHome(tester, (_) async => jsonBody(busyDayJson()));
      await tester.tap(find.text('Later'));
      await tester.pumpAndSettle();
      expect(find.text('Mark 9 written answers'), findsNothing);
      expect(find.text('Undo'), findsOneWidget);
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();
      expect(find.text('Mark 9 written answers'), findsOneWidget);
      await tester.pump(const Duration(seconds: 7));
    });

    testWidgets('a suggestion fills the box and says Zuro is not connected', (tester) async {
      await pumpHome(tester, (_) async => jsonBody(busyDayJson()));
      expect(find.byType(ZuroNotConnected), findsNothing);
      await tester.tap(find.text('A 10-minute recap on the lens formula for 9 A'));
      await tester.pumpAndSettle();
      expect(find.byType(ZuroNotConnected), findsOneWidget);
      expect(tester.widget<ZuroMascot>(find.byType(ZuroMascot)).state, MascotState.waiting);
      expect(find.widgetWithText(TextField, 'A 10-minute recap on the lens formula for 9 A'), findsOneWidget);

      // Typing again brings the suggestions back; sending shows the line again.
      await tester.enterText(find.byType(TextField), 'A worksheet on refraction');
      await tester.pumpAndSettle();
      expect(find.byType(ZuroNotConnected), findsNothing);
      await tester.testTextInput.receiveAction(TextInputAction.send);
      await tester.pumpAndSettle();
      expect(find.byType(ZuroNotConnected), findsOneWidget);
    });

    testWidgets('Open Zuro goes to Zuro', (tester) async {
      final router = await pumpHome(tester, (_) async => jsonBody(busyDayJson()));
      await tester.tap(find.text('Open Zuro'));
      await tester.pumpAndSettle();
      expect(router.routerDelegate.currentConfiguration.uri.toString(), '/zuro');
    });

    testWidgets('Doubts from Pilo names the question and opens Doubts', (tester) async {
      final router = await pumpHome(tester, (_) async => jsonBody(busyDayJson()));
      expect(find.text('6 students in 10 B asked about Q3'), findsOneWidget);
      expect(find.text('Aarav, Sana, Dev, Ishaan'), findsOneWidget);
      await tester.tap(find.text('Open Doubts'));
      await tester.pumpAndSettle();
      expect(router.routerDelegate.currentConfiguration.uri.toString(), '/doubts');
      expect(tester.takeException(), isNull);
    });

    testWidgets('no open doubts says how doubts arrive', (tester) async {
      await pumpHome(tester, (_) async => jsonBody(quietDayJson()));
      expect(find.text('No open doubts'), findsOneWidget);
      expect(find.text('Open Doubts'), findsNothing);
    });

    testWidgets('a session opens its class', (tester) async {
      final router = await pumpHome(tester, (_) async => jsonBody(busyDayJson()));
      await tester.tap(find.text('The lens formula'));
      await tester.pumpAndSettle();
      expect(router.routerDelegate.currentConfiguration.uri.toString(), '/classes?class=8');
    });
  });

  testWidgets('a quiet day shows calm empty blocks', (tester) async {
    await pumpHome(tester, (_) async => jsonBody(quietDayJson()));
    expect(find.text('Nothing on today'), findsOneWidget);
    expect(find.text('Nothing to mark.'), findsOneWidget);
    expect(find.text('Later'), findsNothing);
    expect(find.text('No classes tomorrow'), findsOneWidget);
    expect(find.text('No open doubts'), findsOneWidget);
    expect(find.text('0m'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a new teacher is invited to create a class', (tester) async {
    final router = await pumpHome(tester, (_) async => jsonBody(newTeacherJson()));
    expect(find.text('Start with your first class.'), findsOneWidget);
    expect(find.text('Mark 9 written answers'), findsNothing);
    expect(find.byType(ZuroNotConnected), findsNothing);
    await tester.tap(find.text('Create a class'));
    await tester.pumpAndSettle();
    expect(router.routerDelegate.currentConfiguration.uri.toString(), '/classes');
  });

  testWidgets('an error offers Try again', (tester) async {
    var fail = true;
    await pumpHome(tester, (o) async {
      if (fail) throw DioException.connectionError(requestOptions: o, reason: 'refused');
      return jsonBody(busyDayJson());
    });
    expect(find.text(HomeCubit.loadFailedMessage), findsOneWidget);
    fail = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Mark 9 written answers'), findsOneWidget);
  });
}
