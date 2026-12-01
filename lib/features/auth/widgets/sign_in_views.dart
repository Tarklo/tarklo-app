import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import 'package:tarklo/i18n/app_locale.dart';
import '../state/sign_in_flow.dart';
import 'auth_bits.dart';
import 'card_scope.dart';
import 'otp_boxes.dart';

/// Email and password, with the name field opening on Create account and Forgot password
/// leaving.
class EmailView extends StatelessWidget {
  const EmailView({super.key, required this.c});

  final CardScope c;

  @override
  Widget build(BuildContext context) {
    final s = c.s;
    final t = c.t;
    final flow = c.flow;
    final create = s.create;
    final busy = s.busy == SignInAction.signIn || s.busy == SignInAction.create;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Collapse(
          open: create,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FieldLabel(t.auth.form.name, script: c.script),
                TkTextField(
                  controller: flow.name,
                  icon: LucideIcons.userRound,
                  hint: 'Meera Iyer', // i18n-ignore
                  error: c.error(SignInField.name),
                  keyboardType: TextInputType.name,
                  textInputAction: TextInputAction.next,
                  onChanged: (_) => flow.clearError(SignInField.name),
                ),
              ],
            ),
          ),
        ),
        FieldLabel(t.auth.form.email, script: c.script),
        TkTextField(
          controller: flow.email,
          icon: LucideIcons.mail,
          hint: 'you@school.edu',
          error: c.error(SignInField.email),
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofocus: s.focus == SignInField.email,
          onChanged: (_) => flow.clearError(SignInField.email),
        ),
        const SizedBox(height: 16),
        FieldLabel(t.auth.form.password, script: c.script),
        TkTextField(
          controller: flow.password,
          icon: LucideIcons.lockKeyhole,
          hint: '••••••••',
          error: c.error(SignInField.password),
          obscureText: !s.peek,
          keyboardType: TextInputType.visiblePassword,
          textInputAction: TextInputAction.done,
          autofocus: s.focus == SignInField.password,
          onChanged: (_) => flow.clearError(SignInField.password),
          onSubmitted: (_) => c.actions.submitEmail(),
          suffix: PeekButton(shown: s.peek, onPressed: flow.togglePeek, label: (s.peek ? t.auth.a11y.hidePassword : t.auth.a11y.showPassword)),
        ),
        Collapse(
          open: !create,
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: AuthLink(label: t.auth.form.forgot, onPressed: flow.openForgot, script: c.script),
            ),
          ),
        ),
        const SizedBox(height: 18),
        BigButton(
          label: (create ? t.auth.form.create : t.auth.form.signIn),
          onPressed: c.actions.submitEmail,
          busy: busy,
          busyLabel: (create ? t.auth.form.busy.create : t.auth.form.busy.signIn),
          success: s.done == SignInAction.signIn,
          successLabel: t.auth.form.done,
        ),
        InlineError(message: c.error(SignInField.form), tick: s.errors[SignInField.form]?.tick),
      ],
    );
  }
}

/// The phone number with its country code. Phone sign-in isn't wired yet, so the notice
/// says so plainly and Send code only checks the number.
class PhoneView extends StatelessWidget {
  const PhoneView({super.key, required this.c});

  final CardScope c;

  @override
  Widget build(BuildContext context) {
    final s = c.s;
    final t = c.t;
    final flow = c.flow;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FieldLabel(t.auth.form.phone, script: c.script),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CountryCode(code: s.country, label: t.auth.a11y.countryCode, onChanged: flow.setCountry),
            const SizedBox(width: 8),
            Expanded(
              child: TkTextField(
                controller: flow.phone,
                icon: LucideIcons.phone,
                hint: '98765 43210',
                mono: true,
                error: c.error(SignInField.phone),
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
                autofocus: s.focus == SignInField.phone,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9 ]')), LengthLimitingTextInputFormatter(14)],
                onChanged: (_) => flow.clearError(SignInField.phone),
                onSubmitted: (_) => flow.sendCode(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        BigButton(label: t.auth.form.sendCode, onPressed: flow.sendCode),
        const SizedBox(height: 14),
        NoticeLine(
          text: t.auth.errors.phoneUnavailable,
          tick: s.noticeTick,
          style: c.script(TkType.sans(fontSize: 14, color: context.tk.ink).copyWith(height: 20 / 14)),
        ),
      ],
    );
  }
}

class _CountryCode extends StatelessWidget {
  const _CountryCode({required this.code, required this.label, required this.onChanged});

  static const _codes = [('IN', '+91'), ('AU', '+61')];

  final String code;
  final String label;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final current = _codes.firstWhere((c) => c.$2 == code, orElse: () => _codes.first);
    return TkMenu(
      alignRight: false,
      width: 160,
      items: [for (final c in _codes) TkMenuItem(label: '${c.$1} ${c.$2}', checked: c.$2 == code, onTap: () => onChanged(c.$2))],
      builder: (context, open, isOpen) => TkPressable(
        onTap: open,
        semanticLabel: '$label: ${current.$1} ${current.$2}',
        pressScale: .98,
        focusRadius: 14,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: s.hovered || isOpen ? tk.paperSunk : tk.paperRaised,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: isOpen ? tk.cobalt : tk.ruleStrong, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${current.$1} ${current.$2}', style: TkType.mono(fontSize: 15, color: tk.ink)),
              const SizedBox(width: 6),
              AnimatedRotation(
                turns: isOpen ? .5 : 0,
                duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                child: Icon(LucideIcons.chevronDown, size: 16, color: tk.inkMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The 6-box code step. No code is ever sent (phone sign-in isn't available yet), so the
/// note says that instead of "Enter the code we sent", and verify and resend answer with it.
class CodeView extends StatelessWidget {
  const CodeView({super.key, required this.c});

  final CardScope c;

  @override
  Widget build(BuildContext context) {
    final s = c.s;
    final t = c.t;
    final flow = c.flow;
    final codeError = s.errors[SignInField.code];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NoticeLine(
          text: t.auth.errors.phoneUnavailable,
          tick: s.noticeTick,
          style: c.script(TkType.sans(fontSize: 14, color: context.tk.ink).copyWith(height: 20 / 14)),
        ),
        const SizedBox(height: 16),
        OtpBoxes(
          controller: flow.code,
          label: t.auth.a11y.codeLabel,
          autofocus: true,
          bad: codeError != null,
          errorTick: codeError?.tick,
          onChanged: (_) => flow.clearError(SignInField.code),
          onCompleted: flow.submitCode,
        ),
        InlineError(message: c.error(SignInField.code), tick: codeError?.tick, top: 8),
        const SizedBox(height: 20),
        BigButton(label: t.auth.form.verify, onPressed: flow.submitCode),
        LinkRow(
          children: [
            CountdownLink(
              label: t.auth.form.resend,
              waitingLabel: around((v) => t.auth.verifyEmail.resendIn(time: v)),
              secondsLeft: () => flow.secondsLeftFor(Resend.code),
              onPressed: flow.resendCode,
              script: c.script,
            ),
            AuthLink(label: t.auth.form.changeNumber, onPressed: flow.changeNumber, script: c.script),
          ],
        ),
      ],
    );
  }
}

/// Links under a step, centred, 24px apart, wrapping on narrow cards.
class LinkRow extends StatelessWidget {
  const LinkRow({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 14),
    child: Wrap(alignment: WrapAlignment.center, crossAxisAlignment: WrapCrossAlignment.center, spacing: 24, runSpacing: 6, children: children),
  );
}
