import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/features/auth/state/auth_message.dart';
import 'package:tarklo/features/auth/state/sign_in_flow.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../i18n/json_lines.dart';

void main() {
  group('sign-in strings', () {
    test('every language has every line', () {
      final english = jsonLines('en', 'auth');
      for (final lang in AppLocale.values) {
        final missing = english.keys.where((k) => !jsonLines(lang.languageCode, 'auth').containsKey(k)).toList();
        expect(missing, isEmpty, reason: '${lang.name} is missing $missing');
      }
    });

    test('placeholders survive translation', () {
      final placeholder = RegExp(r'\{[a-zA-Z]+\}');
      final english = jsonLines('en', 'auth');
      for (final lang in AppLocale.values) {
        final other = jsonLines(lang.languageCode, 'auth');
        for (final key in english.keys) {
          expect(placeholder.allMatches(other[key]!).map((m) => m[0]).toSet(), placeholder.allMatches(english[key]!).map((m) => m[0]).toSet(), reason: '${lang.name} $key');
        }
      }
    });

    test('no exclamation marks in any language', () {
      for (final lang in AppLocale.values) {
        for (final e in jsonLines(lang.languageCode, 'auth').entries) {
          expect(e.value.contains('!'), isFalse, reason: '${lang.name} ${e.key}: ${e.value}');
        }
      }
    });

    test('around splits a line at its value', () {
      final en = AppLocale.en.strings;
      expect(around((v) => en.auth.verifyEmail.resendIn(time: v)), ('Resend in ', ''));
      expect(around((v) => en.auth.verifyEmail.body(email: v)), ('We sent a link to ', '. Open it to finish creating your account.'));
      expect(around((_) => en.auth.form.welcome), ('Welcome back', ''));
      expect(en.auth.verifyEmail.resendIn(time: '0:27'), 'Resend in 0:27');
      expect(around((v) => AppLocale.hi.strings.auth.verifyEmail.resendIn(time: v)), ('', ' में दोबारा भेजें'));
    });

    test('every message resolves in every language', () {
      for (final lang in AppLocale.values) {
        for (final m in AuthMessage.values) {
          expect(m.of(lang.strings), isNotEmpty, reason: '${lang.name} ${m.name}');
        }
      }
    });

    test('languages parse from their codes, falling back to English', () {
      expect(appLocaleFrom('ta'), AppLocale.ta);
      expect(appLocaleFrom('fr'), AppLocale.en);
      expect(appLocaleFrom(null), AppLocale.en);
    });
  });

  group('steps', () {
    test('slugs map to routes and unknown ones show sign in', () {
      expect(SignInStep.parse('verify-email'), SignInStep.verifyEmail);
      expect(SignInStep.parse('nope'), SignInStep.signIn);
      expect(SignInStep.signIn.path, '/sign-in');
      expect(SignInStep.phoneCode.path, '/sign-in/phone-code');
      expect(SignInStep.values.map((s) => s.slug), ['sign-in', 'create-account', 'verify-email', 'forgot-password', 'reset-sent', 'phone-code']);
    });
  });
}
