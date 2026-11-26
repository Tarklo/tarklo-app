import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../ui/ui.dart';
import 'i18n/sign_in_strings.dart';
import 'state/reset_password_cubit.dart';
import 'state/sign_in_flow.dart';
import 'widgets/auth_bits.dart';
import 'widgets/auth_frame.dart';
import 'widgets/exercise_book_panel.dart';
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
    return Scaffold(
      backgroundColor: context.tk.paper,
      body: AuthFrame(
        play: true,
        panel: const ExerciseBookPanel(t: SignInStrings(SignInLang.en), play: true),
        card: (narrow) => BlocBuilder<ResetPasswordCubit, ResetPasswordState>(builder: (context, s) => _card(context, s, narrow)),
      ),
    );
  }

  Widget _card(BuildContext context, ResetPasswordState s, bool narrow) {
    final tk = context.tk;
    final cubit = context.read<ResetPasswordCubit>();
    final (title, sub) = switch (s.stage) {
      ResetStage.changed => ('Password changed', 'You can sign in with it now.'),
      ResetStage.badLink => ('Choose a new password', 'Reset links work once, for 1 hour.'),
      ResetStage.choose => ('Choose a new password', 'Use at least 8 characters. You’ll sign in with it next time.'),
    };
    String? err(ResetField f) {
      final e = s.errors[f];
      return e == null ? null : e.message + (e.tick.isOdd ? '​' : '');
    }

    final body = switch (s.stage) {
      ResetStage.choose => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const FieldLabel('New password'),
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
            suffix: PeekButton(shown: s.peek, onPressed: cubit.togglePeek, label: s.peek ? 'Hide password' : 'Show password'),
          ),
          const SizedBox(height: 16),
          const FieldLabel('Confirm password'),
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
          BigButton(label: 'Save new password', onPressed: _submit, busy: s.busy, busyLabel: 'Saving…', success: s.success, successLabel: 'Password changed'),
          InlineError(message: err(ResetField.form), tick: s.errors[ResetField.form]?.tick),
          LinkRow(
            children: [
              if (s.linkProblem) AuthLink(label: 'Request a new link', onPressed: _requestNewLink),
              AuthLink(label: 'Back to sign in', onPressed: _signIn),
            ],
          ),
        ],
      ),
      ResetStage.badLink => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const InlineError(message: 'This reset link is missing its code. Ask for a new link and open it from the email.', top: 0),
          LinkRow(
            children: [
              AuthLink(label: 'Request a new link', onPressed: _requestNewLink),
              AuthLink(label: 'Back to sign in', onPressed: _signIn),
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
          BigButton(label: 'Sign in', icon: LucideIcons.arrowRight, onPressed: _signIn),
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
