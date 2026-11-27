import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import '../i18n/sign_in_strings.dart';
import '../state/auth_rules.dart';
import '../state/sign_in_flow.dart';
import 'auth_bits.dart';
import 'card_scope.dart';
import 'sign_in_views.dart';

/// "We sent a link to you@school.edu …" with the address in mono.
class SentNote extends StatelessWidget {
  const SentNote({super.key, required this.c, required this.line, required this.address});

  final CardScope c;
  final S line;
  final String address;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final (before, after) = c.t.around(line);
    final base = c.script(TkType.sans(fontSize: 15, color: tk.inkMuted).copyWith(height: 22 / 15));
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Swap(
        id: '${c.s.lang.name}$address$line',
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
      c.t[S.spam],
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
        SentNote(c: c, line: S.verifyBody, address: s.sentTo),
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: WaitLine(
            child: SwapText(t[S.waiting], style: c.script(TkType.sans(fontSize: 14, color: context.tk.inkMuted))),
          ),
        ),
        BigButton(
          label: t[S.verified],
          onPressed: c.actions.verified,
          busy: s.busy == SignInAction.verified,
          busyLabel: t[S.busyVerify],
          success: s.done == SignInAction.verified,
          successLabel: t[S.doneMsg],
        ),
        if (isGmail(s.sentTo)) ...[
          const SizedBox(height: 10),
          BigButton(label: t[S.openGmail], icon: LucideIcons.externalLink, variant: TkButtonVariant.outline, onPressed: c.actions.openGmail),
        ],
        _SpamHint(c: c),
        LinkRow(
          children: [
            CountdownLink(
              label: t[S.resendEmail],
              waitingLabel: t.around(S.resendIn),
              secondsLeft: () => flow.secondsLeftFor(Resend.verify),
              onPressed: s.busy == null ? flow.resendVerification : null,
              script: c.script,
            ),
            AuthLink(label: t[S.otherEmail], onPressed: flow.useOtherEmail, script: c.script),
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
        FieldLabel(t[S.email], script: c.script),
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
        BigButton(label: t[S.sendLink], onPressed: flow.sendResetLink, busy: s.busy == SignInAction.sendLink, busyLabel: t[S.busySend]),
        LinkRow(
          children: [AuthLink(label: t[S.back], onPressed: flow.backToSignIn, script: c.script)],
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
        SentNote(c: c, line: S.resetBody, address: s.sentTo),
        if (isGmail(s.sentTo)) BigButton(label: t[S.openGmail], icon: LucideIcons.externalLink, variant: TkButtonVariant.outline, onPressed: c.actions.openGmail),
        _SpamHint(c: c),
        LinkRow(
          children: [
            CountdownLink(
              label: t[S.resendEmail],
              waitingLabel: t.around(S.resendIn),
              secondsLeft: () => flow.secondsLeftFor(Resend.reset),
              onPressed: s.busy == null ? flow.resendReset : null,
              script: c.script,
            ),
            AuthLink(label: t[S.back], onPressed: flow.backToSignIn, script: c.script),
          ],
        ),
        InlineError(message: c.error(SignInField.sent), tick: s.errors[SignInField.sent]?.tick, center: true),
      ],
    );
  }
}
