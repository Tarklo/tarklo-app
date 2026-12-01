import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/blocs/auth/auth_bloc.dart';

import 'package:tarklo/i18n/app_locale.dart';

import 'auth_message.dart';
import 'auth_links.dart';
import 'auth_rules.dart';

export 'auth_rules.dart' show SignInField, SignInAction;

/// The routed steps under /sign-in. Unknown slugs show sign in.
enum SignInStep {
  signIn('sign-in'),
  createAccount('create-account'),
  verifyEmail('verify-email'),
  forgotPassword('forgot-password'),
  resetSent('reset-sent'),
  phoneCode('phone-code');

  const SignInStep(this.slug);

  final String slug;

  String get path => this == signIn ? '/sign-in' : '/sign-in/$slug';

  static SignInStep parse(String? slug) => values.firstWhere((s) => s.slug == slug, orElse: () => signIn);
}

/// What the form card shows. Steps slide sideways by [order]: forward moves right to left.
enum SignInView {
  email(0),
  phone(1),
  forgot(1),
  code(2),
  verify(2),
  reset(2);

  const SignInView(this.order);

  final int order;

  /// Tabs, Google and the phone/email switch show only on the sign-in views.
  bool get chrome => this == email || this == phone || this == code;
}

/// A resend link's countdown.
enum Resend { code, verify, reset }

/// What "I've verified, continue" should do next.
enum VerifiedPlan { signIn, check, none }

class SignInError extends Equatable {
  const SignInError(this.message, this.tick);

  final AuthMessage message;

  /// Changes on every failure so the field shakes again for the same message.
  final int tick;

  @override
  List<Object?> get props => [message, tick];
}

const Object _keep = Object();

class SignInFlowState extends Equatable {
  const SignInFlowState({
    this.step = SignInStep.signIn,
    this.create = false,
    this.phone = false,
    this.direction = 1,
    this.lang = AppLocale.en,
    this.sentTo = '',
    this.country = '+91',
    this.peek = false,
    this.busy,
    this.done,
    this.errors = const {},
    this.cooldowns = const {},
    this.entered = false,
    this.noticeTick = 0,
    this.toast,
    this.toastTick = 0,
    this.focus,
  });

  final SignInStep step;

  /// Create account rather than sign in (the tabs).
  final bool create;

  /// Phone number instead of email on the sign-in and create-account steps.
  final bool phone;

  /// 1 when the last step change moved forward, -1 when it moved back.
  final int direction;
  final AppLocale lang;

  /// The address the verification or reset email went to.
  final String sentTo;
  final String country;
  final bool peek;
  final SignInAction? busy;

  /// The action that just succeeded (the button shows mint with a tick for 1.6 s).
  final SignInAction? done;
  final Map<SignInField, SignInError> errors;
  final Map<Resend, DateTime> cooldowns;

  /// The page entrance has played; steps reached later don't replay it.
  final bool entered;

  /// Bumps when the phone notice should shake (phone sign-in isn't available).
  final int noticeTick;
  final AuthMessage? toast;
  final int toastTick;

  /// The field a newly shown view focuses.
  final SignInField? focus;

  SignInView get view => switch (step) {
    SignInStep.signIn || SignInStep.createAccount => phone ? SignInView.phone : SignInView.email,
    SignInStep.verifyEmail => SignInView.verify,
    SignInStep.forgotPassword => SignInView.forgot,
    SignInStep.resetSent => SignInView.reset,
    SignInStep.phoneCode => SignInView.code,
  };

  Translations get t => lang.strings;

  AuthMessage? errorOf(SignInField f) => errors[f]?.message;

  SignInFlowState copyWith({
    SignInStep? step,
    bool? create,
    bool? phone,
    int? direction,
    AppLocale? lang,
    String? sentTo,
    String? country,
    bool? peek,
    Object? busy = _keep,
    Object? done = _keep,
    Map<SignInField, SignInError>? errors,
    Map<Resend, DateTime>? cooldowns,
    bool? entered,
    int? noticeTick,
    Object? toast = _keep,
    int? toastTick,
    Object? focus = _keep,
  }) => SignInFlowState(
    step: step ?? this.step,
    create: create ?? this.create,
    phone: phone ?? this.phone,
    direction: direction ?? this.direction,
    lang: lang ?? this.lang,
    sentTo: sentTo ?? this.sentTo,
    country: country ?? this.country,
    peek: peek ?? this.peek,
    busy: identical(busy, _keep) ? this.busy : busy as SignInAction?,
    done: identical(done, _keep) ? this.done : done as SignInAction?,
    errors: errors ?? this.errors,
    cooldowns: cooldowns ?? this.cooldowns,
    entered: entered ?? this.entered,
    noticeTick: noticeTick ?? this.noticeTick,
    toast: identical(toast, _keep) ? this.toast : toast as AuthMessage?,
    toastTick: toastTick ?? this.toastTick,
    focus: identical(focus, _keep) ? this.focus : focus as SignInField?,
  );

  @override
  List<Object?> get props => [step, create, phone, direction, lang, sentTo, country, peek, busy, done, errors, cooldowns, entered, noticeTick, toast, toastTick, focus];
}

/// The sign-in flow. Steps are routes, and go_router builds a fresh page for each, so the
/// flow lives for the session ([session]) and every page renders it: a step change animates
/// in place first, then the page commits the route. The typed fields live here too, so
/// they survive the page swap.
class SignInFlow extends Cubit<SignInFlowState> {
  SignInFlow({AuthLinks? links, SignInMemory? memory, DateTime Function()? now})
    : _links = links ?? ApiAuthLinks(),
      _memory = memory ?? const BrowserSignInMemory(),
      _now = now ?? DateTime.now,
      super(const SignInFlowState()) {
    final lang = appLocaleFrom(_memory.read(BrowserSignInMemory.langKey));
    LocaleSettings.setLocaleSync(lang);
    final sentTo = _memory.read(BrowserSignInMemory.sentToKey) ?? '';
    emit(state.copyWith(lang: lang, sentTo: sentTo));
  }

  static SignInFlow? _session;

  /// The one flow for this session, shared by every /sign-in page.
  static SignInFlow get session => _session ??= SignInFlow();

  /// Tests swap in a flow with fakes (or clear it with null).
  @visibleForTesting
  static set session(SignInFlow? flow) => _session = flow;

  final AuthLinks _links;
  final SignInMemory _memory;
  final DateTime Function() _now;

  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final forgotEmail = TextEditingController();
  final phone = TextEditingController();
  final code = TextEditingController();

  int _tick = 0;
  Timer? _doneTimer;

  DateTime get now => _now();

  int secondsLeftFor(Resend r) => secondsLeft(state.cooldowns[r], _now());

  // ---------------------------------------------------------------------------
  // Steps
  // ---------------------------------------------------------------------------

  /// A page for [step] became the current route (first load, reload, back or forward).
  /// Returns the step to show, which differs when the route can't be shown any more
  /// (Check your inbox without an address falls back to sign in).
  SignInStep arrive(SignInStep step) {
    if ((step == SignInStep.verifyEmail || step == SignInStep.resetSent) && state.sentTo.isEmpty) step = SignInStep.signIn;
    if (step != state.step) _show(step, focus: null);
    return step;
  }

  void markEntered() {
    if (!state.entered) emit(state.copyWith(entered: true));
  }

  void _show(SignInStep step, {bool? phone, bool? create, Object? focus = _keep}) {
    final from = state.view;
    final next = state.copyWith(
      step: step,
      phone: phone,
      create:
          create ??
          switch (step) {
            SignInStep.signIn => false,
            SignInStep.createAccount || SignInStep.verifyEmail => true,
            _ => state.create,
          },
    );
    final diff = next.view.order - from.order;
    emit(next.copyWith(direction: diff < 0 ? -1 : 1, errors: const {}, busy: null, done: null, focus: focus));
  }

  /// The Sign in / Create account tabs.
  void selectMode(bool create) {
    if (state.busy != null) return;
    if (state.create == create && (state.step == SignInStep.signIn || state.step == SignInStep.createAccount)) return;
    _show(create ? SignInStep.createAccount : SignInStep.signIn, create: create, focus: null);
  }

  /// "Use phone number instead" / "Use email instead".
  void togglePhone() {
    if (state.busy != null) return;
    final modeStep = state.create ? SignInStep.createAccount : SignInStep.signIn;
    if (state.view == SignInView.code) {
      _show(modeStep, phone: false, focus: null);
    } else {
      _show(modeStep, phone: !state.phone, focus: state.phone ? null : SignInField.phone);
    }
  }

  void openForgot() {
    forgotEmail.text = email.text.trim();
    _show(SignInStep.forgotPassword, focus: SignInField.forgotEmail);
  }

  void backToSignIn() => _show(SignInStep.signIn, phone: false, create: false, focus: null);

  void useOtherEmail() => _show(SignInStep.createAccount, phone: false, create: true, focus: SignInField.email);

  void changeNumber() {
    code.clear();
    _show(state.create ? SignInStep.createAccount : SignInStep.signIn, phone: true, focus: SignInField.phone);
  }

  // ---------------------------------------------------------------------------
  // Small settings
  // ---------------------------------------------------------------------------

  void setLang(AppLocale lang) {
    _memory.write(BrowserSignInMemory.langKey, lang.languageCode);
    LocaleSettings.setLocaleSync(lang);
    emit(state.copyWith(lang: lang));
  }

  void togglePeek() => emit(state.copyWith(peek: !state.peek));

  void setCountry(String code) => emit(state.copyWith(country: code));

  /// Typing in a field clears its error.
  void clearError(SignInField f) {
    if (!state.errors.containsKey(f)) return;
    emit(state.copyWith(errors: {...state.errors}..remove(f)));
  }

  // ---------------------------------------------------------------------------
  // Email
  // ---------------------------------------------------------------------------

  /// Validates the email form. Creating an account runs here; for sign in this returns true
  /// and the page sends AttemptEmailSignIn to the auth bloc.
  bool submitEmail() {
    if (state.busy != null) return false;
    final errs = validateEmailForm(create: state.create, name: name.text, email: email.text, password: password.text);
    if (errs.isNotEmpty) {
      _fail(errs);
      return false;
    }
    if (state.create) {
      _createAccount();
      return false;
    }
    emit(state.copyWith(busy: SignInAction.signIn, errors: const {}));
    return true;
  }

  Future<void> _createAccount() async {
    emit(state.copyWith(busy: SignInAction.create, errors: const {}));
    final address = email.text.trim();
    try {
      await _links.register(name: name.text.trim(), email: address, password: password.text);
    } catch (e) {
      final message = messageForApiError(e);
      _fail({message == AuthMessage.errEmailTaken || message == AuthMessage.errEmail ? SignInField.email : SignInField.form: message});
      return;
    }
    _sent(address, SignInStep.verifyEmail, Resend.verify);
  }

  /// "I've verified, continue": sign in with what they typed, or restore a session, or
  /// take them to sign in with the address filled in.
  VerifiedPlan beginVerified({required bool hasSession}) {
    if (state.busy != null) return VerifiedPlan.none;
    if (password.text.isNotEmpty && email.text.trim().toLowerCase() == state.sentTo.toLowerCase()) {
      emit(state.copyWith(busy: SignInAction.verified, errors: const {}));
      return VerifiedPlan.signIn;
    }
    if (hasSession) {
      emit(state.copyWith(busy: SignInAction.verified, errors: const {}));
      return VerifiedPlan.check;
    }
    email.text = state.sentTo;
    _show(SignInStep.signIn, phone: false, create: false, focus: SignInField.password);
    return VerifiedPlan.none;
  }

  Future<void> resendVerification() => _resend(SignInAction.resendEmail, Resend.verify, () => _links.resendVerification(state.sentTo));

  // ---------------------------------------------------------------------------
  // Forgot password
  // ---------------------------------------------------------------------------

  Future<void> sendResetLink() async {
    if (state.busy != null) return;
    final address = forgotEmail.text.trim();
    if (!isValidEmail(address)) {
      _fail({SignInField.forgotEmail: AuthMessage.errEmail});
      return;
    }
    emit(state.copyWith(busy: SignInAction.sendLink, errors: const {}));
    try {
      await _links.forgotPassword(address);
    } catch (e) {
      _fail({SignInField.forgotEmail: messageForApiError(e)});
      return;
    }
    _sent(address, SignInStep.resetSent, Resend.reset);
  }

  Future<void> resendReset() => _resend(SignInAction.resendReset, Resend.reset, () => _links.forgotPassword(state.sentTo));

  void _sent(String address, SignInStep step, Resend countdown) {
    _memory.write(BrowserSignInMemory.sentToKey, address);
    emit(state.copyWith(sentTo: address, cooldowns: {...state.cooldowns, countdown: _now().add(const Duration(seconds: 30))}));
    _show(step);
  }

  Future<void> _resend(SignInAction action, Resend countdown, Future<void> Function() send) async {
    if (state.busy != null || secondsLeftFor(countdown) > 0 || state.sentTo.isEmpty) return;
    emit(state.copyWith(busy: action, errors: const {}));
    try {
      await send();
    } on TooSoon catch (e) {
      final wait = Duration(seconds: e.retryAfterSeconds ?? 60);
      emit(state.copyWith(cooldowns: {...state.cooldowns, countdown: _now().add(wait)}));
      _fail({SignInField.sent: AuthMessage.errTooSoon});
      return;
    } catch (e) {
      _fail({SignInField.sent: messageForApiError(e)});
      return;
    }
    emit(
      state.copyWith(
        busy: null,
        cooldowns: {...state.cooldowns, countdown: _now().add(const Duration(seconds: 30))},
        toast: AuthMessage.toastEmail,
        toastTick: state.toastTick + 1,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Phone. The auth bloc has no handlers for OTPSignIn / OTPVerify and the server has no
  // phone login, so these validate and then say plainly that phone sign-in isn't ready.
  // ---------------------------------------------------------------------------

  void sendCode() {
    if (!isValidPhone(phone.text)) {
      _fail({SignInField.phone: AuthMessage.errPhone});
      return;
    }
    emit(state.copyWith(noticeTick: state.noticeTick + 1, errors: {...state.errors}..remove(SignInField.phone)));
  }

  void submitCode() {
    if (!isValidCode(code.text)) {
      _fail({SignInField.code: AuthMessage.errCode});
      return;
    }
    emit(state.copyWith(noticeTick: state.noticeTick + 1, errors: {...state.errors}..remove(SignInField.code)));
  }

  void resendCode() {
    if (secondsLeftFor(Resend.code) > 0) return;
    emit(state.copyWith(noticeTick: state.noticeTick + 1));
  }

  // ---------------------------------------------------------------------------
  // The auth bloc
  // ---------------------------------------------------------------------------

  /// Continue with Google was pressed (apps; on the web Google's own button starts it).
  /// One-tap sign in to a seeded demo account (the judges' banner). Returns true when the page
  /// should send AttemptEmailSignIn with what was filled in.
  bool beginDemoSignIn(String address, String pass) {
    if (state.busy != null) return false;
    email.text = address;
    password.text = pass;
    if (state.create || state.view != SignInView.email) _show(SignInStep.signIn, phone: false, create: false, focus: null);
    emit(state.copyWith(busy: SignInAction.signIn, errors: const {}));
    return true;
  }

  void beginGoogle() {
    if (state.busy != null) return;
    emit(state.copyWith(busy: SignInAction.google, errors: const {}));
  }

  /// Folds an auth bloc state into the flow. Returns where to go once signed in, as
  /// loading.dart does: teacher → /home, student → /student, no role → /choose-role.
  String? onAuthState(AuthState auth) {
    switch (auth) {
      case Loading():
        // Google's web button starts sign-in without telling the page first.
        if (state.busy == null) emit(state.copyWith(busy: SignInAction.google, errors: const {}));
      case AuthFailure(:final message):
        final (field, key) = authFailureFor(message, state.busy ?? SignInAction.google);
        _fail({field: key});
      case EmailAccountCreationSuccess(:final email):
        if (state.step != SignInStep.verifyEmail) _sent(email, SignInStep.verifyEmail, Resend.verify);
      case AuthSignedInAsTeacher():
        return _signedIn('/home');
      case AuthSignedInAsStudent():
        return _signedIn('/student');
      case AuthSignedInAsAnonymous():
        return _signedIn('/choose-role');
      case AuthNotSignedIn():
        if (state.busy != null) emit(state.copyWith(busy: null));
      default:
        break;
    }
    return null;
  }

  String _signedIn(String path) {
    final action = state.busy ?? SignInAction.signIn;
    password.clear();
    emit(state.copyWith(busy: null, done: action, errors: const {}));
    _doneTimer?.cancel();
    _doneTimer = Timer(const Duration(milliseconds: 1600), () {
      if (!isClosed) emit(state.copyWith(done: null));
    });
    return path;
  }

  void _fail(Map<SignInField, AuthMessage> errs) {
    emit(state.copyWith(busy: null, errors: {...state.errors, for (final e in errs.entries) e.key: SignInError(e.value, ++_tick)}));
  }

  @override
  Future<void> close() {
    _doneTimer?.cancel();
    for (final c in [name, email, password, forgotEmail, phone, code]) {
      c.dispose();
    }
    return super.close();
  }
}
