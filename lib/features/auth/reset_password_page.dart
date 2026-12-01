import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../ui/ui.dart';
import 'package:tarklo/i18n/app_language.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'state/reset_password_cubit.dart';
import 'state/sign_in_flow.dart';
import 'widgets/auth_bits.dart';
import 'widgets/auth_frame.dart';
import 'widgets/exercise_book_panel.dart';
import 'widgets/language_pill.dart';
import 'widgets/sign_in_card.dart';
import 'widgets/sign_in_views.dart';

/// The page the reset email links to: /reset-password?token=…. A new password and its
/// confirmation, then "Password changed" with Sign in. A missing token, or one the server
/// turns down, shows the error inline with a link to ask for a new one.
class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key, this.token});

  final String? token;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => ResetPasswordCubit(token: token),
    child: const _ResetView(),
  );
}

class _ResetView extends StatefulWidget {
  const _ResetView();

  @override
  State<_ResetView> createState() => _ResetViewState();
}

class _ResetViewState extends State<_ResetView> {
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() => context.read<ResetPasswordCubit>().submit(password: _password.text, confirm: _confirm.text);

  void _requestNewLink() => context.go(SignInStep.forgotPassword.path);

  void _signIn() => context.go(SignInStep.signIn.path);

  @override
  Widget build(BuildContext context) {
    // The page speaks the language the app is in (chosen on the sign-in screen, or here with the pill).
    final lang = context.t.$meta.locale;
    return Scaffold(
      backgroundColor: context.tk.paper,
      body: AuthFrame(
        play: true,
        panel: ExerciseBookPanel(lang: lang, play: true),
        top: (narrow) => LanguagePill(lang: lang, onChanged: AppLanguage.choose, compact: narrow),
        card: (narrow) => BlocBuilder<ResetPasswordCubit, ResetPasswordState>(builder: (context, s) => _card(context, s, narrow)),
      ),
    );
  }

  Widget _card(BuildContext context, ResetPasswordState s, bool narrow) {
    final tk = context.tk;
    final cubit = context.read<ResetPasswordCubit>();
    final t = context.t.auth;
    final (title, sub) = switch (s.stage) {
      ResetStage.changed => (t.reset.changedTitle, t.reset.changedSub),
      ResetStage.badLink => (t.reset.chooseTitle, t.reset.badLinkSub),
      ResetStage.choose => (t.reset.chooseTitle, t.reset.chooseSub),
    };
    String? err(ResetField f) {
      final e = s.errors[f];
      return e == null ? null : e.message.of(context.t) + (e.tick.isOdd ? '​' : '');
    }

    final body = switch (s.stage) {
      ResetStage.choose => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FieldLabel(t.reset.newPassword),
          TkTextField(
            controller: _password,
            icon: LucideIcons.lockKeyhole,
            hint: '••••••••',
            obscureText: !s.peek,
            autofocus: true,
            error: err(ResetField.password),
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.next,
            onChanged: (_) => cubit.clearError(ResetField.password),
            suffix: PeekButton(shown: s.peek, onPressed: cubit.togglePeek, label: s.peek ? t.a11y.hidePassword : t.a11y.showPassword),
          ),
          const SizedBox(height: 16),
          FieldLabel(t.reset.confirmPassword),
          TkTextField(
            controller: _confirm,
            icon: LucideIcons.lockKeyhole,
            hint: '••••••••',
            obscureText: !s.peek,
            error: err(ResetField.confirm),
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.done,
            onChanged: (_) => cubit.clearError(ResetField.confirm),
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 20),
          BigButton(label: t.reset.save, onPressed: _submit, busy: s.busy, busyLabel: t.reset.saving, success: s.success, successLabel: t.reset.changedTitle),
          InlineError(message: err(ResetField.form), tick: s.errors[ResetField.form]?.tick),
          LinkRow(
            children: [
              if (s.linkProblem) AuthLink(label: t.reset.requestLink, onPressed: _requestNewLink),
              AuthLink(label: t.form.back, onPressed: _signIn),
            ],
          ),
        ],
      ),
      ResetStage.badLink => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InlineError(message: t.reset.missingCode, top: 0),
          LinkRow(
            children: [
              AuthLink(label: t.reset.requestLink, onPressed: _requestNewLink),
              AuthLink(label: t.form.back, onPressed: _signIn),
            ],
          ),
        ],
      ),
      ResetStage.changed => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: HeroIcon(icon: LucideIcons.check, ground: tk.mintSoft, color: tk.mintInk),
          ),
          BigButton(label: t.form.signIn, icon: LucideIcons.arrowRight, onPressed: _signIn),
        ],
      ),
    };

    var i = 0;
    Widget rise(Widget child) => Rise(play: true, index: i++, child: child);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          rise(
            Semantics(
              header: true,
              child: SwapText(
                title,
                style: TkType.display(fontSize: narrow ? 30 : 36, color: tk.ink).copyWith(height: 1.1),
              ),
            ),
          ),
          const SizedBox(height: 8),
          rise(
            SwapText(
              sub,
              style: TkType.sans(fontSize: 16, color: tk.inkMuted).copyWith(height: 24 / 16),
            ),
          ),
          const SizedBox(height: 24),
          rise(StepSwitcher(id: s.stage, direction: 1, child: body)),
        ],
      ),
    );
  }
}
