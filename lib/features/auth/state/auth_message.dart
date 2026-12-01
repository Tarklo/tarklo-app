import 'package:tarklo/i18n/app_locale.dart';

/// A line the sign-in screen can show in a field or a toast. State keeps the message, not its
/// text, so the line is written in whichever language is showing when it is drawn, and
/// changing language redraws it.
enum AuthMessage {
  errName,
  errEmail,
  errPass,
  errPassIn,
  errPhone,
  errCode,
  errCredentials,
  errGoogleAccount,
  errEmailTaken,
  errGoogle,
  errOffline,
  errGeneric,
  errTooSoon,
  errMismatch,
  errResetExpired,
  errResetFailed,
  toastEmail,
  toastCode;

  String of(Translations t) => switch (this) {
    errName => t.auth.errors.name,
    errEmail => t.auth.errors.email,
    errPass => t.auth.errors.password,
    errPassIn => t.auth.errors.passwordSignIn,
    errPhone => t.auth.errors.phone,
    errCode => t.auth.errors.code,
    errCredentials => t.auth.errors.credentials,
    errGoogleAccount => t.auth.errors.googleAccount,
    errEmailTaken => t.auth.errors.emailTaken,
    errGoogle => t.auth.errors.google,
    errOffline => t.auth.errors.offline,
    errGeneric => t.auth.errors.generic,
    errTooSoon => t.auth.errors.tooSoon,
    errMismatch => t.auth.reset.mismatch,
    errResetExpired => t.auth.reset.expired,
    errResetFailed => t.auth.reset.failed,
    toastEmail => t.auth.toast.emailResent,
    toastCode => t.auth.toast.codeResent,
  };
}
