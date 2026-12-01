// Pure rules for the sign-in screen: what counts as a valid field, and which inline
// message a failure from the server becomes.

import 'package:tarklo/repositories/api_exception.dart';

import 'auth_message.dart';

/// Where an inline error sits.
enum SignInField {
  name,
  email,
  password,
  phone,
  code,

  /// Under Continue with Google.
  google,

  /// Under the email form's primary button (connection and server trouble).
  form,

  /// The email field on the Forgot password step.
  forgotEmail,

  /// Under the links on Check your inbox and Reset link sent.
  sent,
}

/// What the person asked for. Drives busy and success states and where a failure lands.
enum SignInAction { signIn, create, google, verified, sendLink, resendEmail, resendReset, sendCode, verifyCode, resendCode }

/// The server's password rule (register and reset-password).
const int minPasswordLength = 8;

final RegExp _email = RegExp(r'^\S+@\S+\.\S+$');

bool isValidEmail(String value) => _email.hasMatch(value.trim());

String digitsOf(String value) => value.replaceAll(RegExp(r'\D'), '');

bool isValidPhone(String value) => digitsOf(value).length == 10;

bool isValidCode(String value) => RegExp(r'^\d{6}$').hasMatch(value);

bool isGmail(String email) => RegExp(r'@(gmail|googlemail)\.com$', caseSensitive: false).hasMatch(email.trim());

/// Field errors for the email form. Sign in only needs a password; a new account needs a
/// name and a password the server will accept.
Map<SignInField, AuthMessage> validateEmailForm({required bool create, required String name, required String email, required String password}) => {
  if (create && name.trim().isEmpty) SignInField.name: AuthMessage.errName,
  if (!isValidEmail(email)) SignInField.email: AuthMessage.errEmail,
  if (create && password.length < minPasswordLength) SignInField.password: AuthMessage.errPass,
  if (!create && password.isEmpty) SignInField.password: AuthMessage.errPassIn,
};

bool _offline(String lower) =>
    lower.contains('connection') ||
    lower.contains('couldn\'t reach') || // i18n-ignore
    lower.contains('took longer') || // i18n-ignore
    lower.contains('timed out') || // i18n-ignore
    lower.contains('timeout') ||
    lower.contains('xmlhttprequest') ||
    lower.contains('socket') ||
    lower.contains('network');

// What the server's error text says for these two. They are matched, never shown.
const _wireBadCredentials = 'invalid email or password'; // i18n-ignore
const _wireGoogleAccount = 'uses google sign-in'; // i18n-ignore

/// Maps an [AuthFailure] message from the auth bloc (the server's `error` text for 4xx, or
/// Dio's own text when the request never got an answer) to an inline error.
(SignInField, AuthMessage) authFailureFor(String raw, SignInAction action) {
  final lower = raw.toLowerCase();
  final AuthMessage message;
  if (lower.contains(_wireBadCredentials)) {
    message = AuthMessage.errCredentials;
  } else if (lower.contains(_wireGoogleAccount)) {
    message = AuthMessage.errGoogleAccount;
  } else if (_offline(lower)) {
    message = AuthMessage.errOffline;
  } else if (action == SignInAction.google) {
    message = AuthMessage.errGoogle;
  } else {
    message = AuthMessage.errGeneric;
  }
  final field = switch (action) {
    SignInAction.google => SignInField.google,
    SignInAction.verified => SignInField.sent,
    _ => switch (message) {
      AuthMessage.errCredentials => SignInField.password,
      AuthMessage.errGoogleAccount => SignInField.email,
      _ => SignInField.form,
    },
  };
  return (field, message);
}

/// Maps a failed request made directly (register, forgot password, resend) to a message.
AuthMessage messageForApiError(Object error) {
  if (error is! ApiException) return AuthMessage.errGeneric;
  if (error.statusCode == null) return AuthMessage.errOffline;
  if (error.statusCode == 429) return AuthMessage.errTooSoon;
  final lower = error.message.toLowerCase();
  if (lower.contains('email already exists')) return AuthMessage.errEmailTaken; // i18n-ignore
  if (error.statusCode == 400 && lower.contains('email')) return AuthMessage.errEmail;
  return AuthMessage.errGeneric;
}

/// Seconds left on a resend countdown, rounded up, never negative.
int secondsLeft(DateTime? until, DateTime now) {
  if (until == null) return 0;
  final ms = until.difference(now).inMilliseconds;
  return ms <= 0 ? 0 : (ms / 1000).ceil();
}

/// "0:27" for a countdown, "1:05" past a minute.
String clock(int seconds) => '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}'; // i18n-ignore
