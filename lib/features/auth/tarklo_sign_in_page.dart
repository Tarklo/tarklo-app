import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../blocs/auth/auth_bloc.dart';
import '../../services/auth_session.dart';
import '../../ui/ui.dart';
import 'state/sign_in_flow.dart';
import 'widgets/auth_frame.dart';
import 'widgets/card_scope.dart';
import 'widgets/exercise_book_panel.dart';
import 'widgets/language_pill.dart';
import 'widgets/sign_in_card.dart';

/// Sign in and create account, shared by teachers and students, with the steps that branch
/// off it. Steps are routes (/sign-in, /sign-in/create-account, /sign-in/verify-email,
/// /sign-in/forgot-password, /sign-in/reset-sent, /sign-in/phone-code); unknown steps show
/// sign in.
///
/// Every step is the same page (one page key in the router), rendering the one session-wide
/// [SignInFlow]. A step change animates in place (sliding tab pill, fields opening, sideways
/// step slide), then the page commits the route, which only updates [step]: nothing is
/// rebuilt or faded. Back and forward work the other way round: when [step] changes under
/// the page, it tells the flow which step it is.
class TarkloSignInPage extends StatelessWidget {
  const TarkloSignInPage({super.key, this.step = 'sign-in'});

  /// sign-in, create-account, verify-email, forgot-password, reset-sent or phone-code.
  final String step;

  @override
  Widget build(BuildContext context) => BlocProvider<SignInFlow>.value(
    value: SignInFlow.session,
    child: _SignInScreen(step: SignInStep.parse(step)),
  );
}

class _SignInScreen extends StatefulWidget {
  const _SignInScreen({required this.step});

  final SignInStep step;

  @override
  State<_SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<_SignInScreen> {
  bool? _wasCurrent;
  Timer? _goTimer;
  Timer? _doneTimer;

  SignInFlow get _flow => context.read<SignInFlow>();

  /// Only the page on top answers the auth bloc and moves the route.
  bool get _current => ModalRoute.isCurrentOf(context) ?? true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final current = _current;
    if (current && _wasCurrent != true) _arrive();
    _wasCurrent = current;
  }

  @override
  void didUpdateWidget(covariant _SignInScreen old) {
    super.didUpdateWidget(old);
    // The route moved to another step on this same page (back, forward, or our own commit).
    if (old.step != widget.step && _current) _arrive();
  }

  void _arrive() {
    final flow = _flow;
    final shown = flow.arrive(widget.step);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      flow.markEntered();
      if (shown != widget.step) context.go(shown.path);
    });
  }

  @override
  void dispose() {
    _goTimer?.cancel();
    _doneTimer?.cancel();
    super.dispose();
  }

  /// The flow moved to another step: let the in-place animation finish, then commit the route.
  void _onStep(SignInFlowState s) {
    if (!_current || s.step == widget.step) return;
    _goTimer?.cancel();
    final wait = TkMotion.of(context, const Duration(milliseconds: 380));
    _goTimer = Timer(wait, () {
      if (mounted && _flow.state.step == s.step) context.go(s.step.path);
    });
  }

  void _onAuth(AuthState auth) {
    if (!_current) return;
    final target = _flow.onAuthState(auth);
    if (target == null) return;
    // Let the mint "You're in" show for a moment, then route as loading.dart does.
    _doneTimer?.cancel();
    _doneTimer = Timer(TkMotion.of(context, const Duration(milliseconds: 600)), () {
      if (mounted) context.go(target);
    });
  }

  void _submitEmail() {
    final flow = _flow;
    if (flow.submitEmail()) {
      context.read<AuthBloc>().add(AttemptEmailSignIn(email: flow.email.text.trim(), password: flow.password.text));
    }
  }

  void _signInAs(String email, String password) {
    if (_flow.beginDemoSignIn(email, password)) {
      context.read<AuthBloc>().add(AttemptEmailSignIn(email: email, password: password));
    }
  }

  void _verified() {
    final flow = _flow;
    switch (flow.beginVerified(hasSession: AuthSession.instance.hasAccessToken)) {
      case VerifiedPlan.signIn:
        context.read<AuthBloc>().add(AttemptEmailSignIn(email: flow.state.sentTo, password: flow.password.text));
      case VerifiedPlan.check:
        context.read<AuthBloc>().add(AuthCheck());
      case VerifiedPlan.none:
        break;
    }
  }

  Future<void> _openGmail() async {
    try {
      await launchUrl(Uri.parse('https://mail.google.com/'), mode: LaunchMode.externalApplication);
    } catch (_) {
      // Nothing to undo: the address is on screen and the person can open their mail.
    }
  }

  @override
  Widget build(BuildContext context) {
    final flow = _flow;
    final actions = SignInActions(submitEmail: _submitEmail, verified: _verified, startGoogle: flow.beginGoogle, openGmail: _openGmail, signInAs: _signInAs);
    return MultiBlocListener(
      listeners: [
        BlocListener<SignInFlow, SignInFlowState>(listenWhen: (a, b) => a.step != b.step, listener: (context, s) => _onStep(s)),
        BlocListener<SignInFlow, SignInFlowState>(
          listenWhen: (a, b) => a.toastTick != b.toastTick && b.toast != null,
          listener: (context, s) {
            if (_current) TkToast.show(context, s.toast!.of(s.t));
          },
        ),
        BlocListener<AuthBloc, AuthState>(listener: (context, auth) => _onAuth(auth)),
      ],
      child: BlocBuilder<SignInFlow, SignInFlowState>(
        builder: (context, s) {
          final play = !s.entered;
          final c = CardScope(s: s, flow: flow, actions: actions);
          return Scaffold(
            backgroundColor: context.tk.paper,
            body: AuthFrame(
              play: play,
              panel: ExerciseBookPanel(lang: s.lang, play: play),
              top: (narrow) => LanguagePill(lang: s.lang, onChanged: flow.setLang, compact: narrow),
              card: (narrow) => SignInCard(c: c, play: play, titleSize: narrow ? 30 : 36),
            ),
          );
        },
      ),
    );
  }
}
