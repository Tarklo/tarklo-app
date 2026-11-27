import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/connection_status.dart';
import 'package:tarklo/features/system/coming_soon_page.dart';
import 'package:tarklo/features/system/connection_banner.dart';
import 'package:tarklo/features/system/status_page.dart';
import 'package:tarklo/ui/ui.dart';

Future<GoRouter> pumpAt(WidgetTester tester, String location, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: location,
    errorBuilder: (_, _) => const StatusPage(kind: StatusKind.notFound),
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const Scaffold(body: Text('Start')),
      ),
      GoRoute(
        path: '/status/:kind',
        builder: (_, s) => StatusPage(kind: StatusKind.fromWire(s.pathParameters['kind'])!),
      ),
      GoRoute(
        path: '/soon/:feature',
        builder: (_, s) => ComingSoonPage(info: comingSoonFeatures[s.pathParameters['feature']]!),
      ),
      GoRoute(
        path: '/student/classes',
        builder: (_, s) => Scaffold(body: Text('Classes ${s.uri.queryParameters['code']}')),
      ),
    ],
  );
  await tester.pumpWidget(MaterialApp.router(theme: TarkloTheme.day, routerConfig: router));
  await tester.pump(const Duration(milliseconds: 600));
  return router;
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  test('every kind has its own address segment', () {
    for (final kind in StatusKind.values) {
      expect(StatusKind.fromWire(kind.wire), kind);
    }
    expect(StatusKind.fromWire('nope'), isNull);
  });

  group('status pages', () {
    const titles = {
      '404': "This page isn't here",
      '500': 'Something went wrong on our side',
      'offline': "You're offline",
      'maintenance': 'Tarklo is being updated',
      '403': "You don't have access to this",
      'expired': 'This invite link has expired',
    };
    for (final size in [const Size(1280, 800), const Size(380, 700)]) {
      for (final e in titles.entries) {
        testWidgets('/status/${e.key} fits at ${size.width.toInt()}px', (tester) async {
          await pumpAt(tester, '/status/${e.key}', size);
          expect(find.text(e.value), findsOneWidget);
          expect(find.text('Go to Today'), findsWidgets);
          expect(tester.takeException(), isNull);
        });
      }
    }

    testWidgets('an unknown address shows the not-found page', (tester) async {
      await pumpAt(tester, '/no/such/page', const Size(1280, 800));
      expect(find.text("This page isn't here"), findsOneWidget);
      expect(find.text('404'), findsOneWidget);
      await tester.tap(find.text('Go to Today').first);
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.text('Start'), findsOneWidget);
    });

    testWidgets('a server error with a code offers Copy', (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: TarkloTheme.day,
          home: const StatusPage(kind: StatusKind.serverError, errorId: 'TK-5Q2-81F'),
        ),
      );
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.text('Error TK-5Q2-81F'), findsOneWidget);
      expect(find.text('Copy'), findsOneWidget);
      expect(find.textContaining('support@tarklo.app'), findsOneWidget);
    });

    testWidgets('maintenance with a time counts down', (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: TarkloTheme.day,
          home: StatusPage(kind: StatusKind.maintenance, backBy: DateTime.now().add(const Duration(minutes: 25))),
        ),
      );
      await tester.pump(const Duration(seconds: 2));
      expect(find.textContaining('24:'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('the expired invite page asks for all six letters, then opens Classes with the code', (tester) async {
      await pumpAt(tester, '/status/expired', const Size(1280, 800));
      await tester.tap(find.text('Join with code'));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Type all 6 letters'), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
      await tester.enterText(find.byType(EditableText).first, 'ABCDEF');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Join with code'));
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.text('Classes ABCDEF'), findsOneWidget);
    });
  });

  group('coming soon', () {
    for (final size in [const Size(1280, 800), const Size(380, 700)]) {
      testWidgets('live classes fits at ${size.width.toInt()}px', (tester) async {
        await pumpAt(tester, '/soon/live-classes', size);
        expect(find.text('Live classes'), findsOneWidget);
        expect(find.text('COMING SOON'), findsOneWidget);
        expect(find.text('Attendance on its own'), findsOneWidget);
        expect(find.textContaining('early 2027', findRichText: true), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('connection banner', () {
    tearDown(() => ConnectionStatus.instance.reached());

    testWidgets('drops in when Tarklo cannot be reached and leaves when it can', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: TarkloTheme.day,
          home: const ConnectionBanner(child: Scaffold(body: Text('Page'))),
        ),
      );
      expect(find.textContaining("You're offline"), findsNothing);

      ConnectionStatus.instance.lost();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.textContaining("You're offline"), findsOneWidget);
      expect(find.text('Try now'), findsOneWidget);
      expect(find.text('Page'), findsOneWidget, reason: 'the page stays');

      ConnectionStatus.instance.reached();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Back online.'), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
      expect(find.text('Back online.'), findsNothing);
      await tester.pumpWidget(const SizedBox());
    });
  });
}
