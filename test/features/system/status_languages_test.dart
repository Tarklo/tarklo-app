import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/connection_status.dart';
import 'package:tarklo/features/system/coming_soon_page.dart';
import 'package:tarklo/features/system/connection_banner.dart';
import 'package:tarklo/features/system/status_page.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../../ui/language_setup.dart';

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

/// The full-page states, the coming-soon page and the connection banner in every language, on a
/// desktop and on a 380px phone. English is word for word what it was.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  useLanguages();

  final sizes = [const Size(1280, 800), const Size(380, 700)];

  for (final lang in AppLocale.values) {
    final l = lang.strings.system;
    for (final size in sizes) {
      group('${lang.english} at ${size.width.toInt()}px', () {
        final titles = {
          '404': (l.status.notFound.title, l.status.notFound.body),
          '500': (l.status.serverError.title, l.status.serverError.body),
          'offline': (l.status.offline.title, l.status.offline.body),
          'maintenance': (l.status.maintenance.title, l.status.maintenance.soon),
          '403': (l.status.noAccess.title, l.status.noAccess.body),
          'expired': (l.status.expiredLink.title, l.status.expiredLink.body),
        };
        for (final e in titles.entries) {
          testWidgets('/status/${e.key} says it in the language', (tester) async {
            speak(lang);
            await pumpAt(tester, '/status/${e.key}', size);
            expect(find.text(e.value.$1), findsOneWidget);
            expect(find.text(e.value.$2), findsOneWidget);
            expect(find.text(l.status.goToToday), findsWidgets);
            expect(find.text('Tarklo'), findsNothing, reason: 'the lockup is a picture, not text');
            expect(tester.takeException(), isNull);
          });
        }

        testWidgets('a server error with a code', (tester) async {
          speak(lang);
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          await tester.pumpWidget(
            MaterialApp(
              theme: TarkloTheme.day,
              home: const StatusPage(kind: StatusKind.serverError, errorId: 'TK-5Q2-81F'),
            ),
          );
          await tester.pump(const Duration(milliseconds: 600));
          expect(find.text(l.status.errorId(id: 'TK-5Q2-81F')), findsOneWidget);
          expect(find.text(l.status.copy), findsOneWidget);
          expect(find.text(l.status.tryAgain), findsOneWidget);
          expect(find.text(l.status.serverError.contact), findsOneWidget);
          expect(find.textContaining('support@tarklo.app'), findsOneWidget, reason: 'the address stays as it is');
          expect(tester.takeException(), isNull);
        });

        testWidgets('maintenance with a time says when it will be back', (tester) async {
          speak(lang);
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
          final back = DateTime.now().add(const Duration(minutes: 25));
          await tester.pumpWidget(
            MaterialApp(
              theme: TarkloTheme.day,
              home: StatusPage(kind: StatusKind.maintenance, backBy: back),
            ),
          );
          await tester.pump(const Duration(seconds: 2));
          expect(find.text(l.status.maintenance.by(time: DateFormat('h:mm a').format(back))), findsOneWidget);
          expect(find.textContaining('24:'), findsOneWidget, reason: 'the countdown');
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox());
        });

        testWidgets('the expired invite page asks for all six letters in the language', (tester) async {
          speak(lang);
          await pumpAt(tester, '/status/expired', size);
          // A longer sentence pushes the button below the fold of a phone: scroll to it first.
          await tester.ensureVisible(find.text(l.status.joinWithCode));
          await tester.pump();
          await tester.tap(find.text(l.status.joinWithCode));
          await tester.pump(const Duration(milliseconds: 100));
          expect(find.text(l.status.typeAll(n: 6)), findsOneWidget);
          await tester.pump(const Duration(seconds: 3));
        });

        testWidgets('coming soon: live classes', (tester) async {
          speak(lang);
          await pumpAt(tester, '/soon/live-classes', size);
          final live = l.soon.liveClasses;
          expect(find.text(live.title), findsOneWidget);
          expect(find.text(l.soon.badge), findsOneWidget);
          expect(find.text(live.lead), findsOneWidget);
          for (final line in [live.startTitle, live.startBody, live.attendanceTitle, live.attendanceBody, live.doubtsTitle, live.doubtsBody]) {
            expect(find.text(line), findsOneWidget, reason: line);
          }
          // The date is set apart in mono, so the sentence around it comes in two pieces.
          final (before, after) = around((v) => l.soon.planned(when: v));
          expect(find.textContaining(live.planned, findRichText: true), findsOneWidget);
          expect('$before${live.planned}$after', l.soon.planned(when: live.planned));
          expect(find.text(l.soon.back), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      });
    }
  }

  group('the connection banner', () {
    tearDown(() => ConnectionStatus.instance.reached());

    for (final lang in AppLocale.values) {
      final l = lang.strings.system.banner;
      testWidgets('speaks ${lang.english}', (tester) async {
        speak(lang);
        tester.view.physicalSize = const Size(380, 700);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            theme: TarkloTheme.day,
            home: const ConnectionBanner(child: Scaffold(body: Text('Page'))),
          ),
        );
        ConnectionStatus.instance.lost();
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text(l.offline), findsOneWidget);
        expect(find.text(l.tryNow), findsOneWidget);
        expect(find.text('Page'), findsOneWidget, reason: 'the page stays');

        ConnectionStatus.instance.reached();
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text(l.back), findsOneWidget);
        await tester.pump(const Duration(seconds: 3));
        expect(find.text(l.back), findsNothing);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      });
    }
  });

  test('English is word for word what it was', () {
    final l = AppLocale.en.strings.system;
    expect(l.status.notFound.title, "This page isn't here");
    expect(l.status.notFound.body, 'The link may be old, or the page was moved or deleted. Nothing you did went wrong.');
    expect(l.status.serverError.title, 'Something went wrong on our side');
    expect(l.status.offline.backTitle, "You're back online");
    expect(l.status.maintenance.by(time: '5:30 pm'), "We'll be back by 5:30 pm. Nothing is lost.");
    expect(l.status.noAccess.body, "It belongs to a class you're not in, or its owner hasn't shared it with you.");
    expect(l.status.expiredLink.title, 'This invite link has expired');
    expect(l.soon.badge, 'COMING SOON');
    expect(l.soon.planned(when: 'early 2027'), 'Planned for early 2027. Plans can change.');
    expect(l.banner.offline, "You're offline. We'll keep trying to reach Tarklo.");
  });
}
