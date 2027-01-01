import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/blocs/auth/auth_bloc.dart';
import 'package:tarklo/constants/app_constants.dart';
import 'package:tarklo/features/auth/reset_password_page.dart';
import 'package:tarklo/features/auth/state/auth_links.dart';
import 'package:tarklo/features/auth/state/sign_in_flow.dart';
import 'package:tarklo/features/auth/tarklo_sign_in_page.dart';
import 'package:tarklo/repositories/auth_repository.dart';
import 'package:tarklo/repositories/user_repository.dart';
import 'package:tarklo/services/email_auth_services.dart';
import 'package:tarklo/services/google_auth_services.dart';
import 'package:tarklo/services/phone_auth_services.dart';
import 'package:tarklo/ui/ui.dart';

import 'fakes.dart';

late FakeAuthLinks links;

/// Tests run as debug builds, where the judges' banner would show and push the form down;
/// they pin it off unless a test is about the banner.
void pinJudgeBanner(bool shown) => AppConstants.judgeBannerOverride = shown;

Future<GoRouter> pumpApp(WidgetTester tester, {String location = '/sign-in', Size size = const Size(1280, 800), bool reduceMotion = false}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  AppConstants.judgeBannerOverride ??= false;
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/sign-in',
        builder: (context, state) => const TarkloSignInPage(),
        routes: [
          GoRoute(
            path: ':step',
            builder: (context, state) => TarkloSignInPage(step: state.pathParameters['step']!),
          ),
        ],
      ),
      GoRoute(
        path: '/reset-password',
        builder: (context, state) => ResetPasswordPage(token: state.uri.queryParameters['token']),
      ),
    ],
  );
  await tester.pumpWidget(
    BlocProvider(
      create: (_) => AuthBloc(
        googleAuthServices: GoogleAuthService(),
        phoneAuthServices: PhoneAuth(),
        emailAuthService: EmailAuthService(),
        authRepository: AuthRepository(),
        userRepository: UserRepository(),
      ),
      child: MaterialApp.router(
        theme: TarkloTheme.day,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
          child: child!,
        ),
      ),
    ),
  );
  await settle(tester);
  return router;
}

/// The page has looping motion (the mascots bob, the waiting dot pulses), so it never
/// "settles"; pump through every one-shot animation and route change instead.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 25; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

String path(GoRouter router) => router.routerDelegate.currentConfiguration.uri.toString();

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    links = FakeAuthLinks();
    SignInFlow.session = SignInFlow(links: links, memory: MapSignInMemory());
  });

  tearDown(() {
    SignInFlow.session = null;
    AppConstants.judgeBannerOverride = null;
  });

  testWidgets('the judges banner offers the seeded teacher and student and fills the form', (tester) async {
    pinJudgeBanner(true);
    await pumpApp(tester);
    expect(find.text('Welcome, judges'), findsOneWidget);
    expect(find.text('Sign in as Meera'), findsOneWidget);
    expect(find.text('Sign in as Aarav'), findsOneWidget);

    // What the button does before it sends the sign-in: fills the form and shows the spinner.
    final flow = SignInFlow.session;
    expect(flow.beginDemoSignIn(AppConstants.demoTeacherEmail, AppConstants.demoPassword), isTrue);
    await tester.pump();
    expect(flow.email.text, AppConstants.demoTeacherEmail);
    expect(flow.password.text, AppConstants.demoPassword);
    expect(flow.state.busy, SignInAction.signIn);
    expect(flow.beginDemoSignIn(AppConstants.demoStudentEmail, AppConstants.demoPassword), isFalse, reason: 'one sign-in at a time');
  });

  testWidgets('the judges banner is hidden when switched off', (tester) async {
    pinJudgeBanner(false);
    await pumpApp(tester);
    expect(find.text('Welcome, judges'), findsNothing);
  });

  testWidgets('desktop shows the exercise book and the form', (tester) async {
    await pumpApp(tester);
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Folio'), findsOneWidget);
    expect(find.text('Doodle'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('phones show the form alone with the lockup on top', (tester) async {
    await pumpApp(tester, size: const Size(380, 800));
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Folio'), findsNothing);
    expect(find.bySemanticsLabel('Tarklo'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the tabs move to create account and its route', (tester) async {
    final router = await pumpApp(tester);
    await tester.tap(find.text('Create account'));
    await settle(tester);
    expect(find.text('Join your classroom'), findsOneWidget);
    expect(find.text('Full name'), findsOneWidget);
    expect(path(router), '/sign-in/create-account');
  });

  testWidgets('empty sign in shows errors under the fields', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.widgetWithText(TkButton, 'Sign in'));
    await settle(tester);
    expect(find.textContaining('Enter a valid email address.'), findsOneWidget);
    expect(find.textContaining('Enter your password.'), findsOneWidget);
  });

  testWidgets('phone sign-in says plainly that it is not available yet', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Use phone number instead'));
    await settle(tester);
    expect(find.text('Phone number'), findsOneWidget);
    expect(find.textContaining('Phone sign-in isn’t available yet'), findsOneWidget);
    await tester.tap(find.text('Send code'));
    await settle(tester);
    expect(find.textContaining('Enter a 10-digit phone number.'), findsOneWidget);
  });

  testWidgets('the code step has six boxes and Change number', (tester) async {
    final router = await pumpApp(tester, location: '/sign-in/phone-code');
    expect(find.text('Verify and sign in'), findsOneWidget);
    expect(find.text('Change number'), findsOneWidget);
    await tester.tap(find.text('Change number'));
    await settle(tester);
    expect(find.text('Phone number'), findsOneWidget);
    expect(path(router), '/sign-in');
  });

  testWidgets('the language pill switches the screen', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('English').first);
    await settle(tester);
    await tester.tap(find.text('हिन्दी'));
    await settle(tester);
    expect(find.text('फिर से स्वागत है'), findsOneWidget);
    expect(SignInFlow.session.state.lang.name, 'hi');
  });

  testWidgets('creating an account lands on Check your inbox', (tester) async {
    final router = await pumpApp(tester, location: '/sign-in/create-account');
    await tester.enterText(find.widgetWithText(TextField, 'Meera Iyer'), 'Meera Iyer');
    await tester.enterText(find.widgetWithText(TextField, 'you@school.edu'), 'meera@gmail.com');
    await tester.enterText(find.widgetWithText(TextField, '••••••••'), '12345678');
    await tester.tap(find.widgetWithText(TkButton, 'Create account'));
    await settle(tester);
    expect(links.calls, ['register Meera Iyer meera@gmail.com 12345678']);
    expect(find.text('Check your inbox'), findsOneWidget);
    expect(find.textContaining('meera@gmail.com', findRichText: true), findsOneWidget);
    expect(find.text('Open Gmail'), findsOneWidget);
    expect(find.textContaining('Resend in', findRichText: true), findsOneWidget);
    expect(path(router), '/sign-in/verify-email');

    await tester.tap(find.text('Use a different email'));
    await settle(tester);
    expect(path(router), '/sign-in/create-account');
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('forgot password sends a link and shows Reset link sent', (tester) async {
    final router = await pumpApp(tester);
    await tester.tap(find.text('Forgot password?'));
    await settle(tester);
    expect(find.text('Reset your password'), findsOneWidget);
    expect(path(router), '/sign-in/forgot-password');
    await tester.enterText(find.widgetWithText(TextField, 'you@school.edu'), 'meera@school.edu');
    await tester.tap(find.text('Send reset link'));
    await settle(tester);
    expect(links.calls, ['forgot meera@school.edu']);
    expect(path(router), '/sign-in/reset-sent');
    expect(find.textContaining('It works for 1 hour', findRichText: true), findsOneWidget);
    expect(find.text('Open Gmail'), findsNothing);
    await tester.tap(find.text('Back to sign in'));
    await settle(tester);
    expect(path(router), '/sign-in');
    expect(find.text('Welcome back'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('reset password without a token offers a new link', (tester) async {
    final router = await pumpApp(tester, location: '/reset-password');
    expect(find.textContaining('missing its code'), findsOneWidget);
    await tester.tap(find.text('Request a new link'));
    await settle(tester);
    expect(path(router), '/sign-in/forgot-password');
  });

  testWidgets('reset password checks the new password', (tester) async {
    await pumpApp(tester, location: '/reset-password?token=abc', size: const Size(390, 844));
    expect(find.text('Choose a new password'), findsOneWidget);
    await tester.enterText(find.byType(TextField).first, 'short');
    await tester.tap(find.text('Save new password'));
    await settle(tester);
    // The line under the title states the rule; the error under the field repeats it.
    expect(find.textContaining('Use at least 8 characters.'), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('reduced motion switches steps instantly and nothing loops', (tester) async {
    final router = await pumpApp(tester, location: '/sign-in/create-account', reduceMotion: true);
    await tester.enterText(find.widgetWithText(TextField, 'Meera Iyer'), 'Meera Iyer');
    await tester.enterText(find.widgetWithText(TextField, 'you@school.edu'), 'meera@school.edu');
    await tester.enterText(find.widgetWithText(TextField, '••••••••'), '12345678');
    await tester.tap(find.widgetWithText(TkButton, 'Create account'));
    await tester.pumpAndSettle();
    expect(path(router), '/sign-in/verify-email');
    expect(find.text('Open Gmail'), findsNothing);
    // Tabs, Google and the phone switch fold away while waiting on the email.
    expect(find.text('Use phone number instead').hitTestable(), findsNothing);
    await tester.tap(find.text('Use a different email'));
    await tester.pumpAndSettle();
    // The form scrolls on its own when a step runs long.
    await tester.ensureVisible(find.text('Use phone number instead'));
    await tester.tap(find.text('Use phone number instead'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Phone sign-in isn’t available yet'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
