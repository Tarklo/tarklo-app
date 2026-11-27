import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/features/auth/i18n/sign_in_strings.dart';
import 'package:tarklo/features/auth/state/auth_rules.dart';
import 'package:tarklo/repositories/api_exception.dart';

void main() {
  group('validation', () {
    test('email, phone, code and gmail', () {
      expect(isValidEmail(' meera@school.edu '), isTrue);
      expect(isValidEmail('meera@school'), isFalse);
      expect(isValidEmail('meera school.edu'), isFalse);
      expect(isValidPhone('98765 43210'), isTrue);
      expect(isValidPhone('98765'), isFalse);
      expect(isValidCode('012345'), isTrue);
      expect(isValidCode('01234'), isFalse);
      expect(isValidCode('01234a'), isFalse);
      expect(isGmail('a@Gmail.com'), isTrue);
      expect(isGmail('a@googlemail.com'), isTrue);
      expect(isGmail('a@school.edu'), isFalse);
    });

    test('sign in needs an email and any password', () {
      expect(validateEmailForm(create: false, name: '', email: 'x', password: ''), {SignInField.email: S.errEmail, SignInField.password: S.errPassIn});
      expect(validateEmailForm(create: false, name: '', email: 'a@b.co', password: 'short'), isEmpty);
    });

    test('a new account needs a name and 8 characters', () {
      expect(validateEmailForm(create: true, name: ' ', email: 'a@b.co', password: '1234567'), {SignInField.name: S.errName, SignInField.password: S.errPass});
      expect(validateEmailForm(create: true, name: 'Meera Iyer', email: 'a@b.co', password: '12345678'), isEmpty);
    });
  });

  group('auth bloc failures', () {
    test('wrong password lands under the password field', () {
      expect(authFailureFor('invalid email or password', SignInAction.signIn), (SignInField.password, S.errCredentials));
    });

    test('a Google account lands under the email field', () {
      expect(authFailureFor('this account uses Google sign-in', SignInAction.signIn), (SignInField.email, S.errGoogleAccount));
    });

    test('no answer from the server reads as offline', () {
      expect(authFailureFor('The connection errored: Connection refused', SignInAction.signIn), (SignInField.form, S.errOffline));
      expect(authFailureFor('The request connection took longer than 0:00:30', SignInAction.google), (SignInField.google, S.errOffline));
    });

    test('anything else is generic, or a Google line for Google', () {
      expect(authFailureFor('This exception was thrown because the response has a status code of 500', SignInAction.signIn), (SignInField.form, S.errGeneric));
      expect(authFailureFor('invalid Google ID token', SignInAction.google), (SignInField.google, S.errGoogle));
      expect(authFailureFor('invalid email or password', SignInAction.verified), (SignInField.sent, S.errCredentials));
    });
  });

  group('direct request failures', () {
    test('map status codes to lines', () {
      expect(messageForApiError(ApiException('The connection errored')), S.errOffline);
      expect(messageForApiError(ApiException('too many', statusCode: 429)), S.errTooSoon);
      expect(messageForApiError(ApiException('email already exists', statusCode: 400)), S.errEmailTaken);
      expect(messageForApiError(ApiException('email is required', statusCode: 400)), S.errEmail);
      expect(messageForApiError(ApiException('boom', statusCode: 500)), S.errGeneric);
      expect(messageForApiError(StateError('x')), S.errGeneric);
    });
  });

  group('countdown', () {
    test('rounds up and never goes below zero', () {
      final now = DateTime(2026, 11, 26, 10);
      expect(secondsLeft(now.add(const Duration(milliseconds: 29100)), now), 30);
      expect(secondsLeft(now.subtract(const Duration(seconds: 1)), now), 0);
      expect(secondsLeft(null, now), 0);
      expect(clock(27), '0:27');
      expect(clock(65), '1:05');
    });
  });
}
