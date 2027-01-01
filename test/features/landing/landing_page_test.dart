import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/landing/landing_content.dart';
import 'package:tarklo/features/landing/landing_page.dart';
import 'package:tarklo/features/landing/widgets/landing_nav.dart';
import 'package:tarklo/features/landing/widgets/scripted_chat.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../folio/language_helpers.dart' show problemsIn;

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
  return TranslationProvider(
    child: Builder(
      builder: (context) => MaterialApp.router(
        theme: TarkloTheme.day,
        darkTheme: TarkloTheme.evening,
        themeMode: evening ? ThemeMode.dark : ThemeMode.light,
        locale: TranslationProvider.of(context).flutterLocale,
        supportedLocales: AppLocaleUtils.supportedLocales,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: reduced),
          child: child!,
        ),
      ),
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

final _en = AppLocale.en.strings.landing;

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUp(() => LocaleSettings.setLocaleSync(AppLocale.en));

  for (final size in const [Size(1440, 900), Size(1280, 800), Size(1000, 900), Size(760, 1000), Size(380, 800)]) {
    _landingTest('lays out every section at ${size.width.toInt()}px without overflow', (tester) async {
      await _open(tester, size);
      for (final text in [_en.hero.headlineMark, _en.ais.title, _en.how.title, _en.features.title, _en.students.title, _en.closing.title, _en.footer.madeFor]) {
        expect(find.textContaining(text), findsWidgets, reason: text);
      }
      // Scroll the whole page so every entrance, chat and grid runs.
      await _bringToMiddle(tester, find.text(_en.footer.madeFor));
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
    final how = tester.getTopLeft(find.text(_en.how.title)).dy;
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
    final top = tester.getTopLeft(find.text(_en.students.overline.toUpperCase())).dy;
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

  _landingTest('the language picker translates the page and keeps the choice', (tester) async {
    await _open(tester, const Size(1440, 900));
    final mr = AppLocale.mr.strings.landing;
    expect(find.textContaining(mr.hero.headlineMark), findsNothing);
    await tester.tap(_pressable('Language: English'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Marathi'));
    await tester.pump(const Duration(milliseconds: 600));
    // The picker, the nav links and the hero are now Marathi.
    expect(_pressable('भाषा: मराठी'), findsOneWidget);
    expect(_inNav('मराठी'), findsOneWidget);
    expect(_inNav(mr.nav.sections.how), findsOneWidget);
    expect(find.textContaining(mr.hero.headlineMark), findsWidgets);
    expect(LocaleSettings.currentLocale, AppLocale.mr);
    // And back.
    await tester.tap(_pressable('भाषा: मराठी'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('English').last);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.textContaining(_en.hero.headlineMark), findsWidgets);
    expect(LocaleSettings.currentLocale, AppLocale.en);
  });

  _landingTest('the switch shows Folio to teachers and Doodle to students, never both', (tester) async {
    await _open(tester, const Size(1440, 900));
    await _bringToMiddle(tester, find.text(_en.audience.student));
    expect(find.text(_en.ais.folioTag), findsOneWidget);
    expect(find.text(_en.ais.doodleTag), findsNothing);

    await tester.tap(find.text(_en.audience.student));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(_en.ais.doodleTag), findsOneWidget);
    expect(find.text(_en.ais.folioTag), findsNothing);
    expect(find.text(doodleChat.first.text), findsOneWidget);
    expect(find.text(folioChat.first.text), findsNothing);
  });

  _landingTest('tapping an answer opens Doodle\'s reply', (tester) async {
    await _open(tester, const Size(1280, 800));
    final right = studentOptions.firstWhere((o) => o.correct);
    final wrong = studentOptions.firstWhere((o) => o.answer == '24 V');
    await _bringToMiddle(tester, find.text(right.answer));
    expect(find.text(doodleReplyFor(right)), findsNothing);

    await tester.tap(find.text(wrong.answer));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text(doodleReplyFor(wrong)), findsOneWidget);

    await tester.tap(find.text(right.answer));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text(doodleReplyFor(right)), findsOneWidget);
  });

  _landingTest('builds with reduced motion and in the Evening theme', (tester) async {
    await _open(tester, const Size(1280, 800), reduced: true, evening: true);
    await _bringToMiddle(tester, find.text(_en.footer.madeFor));
    expect(tester.takeException(), isNull);
  });

  _landingTest('a scripted chat plays once on the wireframe schedule', (tester) async {
    final playback = ChatPlayback(() => folioChat);
    addTearDown(playback.dispose);
    playback.play(reduced: false);
    await tester.pump(const Duration(milliseconds: 200));
    expect(playback.visible, 1);
    await tester.pump(const Duration(milliseconds: 700));
    expect(playback.typingAt, 1);
    await tester.pump(const Duration(milliseconds: 900));
    expect((playback.visible, playback.typingAt), (2, null));
    await tester.pump(const Duration(seconds: 3));
    expect(playback.visible, folioChat.length);
    playback.play(reduced: false); // a second play does nothing
    await tester.pump(const Duration(seconds: 1));
    expect(playback.visible, folioChat.length);
  });

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final size in const [Size(1440, 900), Size(380, 800)]) {
      _landingTest('the demo, the chats and the feature blocks are in ${lang.name} at ${size.width.toInt()}px', (tester) async {
        configurePlurals();
        LocaleSettings.setLocaleSync(lang);
        addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
        final l = lang.strings.landing;
        final problems = await problemsIn(() async {
          await _open(tester, size);
          expect(find.textContaining(l.hero.headlineMark), findsWidgets);
          // The hero desk: its progress pill and Folio's offer, with the sheet's question around the values.
          expect(find.text(l.desk.progress.title), findsOneWidget);
          expect(find.text(l.desk.folio.line), findsOneWidget);
          expect(find.text(l.desk.folio.chips.first), findsOneWidget);
          expect(find.text(l.desk.doodle.line), findsOneWidget);
          expect(find.text('Keep all'), findsNothing);

          // Folio's chat (teachers), then Doodle's (students).
          await _bringToMiddle(tester, find.text(l.audience.student));
          expect(find.text(l.audience.teacher), findsOneWidget);
          expect(find.text(l.chats.folio.ask), findsOneWidget);
          expect(find.text(l.chats.folio.context), findsOneWidget);
          await tester.tap(find.text(l.audience.student));
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
          expect(find.text(l.chats.doodle.stuck), findsOneWidget);
          expect(find.text(l.chats.doodle.values), findsOneWidget);
          expect(find.text(l.chats.folio.ask), findsNothing);

          // The feature blocks.
          await _bringToMiddle(tester, find.text(l.bento.banks.title));
          expect(find.text(l.bento.banks.body), findsOneWidget);
          expect(find.textContaining(l.bento.banks.tags.first, findRichText: true), findsWidgets);
          expect(find.text(l.bento.variants.title), findsOneWidget);
          expect(find.text(l.bento.variants.resistance), findsOneWidget);
          expect(find.text(l.bento.marking.title), findsOneWidget);
          expect(find.text(l.bento.reports.title), findsOneWidget);
          expect(find.textContaining(l.bento.plans.topics.first, findRichText: true), findsWidgets);

          // The student question and Doodle's reply to a tapped answer.
          await _bringToMiddle(tester, find.text(studentOptions.first.answer));
          expect(find.text(l.studentDemo.place), findsOneWidget);
          await tester.tap(find.text(studentOptions.first.answer));
          await tester.pump(const Duration(milliseconds: 600));
          expect(find.text(l.studentDemo.reply.close), findsOneWidget);
          await tester.tap(find.text(studentOptions[1].answer));
          await tester.pump(const Duration(milliseconds: 600));
          expect(find.text(l.studentDemo.reply.right), findsOneWidget);

          await _bringToMiddle(tester, find.text(l.footer.madeFor));
        });
        expect(problems, isEmpty);
      });
    }
  }
}
