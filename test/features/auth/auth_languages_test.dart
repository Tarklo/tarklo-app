import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/constants/app_constants.dart';
import 'package:tarklo/features/auth/state/auth_links.dart' show MapSignInMemory;
import 'package:tarklo/features/auth/state/auth_message.dart';
import 'package:tarklo/features/auth/state/sign_in_flow.dart';
import 'package:tarklo/i18n/app_language.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../folio/language_helpers.dart' show problemsIn;
import 'fakes.dart';
import 'sign_in_page_test.dart' show pinJudgeBanner, pumpApp, settle;

class _Memory implements LanguageStore {
  String? saved;

  @override
  String? read() => saved;

  @override
  void write(String code) => saved = code;
}

/// The parts of sign in the first pass left in English: the reset-password page and the judges'
/// banner, in Hindi, Marathi and Tamil.
void main() {
  late LanguageStore store;
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    store = AppLanguage.store;
    AppLanguage.store = _Memory();
    SignInFlow.session = SignInFlow(links: FakeAuthLinks(), memory: MapSignInMemory());
  });
  tearDown(() {
    AppLanguage.store = store;
    SignInFlow.session = null;
    AppConstants.judgeBannerOverride = null;
    LocaleSettings.setLocaleSync(AppLocale.en);
  });

  test('every reset message reads whole in every language', () {
    for (final lang in AppLocale.values) {
      for (final m in AuthMessage.values) {
        final text = m.of(lang.strings);
        expect(text, isNotEmpty, reason: '${lang.name} ${m.name}');
        expect(text, isNot(contains('{')), reason: '${lang.name} ${m.name}');
      }
    }
    expect(AuthMessage.errOffline.of(AppLocale.en.strings), 'Couldn’t reach Tarklo. Check your connection and try again.');
  });

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final (name, size) in [('desktop', const Size(1280, 900)), ('phone', const Size(390, 900))]) {
      testWidgets('reset password: choosing, the rule and a bad link in ${lang.name} on $name', (tester) async {
        configurePlurals();
        LocaleSettings.setLocaleSync(lang);
        final l = lang.strings.auth;
        final problems = await problemsIn(() async {
          await pumpApp(tester, location: '/reset-password?token=abc', size: size);
          expect(find.text(l.reset.chooseTitle), findsOneWidget);
          expect(find.text(l.reset.chooseSub), findsOneWidget);
          expect(find.text(l.reset.newPassword), findsOneWidget);
          expect(find.text(l.reset.confirmPassword), findsOneWidget);
          expect(find.text(l.reset.save), findsOneWidget);
          expect(find.text(l.form.back), findsOneWidget);
          expect(find.text('New password'), findsNothing);
          expect(find.text('Save new password'), findsNothing);
          // The language pill is on the page, showing this language.
          expect(find.text(lang.native), findsWidgets);

          // Too short: the rule is said again under the field, in the language.
          await tester.enterText(find.byType(TextField).first, 'short');
          await tester.tap(find.text(l.reset.save));
          await settle(tester);
          // The line under the title states the rule too, so the rule shows twice.
          expect(find.textContaining(l.errors.password), findsNWidgets(2));

          // Two different passwords.
          await tester.enterText(find.byType(TextField).first, 'long enough');
          await tester.enterText(find.byType(TextField).last, 'long enougH');
          await tester.tap(find.text(l.reset.save));
          await settle(tester);
          expect(find.text(l.reset.mismatch), findsOneWidget);
          await tester.pumpWidget(const SizedBox());
        });
        expect(problems, isEmpty);
      });

      testWidgets('reset password without a token says so in ${lang.name} on $name', (tester) async {
        configurePlurals();
        LocaleSettings.setLocaleSync(lang);
        final l = lang.strings.auth;
        final problems = await problemsIn(() async {
          await pumpApp(tester, location: '/reset-password', size: size);
          expect(find.text(l.reset.chooseTitle), findsOneWidget);
          expect(find.text(l.reset.badLinkSub), findsOneWidget);
          expect(find.text(l.reset.missingCode), findsOneWidget);
          expect(find.text(l.reset.requestLink), findsOneWidget);
          expect(find.text('Request a new link'), findsNothing);
          await tester.pumpWidget(const SizedBox());
        });
        expect(problems, isEmpty);
      });
    }

    testWidgets("the judges' banner speaks ${lang.name} when the sign-in screen does", (tester) async {
      configurePlurals();
      pinJudgeBanner(true);
      final l = lang.strings.auth;
      await pumpApp(tester, size: const Size(1280, 1000));
      expect(find.text('Welcome, judges'), findsOneWidget);
      SignInFlow.session.setLang(lang);
      await settle(tester);
      expect(find.text(l.judges.welcome), findsOneWidget);
      expect(find.text(l.judges.body), findsOneWidget);
      expect(find.text(l.judges.asMeera), findsOneWidget);
      expect(find.text(l.judges.asAarav), findsOneWidget);
      expect(find.text(l.judges.note), findsOneWidget);
      expect(find.text('Welcome, judges'), findsNothing);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('the English reset page reads as it always did', (tester) async {
    await pumpApp(tester, location: '/reset-password?token=abc');
    final en = AppLocale.en.strings.auth.reset;
    expect(en.chooseTitle, 'Choose a new password');
    expect(en.chooseSub, 'Use at least 8 characters. You’ll sign in with it next time.');
    expect(en.badLinkSub, 'Reset links work once, for 1 hour.');
    expect(en.missingCode, 'This reset link is missing its code. Ask for a new link and open it from the email.');
    expect(find.text('New password'), findsOneWidget);
    expect(find.text('Confirm password'), findsOneWidget);
    expect(find.text('Back to sign in'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });
}
