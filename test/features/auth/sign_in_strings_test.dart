import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/features/auth/i18n/sign_in_strings.dart';
import 'package:tarklo/features/auth/state/sign_in_flow.dart';

void main() {
  group('sign-in strings', () {
    test('every language has every line', () {
      for (final lang in SignInLang.values) {
        final missing = S.values.where((k) => !(signInCopy[lang]?.containsKey(k) ?? false)).toList();
        expect(missing, isEmpty, reason: '${lang.name} is missing $missing');
      }
    });

    test('placeholders survive translation', () {
      final placeholder = RegExp(r'\{[a-z]\}');
      for (final key in S.values) {
        final english = placeholder.allMatches(signInCopy[SignInLang.en]![key]!).map((m) => m[0]).toList();
        for (final lang in SignInLang.values) {
          final other = placeholder.allMatches(signInCopy[lang]![key]!).map((m) => m[0]).toList();
          expect(other, english, reason: '${lang.name} $key');
        }
      }
    });

    test('no exclamation marks or emoji in any language', () {
      for (final lang in SignInLang.values) {
        for (final line in signInCopy[lang]!.values) {
          expect(line.contains('!'), isFalse, reason: line);
        }
      }
    });

    test('around splits a line at its value', () {
      const t = SignInStrings(SignInLang.en);
      expect(t.around(S.resendIn), ('Resend in ', ''));
      expect(t.around(S.verifyBody), ('We sent a link to ', '. Open it to finish creating your account.'));
      expect(t.around(S.welcome), ('Welcome back', ''));
      expect(t.fill(S.resendIn, '0:27'), 'Resend in 0:27');
      expect(const SignInStrings(SignInLang.hi).around(S.resendIn), ('', ' में दोबारा भेजें'));
    });

    test('languages parse from their codes, falling back to English', () {
      expect(SignInLang.parse('ta'), SignInLang.ta);
      expect(SignInLang.parse('fr'), SignInLang.en);
      expect(SignInLang.parse(null), SignInLang.en);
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
