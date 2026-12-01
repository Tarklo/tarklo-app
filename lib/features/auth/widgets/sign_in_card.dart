import 'package:material_ui/material_ui.dart';
import 'package:tarklo/constants/app_constants.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/sign_in_flow.dart';
import 'auth_bits.dart';
import 'card_scope.dart';
import 'google_button.dart';
import 'judge_banner.dart';
import 'sent_views.dart';
import 'sign_in_views.dart';

/// The form card: title and line, the Sign in / Create account tabs, Continue with Google,
/// the current step, the phone/email switch and the legal line. Tabs, Google and the
/// switch fold away on the steps that wait on an email.
class SignInCard extends StatelessWidget {
  const SignInCard({super.key, required this.c, required this.play, this.titleSize = 36});

  final CardScope c;

  /// Play the entrance (first arrival only).
  final bool play;
  final double titleSize;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = c.s;
    final t = c.t;
    final view = s.view;
    final chrome = view.chrome;
    final (title, sub) = switch (view) {
      SignInView.verify => (t.auth.verifyEmail.title, t.auth.verifyEmail.sub),
      SignInView.reset => (t.auth.verifyEmail.title, t.auth.forgot.sentSub),
      SignInView.forgot => (t.auth.forgot.title, t.auth.forgot.sub),
      _ => s.create ? (t.auth.form.welcomeUp, t.auth.form.subUp) : (t.auth.form.welcome, t.auth.form.sub),
    };
    var i = 0;
    Widget rise(Widget child) => Rise(play: play, index: i++, child: child);

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (AppConstants.showJudgeBanner)
            rise(
              Collapse(
                open: chrome,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: JudgeBanner(c: c),
                ),
              ),
            ),
          rise(
            Semantics(
              header: true,
              child: SwapText(
                title,
                style: c.script(TkType.display(fontSize: titleSize, color: tk.ink).copyWith(height: 1.1)),
              ),
            ),
          ),
          const SizedBox(height: 8),
          rise(
            SwapText(
              sub,
              style: c.script(TkType.sans(fontSize: 16, color: tk.inkMuted).copyWith(height: 24 / 16)),
            ),
          ),
          const SizedBox(height: 24),
          rise(
            Collapse(
              open: chrome,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: ModeTabs(
                  labels: (t.auth.form.tabSignIn, t.auth.form.tabCreate),
                  selected: s.create ? 1 : 0,
                  onChanged: (tab) => c.flow.selectMode(tab == 1),
                  script: c.script,
                ),
              ),
            ),
          ),
          rise(
            Collapse(
              open: chrome,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GoogleButton(
                    label: t.auth.form.google,
                    busy: s.busy == SignInAction.google,
                    onStart: c.actions.startGoogle,
                    style: c.script(TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink)),
                  ),
                  InlineError(message: c.error(SignInField.google), tick: s.errors[SignInField.google]?.tick),
                  OrRule(
                    label: SwapText(t.auth.form.or, style: c.script(TkType.sans(fontSize: 13, color: tk.inkMuted))),
                  ),
                ],
              ),
            ),
          ),
          rise(
            StepSwitcher(
              id: view,
              direction: s.direction,
              child: switch (view) {
                SignInView.email => EmailView(c: c),
                SignInView.phone => PhoneView(c: c),
                SignInView.code => CodeView(c: c),
                SignInView.verify => VerifyView(c: c),
                SignInView.forgot => ForgotView(c: c),
                SignInView.reset => ResetSentView(c: c),
              },
            ),
          ),
          rise(
            Collapse(
              open: chrome,
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Center(
                  child: AuthLink(label: (view == SignInView.email ? t.auth.form.usePhone : t.auth.form.useEmail), onPressed: c.flow.togglePhone, script: c.script),
                ),
              ),
            ),
          ),
          rise(_Legal(c: c)),
        ],
      ),
    );
  }
}

/// One step to the next: the old step slides 16px against the direction of travel and
/// fades (140 ms), then the new one slides in from 16px (240 ms). The card's height eases.
class StepSwitcher extends StatelessWidget {
  const StepSwitcher({super.key, required this.id, required this.direction, required this.child});

  final Object id;
  final int direction;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final key = ValueKey(id);
    return AnimatedSize(
      duration: sizeDuration(context, TkMotion.field),
      curve: TkMotion.easeOut,
      alignment: Alignment.topCenter,
      child: AnimatedSwitcher(
        duration: TkMotion.of(context, const Duration(milliseconds: 380)),
        reverseDuration: TkMotion.of(context, const Duration(milliseconds: 140)),
        switchInCurve: const Interval(140 / 380, 1, curve: TkMotion.easeOut),
        switchOutCurve: Curves.easeIn,
        layoutBuilder: (current, previous) => Stack(alignment: Alignment.topCenter, children: [...previous, ?current]),
        transitionBuilder: (child, animation) {
          final incoming = child.key == key;
          return AnimatedBuilder(
            animation: animation,
            builder: (context, c) => Opacity(
              opacity: animation.value.clamp(0, 1),
              child: Transform.translate(offset: Offset((incoming ? 16 : -16) * direction * (1 - animation.value), 0), child: c),
            ),
            child: child,
          );
        },
        child: KeyedSubtree(key: key, child: child),
      ),
    );
  }
}

/// "By continuing you agree to our Terms and Privacy policy." The terms and privacy pages
/// don't exist yet, so the names are set in ink rather than as links that go nowhere.
class _Legal extends StatelessWidget {
  const _Legal({required this.c});

  final CardScope c;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final t = c.t;
    final base = c.script(TkType.sans(fontSize: 13, color: tk.inkMuted).copyWith(height: 20 / 13));
    final strong = base.copyWith(color: tk.ink, fontWeight: FontWeight.w500);
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Swap(
        id: c.s.lang,
        alignment: Alignment.center,
        child: SizedBox(
          width: double.infinity,
          child: Text.rich(
            TextSpan(
              style: base,
              children: [
                TextSpan(text: t.auth.legal.pre),
                TextSpan(text: t.auth.legal.terms, style: strong),
                TextSpan(text: t.auth.legal.mid),
                TextSpan(text: t.auth.legal.privacy, style: strong),
                TextSpan(text: t.auth.legal.post),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
