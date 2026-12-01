import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import 'package:tarklo/i18n/app_locale.dart';
import '../state/auth_rules.dart';
import '../state/sign_in_flow.dart';
import 'auth_bits.dart';
import 'card_scope.dart';
import 'sign_in_views.dart';

/// "We sent a link to you@school.edu …" with the address in mono.
class SentNote extends StatelessWidget {
  const SentNote({super.key, required this.c, required this.line, required this.address});

  final CardScope c;
  final String Function(Translations t, String address) line;
  final String address;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final (before, after) = around((v) => line(c.t, v));
    final base = c.script(TkType.sans(fontSize: 15, color: tk.inkMuted).copyWith(height: 22 / 15));
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Swap(
        id: '${c.s.lang.name}$address${line(c.t, '')}',
        child: Text.rich(
          TextSpan(
            style: base,
            children: [
              TextSpan(text: before),
              TextSpan(
                text: address,
                style: TkType.mono(fontSize: 15, color: tk.ink),
              ),
              TextSpan(text: after),
            ],
          ),
        ),
      ),
    );
  }
}

class _SpamHint extends StatelessWidget {
  const _SpamHint({required this.c});

  final CardScope c;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 14),
    child: SwapText(
      c.t.auth.verifyEmail.spam,
      textAlign: TextAlign.center,
      style: c.script(TkType.sans(fontSize: 13, color: context.tk.inkMuted).copyWith(height: 20 / 13)),
    ),
  );
}

/// Check your inbox (/sign-in/verify-email): the address, a waiting line, I've verified,
/// Open Gmail for Gmail addresses, resend with a countdown, use a different email.
class VerifyView extends StatelessWidget {
  const VerifyView({super.key, required this.c});

  final CardScope c;

  @override
  Widget build(BuildContext context) {
    final s = c.s;
    final t = c.t;
    final flow = c.flow;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Align(
          alignment: AlignmentDirectional.centerStart,
          child: HeroIcon(icon: LucideIcons.mailCheck),
        ),
        SentNote(
          c: c,
          line: (t, v) => t.auth.verifyEmail.body(email: v),
          address: s.sentTo,
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: WaitLine(
            child: SwapText(t.auth.verifyEmail.waiting, style: c.script(TkType.sans(fontSize: 14, color: context.tk.inkMuted))),
          ),
        ),
        BigButton(
          label: t.auth.verifyEmail.verified,
          onPressed: c.actions.verified,
          busy: s.busy == SignInAction.verified,
          busyLabel: t.auth.form.busy.verify,
          success: s.done == SignInAction.verified,
          successLabel: t.auth.form.done,
        ),
        if (isGmail(s.sentTo)) ...[
          const SizedBox(height: 10),
          BigButton(label: t.auth.verifyEmail.openGmail, icon: LucideIcons.externalLink, variant: TkButtonVariant.outline, onPressed: c.actions.openGmail),
        ],
        _SpamHint(c: c),
        LinkRow(
          children: [
            CountdownLink(
              label: t.auth.verifyEmail.resend,
              waitingLabel: around((v) => t.auth.verifyEmail.resendIn(time: v)),
              secondsLeft: () => flow.secondsLeftFor(Resend.verify),
              onPressed: s.busy == null ? flow.resendVerification : null,
              script: c.script,
            ),
            AuthLink(label: t.auth.verifyEmail.otherEmail, onPressed: flow.useOtherEmail, script: c.script),
          ],
        ),
        InlineError(message: c.error(SignInField.sent), tick: s.errors[SignInField.sent]?.tick, center: true),
      ],
    );
  }
}

/// Forgot password (/sign-in/forgot-password): the address, then Send reset link.
class ForgotView extends StatelessWidget {
  const ForgotView({super.key, required this.c});

  final CardScope c;

  @override
  Widget build(BuildContext context) {
    final s = c.s;
    final t = c.t;
    final flow = c.flow;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FieldLabel(t.auth.form.email, script: c.script),
        TkTextField(
          controller: flow.forgotEmail,
          icon: LucideIcons.mail,
          hint: 'you@school.edu',
          error: c.error(SignInField.forgotEmail),
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.send,
          autofocus: s.focus == SignInField.forgotEmail,
          onChanged: (_) => flow.clearError(SignInField.forgotEmail),
          onSubmitted: (_) => flow.sendResetLink(),
        ),
        const SizedBox(height: 16),
        BigButton(label: t.auth.forgot.sendLink, onPressed: flow.sendResetLink, busy: s.busy == SignInAction.sendLink, busyLabel: t.auth.form.busy.send),
        LinkRow(
          children: [AuthLink(label: t.auth.form.back, onPressed: flow.backToSignIn, script: c.script)],
        ),
      ],
    );
  }
}

/// Reset link sent (/sign-in/reset-sent): the address, Open Gmail, resend with a countdown,
/// back to sign in.
class ResetSentView extends StatelessWidget {
  const ResetSentView({super.key, required this.c});

  final CardScope c;

  @override
  Widget build(BuildContext context) {
    final s = c.s;
    final t = c.t;
    final flow = c.flow;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Align(
          alignment: AlignmentDirectional.centerStart,
          child: HeroIcon(icon: LucideIcons.keyRound),
        ),
        SentNote(
          c: c,
          line: (t, v) => t.auth.forgot.sentBody(email: v),
          address: s.sentTo,
        ),
        if (isGmail(s.sentTo)) BigButton(label: t.auth.verifyEmail.openGmail, icon: LucideIcons.externalLink, variant: TkButtonVariant.outline, onPressed: c.actions.openGmail),
        _SpamHint(c: c),
        LinkRow(
          children: [
            CountdownLink(
              label: t.auth.verifyEmail.resend,
              waitingLabel: around((v) => t.auth.verifyEmail.resendIn(time: v)),
              secondsLeft: () => flow.secondsLeftFor(Resend.reset),
              onPressed: s.busy == null ? flow.resendReset : null,
              script: c.script,
            ),
            AuthLink(label: t.auth.form.back, onPressed: flow.backToSignIn, script: c.script),
          ],
        ),
        InlineError(message: c.error(SignInField.sent), tick: s.errors[SignInField.sent]?.tick, center: true),
      ],
    );
  }
}
