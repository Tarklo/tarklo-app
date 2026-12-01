import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/blocs/auth/auth_bloc.dart';
import 'package:tarklo/features/auth/state/auth_message.dart';
import 'package:tarklo/features/auth/state/auth_links.dart';
import 'package:tarklo/features/auth/state/sign_in_flow.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/models/students.dart';
import 'package:tarklo/models/tarklo_user.dart';
import 'package:tarklo/models/teacher.dart';
import 'package:tarklo/repositories/api_exception.dart';

import 'fakes.dart';

void main() {
  late FakeAuthLinks links;
  late MapSignInMemory memory;
  late DateTime now;
  late SignInFlow flow;

  SignInFlow make() => SignInFlow(links: links, memory: memory, now: () => now);

  setUp(() {
    links = FakeAuthLinks();
    memory = MapSignInMemory();
    now = DateTime(2026, 11, 26, 10);
    flow = make();
  });

  tearDown(() => flow.close());

  group('steps', () {
    test('starts from what the browser remembered', () {
      memory.values[BrowserSignInMemory.langKey] = 'mr';
      memory.values[BrowserSignInMemory.sentToKey] = 'meera@gmail.com';
      final f = make();
      expect(f.state.lang, AppLocale.mr);
      expect(f.state.sentTo, 'meera@gmail.com');
      f.close();
    });

    test('Check your inbox without an address falls back to sign in', () {
      expect(flow.arrive(SignInStep.verifyEmail), SignInStep.signIn);
      expect(flow.state.step, SignInStep.signIn);
    });

    test('arriving on a step sets the mode and the direction', () {
      flow.arrive(SignInStep.createAccount);
      expect(flow.state.create, isTrue);
      expect(flow.state.view, SignInView.email);
      flow.arrive(SignInStep.forgotPassword);
      expect(flow.state.direction, 1);
      flow.arrive(SignInStep.signIn);
      expect(flow.state.direction, -1);
      expect(flow.state.create, isFalse);
    });

    test('tabs switch between sign in and create account', () {
      flow.selectMode(true);
      expect(flow.state.step, SignInStep.createAccount);
      flow.selectMode(false);
      expect(flow.state.step, SignInStep.signIn);
    });

    test('phone is a view on the same step, and the code step goes back to email', () {
      flow.togglePhone();
      expect(flow.state.view, SignInView.phone);
      expect(flow.state.step, SignInStep.signIn);
      expect(flow.state.focus, SignInField.phone);
      flow.togglePhone();
      expect(flow.state.view, SignInView.email);
      flow.arrive(SignInStep.phoneCode);
      flow.togglePhone();
      expect(flow.state.view, SignInView.email);
    });

    test('forgot password carries the address over', () {
      flow.email.text = ' meera@school.edu ';
      flow.openForgot();
      expect(flow.state.step, SignInStep.forgotPassword);
      expect(flow.forgotEmail.text, 'meera@school.edu');
    });

    test('language is remembered', () {
      flow.setLang(AppLocale.ta);
      expect(flow.state.lang, AppLocale.ta);
      expect(memory.values[BrowserSignInMemory.langKey], 'ta');
    });
  });

  group('email', () {
    test('sign in validates, then hands over to the auth bloc', () {
      expect(flow.submitEmail(), isFalse);
      expect(flow.state.errorOf(SignInField.email), AuthMessage.errEmail);
      expect(flow.state.errorOf(SignInField.password), AuthMessage.errPassIn);
      final firstTick = flow.state.errors[SignInField.email]!.tick;
      flow.submitEmail();
      expect(flow.state.errors[SignInField.email]!.tick, isNot(firstTick));

      flow.clearError(SignInField.email);
      expect(flow.state.errorOf(SignInField.email), isNull);

      flow.email.text = 'meera@school.edu';
      flow.password.text = 'secret';
      expect(flow.submitEmail(), isTrue);
      expect(flow.state.busy, SignInAction.signIn);
      expect(flow.state.errors, isEmpty);
    });

    test('creating an account registers and moves to Check your inbox', () async {
      flow.selectMode(true);
      flow.name.text = 'Meera Iyer';
      flow.email.text = 'meera@gmail.com';
      flow.password.text = '12345678';
      expect(flow.submitEmail(), isFalse);
      await pumpEventQueue();
      expect(links.calls, ['register Meera Iyer meera@gmail.com 12345678']);
      expect(flow.state.step, SignInStep.verifyEmail);
      expect(flow.state.sentTo, 'meera@gmail.com');
      expect(flow.state.busy, isNull);
      expect(memory.values[BrowserSignInMemory.sentToKey], 'meera@gmail.com');
      expect(flow.secondsLeftFor(Resend.verify), 30);
    });

    test('an address that already has an account says so under the field', () async {
      links.failWith = ApiException('email already exists', statusCode: 400);
      flow.selectMode(true);
      flow.name.text = 'Meera';
      flow.email.text = 'meera@school.edu';
      flow.password.text = '12345678';
      flow.submitEmail();
      await pumpEventQueue();
      expect(flow.state.step, SignInStep.createAccount);
      expect(flow.state.errorOf(SignInField.email), AuthMessage.errEmailTaken);
    });

    test('offline while creating shows under the button', () async {
      links.failWith = offline();
      flow.selectMode(true);
      flow.name.text = 'Meera';
      flow.email.text = 'meera@school.edu';
      flow.password.text = '12345678';
      flow.submitEmail();
      await pumpEventQueue();
      expect(flow.state.errorOf(SignInField.form), AuthMessage.errOffline);
    });
  });

  group('auth bloc states', () {
    final user = TarkloUser(id: 'u1', firstName: 'Meera', lastName: 'Iyer', email: 'meera@school.edu', role: 'teacher');

    test('a wrong password lands under the password field', () {
      flow.email.text = 'meera@school.edu';
      flow.password.text = 'nope';
      flow.submitEmail();
      flow.onAuthState(Loading());
      expect(flow.state.busy, SignInAction.signIn);
      expect(flow.onAuthState(AuthFailure('invalid email or password')), isNull);
      expect(flow.state.busy, isNull);
      expect(flow.state.errorOf(SignInField.password), AuthMessage.errCredentials);
    });

    test('signed in routes as the loading page does', () {
      flow.password.text = 'secret';
      expect(flow.onAuthState(AuthSignedInAsTeacher(user: user, teacher: Teacher.fromUser(user))), '/home');
      expect(flow.state.done, SignInAction.signIn);
      expect(flow.password.text, isEmpty);
      expect(flow.onAuthState(AuthSignedInAsStudent(user: user, student: Student.fromUser(user))), '/student');
      expect(flow.onAuthState(AuthSignedInAsAnonymous(user)), '/choose-role');
    });

    test('Google started from its own web button still shows busy and failures', () {
      flow.onAuthState(Loading());
      expect(flow.state.busy, SignInAction.google);
      flow.onAuthState(AuthFailure('invalid Google ID token'));
      expect(flow.state.errorOf(SignInField.google), AuthMessage.errGoogle);
    });

    test('an account created elsewhere still lands on Check your inbox', () {
      flow.onAuthState(EmailAccountCreationSuccess('meera@school.edu'));
      expect(flow.state.step, SignInStep.verifyEmail);
      expect(flow.state.sentTo, 'meera@school.edu');
    });
  });

  group('Check your inbox', () {
    setUp(() async {
      flow.selectMode(true);
      flow.name.text = 'Meera';
      flow.email.text = 'meera@school.edu';
      flow.password.text = '12345678';
      flow.submitEmail();
      await pumpEventQueue();
      links.calls.clear();
    });

    test("I've verified signs in with what they typed", () {
      expect(flow.beginVerified(hasSession: false), VerifiedPlan.signIn);
      expect(flow.state.busy, SignInAction.verified);
    });

    test("without the password it restores a session, or goes to sign in", () {
      flow.password.clear();
      expect(flow.beginVerified(hasSession: true), VerifiedPlan.check);
      flow.onAuthState(AuthNotSignedIn());
      expect(flow.beginVerified(hasSession: false), VerifiedPlan.none);
      expect(flow.state.step, SignInStep.signIn);
      expect(flow.email.text, 'meera@school.edu');
      expect(flow.state.focus, SignInField.password);
    });

    test('resend waits for the countdown, then sends and confirms with a toast', () async {
      await flow.resendVerification();
      expect(links.calls, isEmpty);
      now = now.add(const Duration(seconds: 31));
      await flow.resendVerification();
      expect(links.calls, ['resend meera@school.edu']);
      expect(flow.state.toast, AuthMessage.toastEmail);
      expect(flow.state.toastTick, 1);
      expect(flow.secondsLeftFor(Resend.verify), 30);
    });

    test('the server asking to wait sets the countdown and says so', () async {
      now = now.add(const Duration(seconds: 31));
      links.failWith = const TooSoon(45);
      await flow.resendVerification();
      expect(flow.secondsLeftFor(Resend.verify), 45);
      expect(flow.state.errorOf(SignInField.sent), AuthMessage.errTooSoon);
    });

    test('use a different email goes back to create account', () {
      flow.useOtherEmail();
      expect(flow.state.step, SignInStep.createAccount);
      expect(flow.state.focus, SignInField.email);
    });
  });

  group('forgot password', () {
    test('checks the address, sends the link and moves to Reset link sent', () async {
      flow.openForgot();
      await flow.sendResetLink();
      expect(flow.state.errorOf(SignInField.forgotEmail), AuthMessage.errEmail);
      flow.forgotEmail.text = 'meera@school.edu';
      await flow.sendResetLink();
      expect(links.calls, ['forgot meera@school.edu']);
      expect(flow.state.step, SignInStep.resetSent);
      expect(flow.state.sentTo, 'meera@school.edu');
      expect(flow.secondsLeftFor(Resend.reset), 30);

      now = now.add(const Duration(seconds: 30));
      await flow.resendReset();
      expect(links.calls.last, 'forgot meera@school.edu');
      expect(flow.state.toast, AuthMessage.toastEmail);

      flow.backToSignIn();
      expect(flow.state.step, SignInStep.signIn);
    });

    test('offline stays on the step with the error under the field', () async {
      links.failWith = offline();
      flow.openForgot();
      flow.forgotEmail.text = 'meera@school.edu';
      await flow.sendResetLink();
      expect(flow.state.step, SignInStep.forgotPassword);
      expect(flow.state.errorOf(SignInField.forgotEmail), AuthMessage.errOffline);
    });
  });

  group('phone', () {
    test('checks the number and code, then says plainly that phone sign-in is not ready', () {
      flow.togglePhone();
      flow.phone.text = '98765';
      flow.sendCode();
      expect(flow.state.errorOf(SignInField.phone), AuthMessage.errPhone);
      flow.phone.text = '98765 43210';
      flow.sendCode();
      expect(flow.state.errorOf(SignInField.phone), isNull);
      expect(flow.state.noticeTick, 1);
      expect(flow.state.step, SignInStep.signIn);

      flow.arrive(SignInStep.phoneCode);
      flow.code.text = '123';
      flow.submitCode();
      expect(flow.state.errorOf(SignInField.code), AuthMessage.errCode);
      flow.code.text = '123456';
      flow.submitCode();
      expect(flow.state.noticeTick, 2);
      flow.resendCode();
      expect(flow.state.noticeTick, 3);

      flow.changeNumber();
      expect(flow.state.view, SignInView.phone);
      expect(flow.code.text, isEmpty);
    });
  });
}
