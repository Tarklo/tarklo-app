import 'package:material_ui/material_ui.dart';

import '../i18n/sign_in_strings.dart';
import '../state/sign_in_flow.dart';

/// What the page does that needs its context (the auth bloc, the router, url_launcher).
class SignInActions {
  const SignInActions({required this.submitEmail, required this.verified, required this.startGoogle, required this.openGmail, required this.signInAs});

  final VoidCallback submitEmail;
  final VoidCallback verified;
  final VoidCallback startGoogle;
  final VoidCallback openGmail;

  /// Sign in to a seeded demo account: email, password.
  final void Function(String email, String password) signInAs;
}

/// Everything a step view needs, in one value.
class CardScope {
  const CardScope({required this.s, required this.flow, required this.actions});

  final SignInFlowState s;
  final SignInFlow flow;
  final SignInActions actions;

  SignInStrings get t => s.t;

  TextStyle script(TextStyle style) => t.script(style);

  /// The translated error for [f]. A zero-width space alternates with each new failure so
  /// the kit's field shakes again even when the message is the same.
  String? error(SignInField f) {
    final e = s.errors[f];
    if (e == null) return null;
    return t[e.message] + (e.tick.isOdd ? '​' : '');
  }
}
