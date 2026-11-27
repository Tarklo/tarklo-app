import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/landing/landing_content.dart';
import 'package:tarklo/features/landing/landing_page.dart';
import 'package:tarklo/features/landing/widgets/landing_nav.dart';
import 'package:tarklo/features/landing/widgets/scripted_chat.dart';
import 'package:tarklo/ui/ui.dart';

Widget _app({bool reduced = false, bool evening = false}) {
  final router = GoRouter(
    initialLocation: '/welcome',
    routes: [
      GoRoute(path: '/welcome', builder: (context, state) => const LandingPage()),
      GoRoute(
        path: '/sign-in',
        builder: (context, state) => const Text('sign-in page'),
        routes: [GoRoute(path: 'create-account', builder: (context, state) => const Text('create-account page'))],
      ),
    ],
  );
  return MaterialApp.router(
    theme: TarkloTheme.day,
    darkTheme: TarkloTheme.evening,
    themeMode: evening ? ThemeMode.dark : ThemeMode.light,
    routerConfig: router,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(disableAnimations: reduced),
      child: child!,
    ),
  );
}

Future<void> _open(WidgetTester tester, Size size, {bool reduced = false, bool evening = false}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(_app(reduced: reduced, evening: evening));
  await tester.pump(const Duration(seconds: 3));
}

/// Scrolls [finder] to the middle of the page (clear of the sticky nav) and lets the
/// scroll-triggered entrances run.
Future<void> _bringToMiddle(WidgetTester tester, Finder finder) async {
  await Scrollable.ensureVisible(tester.element(finder), alignment: .5);
  await tester.pump();
  await tester.pump(const Duration(seconds: 2));
}

Finder _inNav(String text) => find.descendant(of: find.byType(LandingNav), matching: find.text(text));

/// Fonts come from Google Fonts at runtime, which tests can't reach; they fall back to the
/// test font. This keeps google_fonts' load errors out of the output.
void _landingTest(String description, Future<void> Function(WidgetTester tester) body) {
  testWidgets(description, (tester) async {
    final original = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) {
      final m = message ?? '';
      if (m.contains('google_fonts') || m.contains('troubleshooting') || m.contains('something wrong with your test')) return;
      original(message, wrapWidth: wrapWidth);
    };
    try {
      await body(tester);
    } finally {
      debugPrint = original;
    }
  });
}

Finder _pressable(String label) => find.byWidgetPredicate((w) => w is TkPressable && w.semanticLabel == label);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final size in const [Size(1440, 900), Size(1280, 800), Size(1000, 900), Size(760, 1000), Size(380, 800)]) {
    _landingTest('lays out every section at ${size.width.toInt()}px without overflow', (tester) async {
      await _open(tester, size);
      for (final text in [heroHeadlineMark, aisTitle, howTitle, featuresTitle, studentsTitle, closingTitle, footerMadeFor]) {
        expect(find.textContaining(text), findsWidgets, reason: text);
      }
      // Scroll the whole page so every entrance, chat and grid runs.
      await _bringToMiddle(tester, find.text(footerMadeFor));
      expect(tester.takeException(), isNull);
    });
  }

  _landingTest('section links fold into a menu below the wide breakpoint', (tester) async {
    await _open(tester, const Size(1440, 900));
    expect(_inNav('How it works'), findsOneWidget);
    expect(find.byTooltip('Open menu'), findsNothing);

    await _open(tester, const Size(900, 900));
    expect(_inNav('How it works'), findsNothing);
    expect(find.byTooltip('Open menu'), findsOneWidget);
  });

  _landingTest('a nav link scrolls to its section', (tester) async {
    await _open(tester, const Size(1440, 900));
    final scroll = tester.state<ScrollableState>(find.byType(Scrollable).first).position;
    expect(scroll.pixels, 0);
    await tester.tap(_inNav('How it works'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    final how = tester.getTopLeft(find.text(howTitle)).dy;
    expect(scroll.pixels, greaterThan(1000));
    expect(how, inInclusiveRange(LandingNav.heightFor(1440, stuck: true), 400));
  });

  _landingTest('the folded menu scrolls to a section too', (tester) async {
    await _open(tester, const Size(900, 900));
    await tester.tap(find.byTooltip('Open menu'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('For students').last);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    final top = tester.getTopLeft(find.text(studentsOverline.toUpperCase())).dy;
    expect(top, inInclusiveRange(0, 900));
  });

  _landingTest('Sign in goes to /sign-in', (tester) async {
    await _open(tester, const Size(1440, 900));
    await tester.tap(_inNav('Sign in'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('sign-in page'), findsOneWidget);
  });

  _landingTest('Get started goes to create an account', (tester) async {
    await _open(tester, const Size(1440, 900));
    await tester.tap(_inNav('Get started'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('create-account page'), findsOneWidget);
  });

  _landingTest('the language picker keeps the choice', (tester) async {
    await _open(tester, const Size(1440, 900));
    await tester.tap(_pressable('Language: English'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Marathi'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(_pressable('Language: Marathi'), findsOneWidget);
    expect(_inNav('मराठी'), findsOneWidget);
  });

  _landingTest('the switch shows Zuro to teachers and Pilo to students, never both', (tester) async {
    await _open(tester, const Size(1440, 900));
    await _bringToMiddle(tester, find.text("I'm a student"));
    expect(find.text(zuroTag), findsOneWidget);
    expect(find.text(piloTag), findsNothing);

    await tester.tap(find.text("I'm a student"));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(piloTag), findsOneWidget);
    expect(find.text(zuroTag), findsNothing);
    expect(find.text(piloChat.first.text), findsOneWidget);
    expect(find.text(zuroChat.first.text), findsNothing);
  });

  _landingTest('tapping an answer opens Pilo\'s reply', (tester) async {
    await _open(tester, const Size(1280, 800));
    final right = studentOptions.firstWhere((o) => o.correct);
    final wrong = studentOptions.firstWhere((o) => o.answer == '24 V');
    await _bringToMiddle(tester, find.text(right.answer));
    expect(find.text(piloReplyFor(right)), findsNothing);

    await tester.tap(find.text(wrong.answer));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text(piloReplyFor(wrong)), findsOneWidget);

    await tester.tap(find.text(right.answer));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text(piloReplyFor(right)), findsOneWidget);
  });

  _landingTest('builds with reduced motion and in the Evening theme', (tester) async {
    await _open(tester, const Size(1280, 800), reduced: true, evening: true);
    await _bringToMiddle(tester, find.text(footerMadeFor));
    expect(tester.takeException(), isNull);
  });

  _landingTest('a scripted chat plays once on the wireframe schedule', (tester) async {
    final playback = ChatPlayback(zuroChat);
    addTearDown(playback.dispose);
    playback.play(reduced: false);
    await tester.pump(const Duration(milliseconds: 200));
    expect(playback.visible, 1);
    await tester.pump(const Duration(milliseconds: 700));
    expect(playback.typingAt, 1);
    await tester.pump(const Duration(milliseconds: 900));
    expect((playback.visible, playback.typingAt), (2, null));
    await tester.pump(const Duration(seconds: 3));
    expect(playback.visible, zuroChat.length);
    playback.play(reduced: false); // a second play does nothing
    await tester.pump(const Duration(seconds: 1));
    expect(playback.visible, zuroChat.length);
  });
}
