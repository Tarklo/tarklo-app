import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/student/profile/student_profile_page.dart';
import 'package:tarklo/i18n/app_language.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'profile_cubit_test.dart' show SaveFileFake;
import 'profile_fakes.dart';

class _Harness {
  late GoRouter router;
  late FakeServer server;
  final saver = SaveFileFake();
  var signedOut = 0;
}

Future<_Harness> _pump(
  WidgetTester tester, {
  String location = '/student/profile',
  Size size = const Size(1280, 1000),
  Map<String, Handler>? routes,
  bool evening = false,
  bool motion = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final h = _Harness();
  h.server = FakeServer(routes ?? profileRoutes());
  final api = apiFor(h.server);
  h.router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/student/profile',
        builder: (context, state) => Scaffold(
          body: StudentProfileView(api: api, section: state.uri.queryParameters['section'], saveFile: h.saver.call, email: 'aarav@example.com', onSignOut: () => h.signedOut++),
        ),
      ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      theme: evening ? TarkloTheme.evening : TarkloTheme.day,
      routerConfig: h.router,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: !motion),
        child: child!,
      ),
    ),
  );
  if (motion) {
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  } else {
    await tester.pumpAndSettle();
  }
  return h;
}

String _uri(GoRouter r) => r.routerDelegate.currentConfiguration.uri.toString();

/// Lets "Saved" notes and toasts run out so no timers are left.
/// Lets the fake server's replies arrive without running out the "Saved" note.
Future<void> _settleRequests(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 20));
  }
}

Future<void> _drain(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
}

/// Picking Hindi, Marathi or Tamil switches the whole app's language, as it should; every test
/// starts and ends in English, and the choice is not kept in the browser.
class _NoStore implements LanguageStore {
  @override
  String? read() => null;

  @override
  void write(String code) {}
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUp(() {
    AppLanguage.store = _NoStore();
    LocaleSettings.setLocaleSync(AppLocale.en);
  });
  tearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));

  for (final size in const [Size(1440, 1000), Size(1280, 900), Size(1024, 900), Size(760, 1200), Size(380, 900)]) {
    testWidgets('lays out at ${size.width.toInt()}px', (tester) async {
      await _pump(tester, size: size);
      expect(tester.takeException(), isNull);
      expect(find.text('Profile and settings'), findsOneWidget);
      expect(find.text('Aarav Shah'), findsOneWidget);
      expect(find.text('Language and voice'), findsWidgets);
      // Every section is on the page; scroll to the last one.
      await tester.scrollUntilVisible(find.text('Download my data').first, 300, scrollable: find.byType(Scrollable).first);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Rajesh Shah', skipOffstage: false), findsNothing, reason: 'the guardian row shows relation · name');
      expect(find.text('Father · Rajesh Shah', skipOffstage: false), findsOneWidget);
      expect(find.textContaining('aren’t listed yet', skipOffstage: false), findsOneWidget);
    });
  }

  testWidgets('lays out in the Evening theme', (tester) async {
    await _pump(tester, evening: true);
    expect(tester.takeException(), isNull);
  });

  testWidgets('with motion on, entrances and section jumps run cleanly', (tester) async {
    final h = await _pump(tester, motion: true);
    await tester.tap(find.text('Family').first);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(_uri(h.router), '/student/profile?section=family');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('?section= opens on that section and the nav follows', (tester) async {
    await _pump(tester, location: '/student/profile?section=notify');
    final y = tester.getTopLeft(find.text('Notifications').last).dy;
    expect(y, lessThan(260), reason: 'scrolled to Notifications');
    final nav = tester.widget<Text>(find.text('Notifications').first);
    expect(nav.style!.fontWeight, FontWeight.w600, reason: 'the nav marks the section');
  });

  testWidgets('8 languages in their own script; picking one saves its code', (tester) async {
    final h = await _pump(tester);
    expect(find.text('English'), findsNWidgets(2));
    for (final n in ['हिन्दी', 'मराठी', 'தமிழ்', 'తెలుగు', 'বাংলা', 'ગુજરાતી', 'ಕನ್ನಡ']) {
      expect(find.text(n), findsOneWidget);
    }
    await tester.tap(find.text('தமிழ்'));
    await _settleRequests(tester);
    // Tamil is a language the app speaks, so the page follows the choice.
    expect(find.text('Saved'), findsNothing);
    expect(find.text(AppLocale.ta.strings.student.profile.shared.saved), findsOneWidget);
    expect(find.text(AppLocale.ta.strings.student.profile.page.title), findsOneWidget);
    expect(h.server.requests.last.data, {'language': 'ta'});
    await _drain(tester);
  });

  testWidgets('a language the app is not translated into saves its code and leaves the page as it is', (tester) async {
    final h = await _pump(tester);
    await tester.tap(find.text('తెలుగు'));
    await _settleRequests(tester);
    expect(find.text('Saved'), findsOneWidget);
    expect(find.text('Profile and settings'), findsOneWidget);
    expect(h.server.requests.last.data, {'language': 'te'});
    await _drain(tester);
  });

  testWidgets('a name saves when you leave the field; a bad one stays inline', (tester) async {
    final h = await _pump(tester);
    final first = find.widgetWithText(TkTextField, 'First name');
    await tester.enterText(find.descendant(of: first, matching: find.byType(EditableText)), '  ');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(find.textContaining('Add your first name'), findsOneWidget);
    expect(h.server.calls.where((c) => c.startsWith('PUT')), isEmpty);

    await tester.enterText(find.descendant(of: first, matching: find.byType(EditableText)), 'Kabir');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await _settleRequests(tester);
    expect(h.server.requests.last.data, {'firstName': 'Kabir'});
    expect(find.text('Kabir Shah'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
    await _drain(tester);
  });

  testWidgets('a switch that fails to save rolls back with an inline error', (tester) async {
    final routes = profileRoutes()..['PUT /me/settings'] = (_) => serverError();
    await _pump(tester, routes: routes);
    await tester.scrollUntilVisible(find.text('Marks and feedback'), 200, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('Marks and feedback'));
    await tester.pumpAndSettle();
    expect(find.text("Couldn't save that. Check your connection and try again."), findsOneWidget);
  });

  testWidgets('adding family shows their code, says sending is not available, and lists them', (tester) async {
    final h = await _pump(tester, location: '/student/profile?section=family');
    await tester.tap(find.widgetWithText(TkButton, 'Add'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add and get their code'));
    await tester.pumpAndSettle();
    expect(find.text('Add their name.'), findsOneWidget);
    await tester.tap(find.text('Mother'));
    await tester.enterText(find.descendant(of: find.widgetWithText(TkTextField, 'Their name'), matching: find.byType(EditableText)), 'Sunita Shah');
    await tester.enterText(find.descendant(of: find.widgetWithText(TkTextField, 'Phone or email'), matching: find.byType(EditableText)), 'sunita@example.com');
    await tester.tap(find.text('Add and get their code'));
    await tester.pumpAndSettle();
    expect(h.server.requests.last.data, {'name': 'Sunita Shah', 'relation': 'Mother', 'contact': 'sunita@example.com'});
    expect(find.text('H7K2PZ'), findsOneWidget);
    expect(find.text('Ask them to enter this in Tarklo.'), findsOneWidget);
    expect(find.textContaining('can’t send it'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Mother · Sunita Shah'), findsOneWidget);
    expect(find.text('Waiting for their code'), findsOneWidget);
  });

  testWidgets('removing family asks first', (tester) async {
    final h = await _pump(tester, location: '/student/profile?section=family');
    await tester.tap(find.widgetWithText(TkButton, 'Remove'));
    await tester.pumpAndSettle();
    expect(find.text('Remove Rajesh Shah?'), findsOneWidget);
    await tester.tap(find.widgetWithText(TkButton, 'Cancel'));
    await tester.pumpAndSettle();
    expect(h.server.calls.where((c) => c.startsWith('DELETE')), isEmpty);
    await tester.tap(find.widgetWithText(TkButton, 'Remove'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TkButton, 'Remove').last);
    await tester.pumpAndSettle();
    expect(h.server.calls, contains('DELETE /me/guardians/1'));
    expect(find.text('Father · Rajesh Shah'), findsNothing);
    expect(find.text('No one added yet.'), findsOneWidget);
    await _drain(tester);
  });

  testWidgets('Download my data saves the file; Sign out signs out', (tester) async {
    final h = await _pump(tester, location: '/student/profile?section=account');
    await tester.tap(find.widgetWithText(TkButton, 'Download my data'));
    await _settleRequests(tester);
    expect(h.saver.name, startsWith('tarklo-my-data-'));
    expect(find.text('Saved to Downloads.'), findsOneWidget);
    await tester.tap(find.widgetWithText(TkButton, 'Sign out'));
    expect(h.signedOut, 1);
    await _drain(tester);
  });

  testWidgets('a failed load says so and offers Try again', (tester) async {
    var fail = true;
    final routes = profileRoutes();
    final ok = routes['GET /me/settings']!;
    routes['GET /me/settings'] = (o) => fail ? serverError() : ok(o);
    await _pump(tester, routes: routes);
    expect(find.text("Couldn't load your settings. Check your connection and try again."), findsOneWidget);
    fail = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Aarav Shah'), findsOneWidget);
  });
}
