import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/teacher_profile/teacher_profile_page.dart';
import 'package:tarklo/features/teacher_profile/widgets/teacher_parts.dart' show SelectField;
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'fakes.dart';

class _Harness {
  late FakeServer server;
  var signedOut = 0;
  final links = <String>[];
}

Future<_Harness> _pump(WidgetTester tester, {String location = '/profile', Size size = const Size(1280, 1000), Map<String, Handler>? routes}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  _semantics?.dispose();
  _semantics = tester.ensureSemantics();
  final h = _Harness();
  h.server = FakeServer(routes ?? teacherRoutes());
  final api = apiFor(h.server);
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/profile',
        builder: (context, state) => Scaffold(
          body: TeacherProfileView(
            api: api,
            section: state.uri.queryParameters['section'],
            email: 'meera@example.com',
            userId: 't1',
            subjects: const ['Physics'],
            onSignOut: () => h.signedOut++,
            sendPasswordLinkTo: (email) async => h.links.add(email),
            saveFile: (bytes, name, mime) async => name,
          ),
        ),
      ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      theme: TarkloTheme.day,
      routerConfig: router,
      builder: (context, child) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
    ),
  );
  await tester.pumpAndSettle();
  return h;
}

/// Semantics are on so tests can find things by their screen-reader label.
SemanticsHandle? _semantics;

/// Lets "Saved" notes and toasts run out so no timers are left, then turns semantics off.
Future<void> _drain(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 4));
  await tester.pumpAndSettle();
  _semantics?.dispose();
  _semantics = null;
}

/// The text field under a label.
Finder _field(String label) => find.descendant(
  of: find.ancestor(of: find.text(label), matching: find.byType(TkTextField)).first,
  matching: find.byType(EditableText),
);

Future<void> _tap(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.pumpAndSettle();
  await tester.tap(f);
  await tester.pump(const Duration(milliseconds: 50));
}

Finder _checkbox(String label) => find.descendant(of: find.bySemanticsLabel(label), matching: find.byType(Checkbox));

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUp(() => LocaleSettings.setLocaleSync(AppLocale.en));
  tearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));

  testWidgets('shows the page, its eight sections and what the server holds', (tester) async {
    await _pump(tester);
    final tp = AppLocale.en.strings.teacherProfile;
    expect(find.text('Profile and settings'), findsOneWidget);
    for (final label in ['Profile', 'Teaching', 'Folio', 'Notifications', 'Plan and billing', 'School', 'Sign-in and devices', 'Your data']) {
      expect(find.text(label), findsWidgets, reason: label);
    }
    expect(find.text('Meera Iyer'), findsWidgets);
    expect(find.text('Physics'), findsWidgets);
    expect(find.text(tp.folio.introTitle), findsOneWidget);
    expect(tester.widget<EditableText>(_field('First name')).controller.text, 'Meera');
    expect(tester.widget<EditableText>(_field('A line for students and parents')).controller.text, 'Physics, Classes 9 and 10.');
    await _drain(tester);
  });

  testWidgets('a field saves when you leave it, with only that field in the request', (tester) async {
    final h = await _pump(tester);
    await tester.tap(_field('Name students see'));
    await tester.enterText(_field('Name students see'), 'Ms Iyer');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump(const Duration(milliseconds: 100));
    expect(h.server.settingsPuts.single, {
      'teacher': {'displayName': 'Ms Iyer'},
    });
    expect(find.text('Saved'), findsWidgets);
    await _drain(tester);
  });

  testWidgets('a suggested name is one tap', (tester) async {
    final h = await _pump(tester);
    await tester.tap(find.text('Meera ma’am'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(h.server.settingsPuts.single, {
      'teacher': {'displayName': 'Meera ma’am'},
    });
    await _drain(tester);
  });

  testWidgets('a bad phone number is explained under the field and nothing is sent', (tester) async {
    final h = await _pump(tester);
    await tester.tap(_field('Phone'));
    await tester.enterText(_field('Phone'), '98abc');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(AppLocale.en.strings.teacherProfile.profile.phoneChars), findsOneWidget);
    expect(h.server.settingsPuts, isEmpty);
    await _drain(tester);
  });

  testWidgets('choosing a Folio language, a voice speed and a switch each save on their own', (tester) async {
    final h = await _pump(tester);
    await _tap(tester, find.text('Hinglish'));
    await _tap(tester, find.text('Faster'));
    await _tap(tester, find.text('Group student doubts into themes'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(h.server.settingsPuts, [
      {
        'teacher': {
          'folio': {'language': 'hinglish'},
        },
      },
      {
        'teacher': {
          'folio': {'voiceSpeed': 'faster'},
        },
      },
      {
        'teacher': {
          'folio': {'groupDoubts': false},
        },
      },
    ]);
    await _drain(tester);
  });

  testWidgets('read back before every change is shown on and cannot be changed', (tester) async {
    final h = await _pump(tester);
    await _tap(tester, find.text('Read back before every change'));
    expect(h.server.settingsPuts, isEmpty);
    await _drain(tester);
  });

  testWidgets('a notification checkbox saves just its own route; account and billing are locked on', (tester) async {
    final h = await _pump(tester);
    await tester.ensureVisible(find.text('Doubts digest'));
    await tester.pumpAndSettle();
    final box = _checkbox('Homework handed in by email');
    await tester.ensureVisible(box);
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(box).value, isFalse);
    await tester.tap(box);
    await tester.pump(const Duration(milliseconds: 100));
    expect(h.server.settingsPuts.single, {
      'teacher': {
        'notifications': {
          'channels': {
            'homeworkHandedIn': {'email': true},
          },
        },
      },
    });
    expect(find.text('Required'), findsNWidgets(2));
    expect(tester.widget<Checkbox>(_checkbox('Account and security in Tarklo')).onChanged, isNull);
    await _drain(tester);
  });

  testWidgets('the digest time, weekly day and quiet hours save too', (tester) async {
    final h = await _pump(tester);
    await _tap(tester, find.widgetWithText(SelectField, 'Sunday, 6 pm'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Monday, 7 am'));
    await tester.pump(const Duration(milliseconds: 100));
    await _tap(tester, find.text('Quiet hours'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(h.server.settingsPuts, [
      {
        'teacher': {
          'notifications': {'weeklyDay': 'monday'},
        },
      },
      {
        'teacher': {
          'notifications': {'quietHours': false},
        },
      },
    ]);
    await _drain(tester);
  });

  testWidgets('adding and removing a subject saves the list on the teacher profile', (tester) async {
    final h = await _pump(tester);
    await _tap(tester, find.text('Add subject'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(EditableText).last, 'Chemistry (Class 10)');
    await tester.tap(find.text('Add').last);
    await tester.pumpAndSettle();
    expect(h.server.requests.last.path, '/users/t1/teacher-profile');
    expect(h.server.requests.last.data, {
      'subjects': ['Physics', 'Chemistry (Class 10)'],
    });
    expect(find.text('Chemistry (Class 10)'), findsOneWidget);
    await _drain(tester);
  });

  testWidgets('picking a language switches the whole app at once and saves it', (tester) async {
    final h = await _pump(tester);
    await _tap(tester, find.widgetWithText(SelectField, 'English'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.textContaining('मराठी'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(LocaleSettings.currentLocale, AppLocale.mr);
    expect(find.text('प्रोफाइल आणि सेटिंग्ज'), findsOneWidget);
    expect(find.text('Profile and settings'), findsNothing);
    expect(h.server.settingsPuts.single, {'language': 'mr'});
    await _drain(tester);
  });

  testWidgets('Hinglish keeps the app in English', (tester) async {
    final h = await _pump(tester);
    await _tap(tester, find.widgetWithText(SelectField, 'English'));
    await tester.pump(const Duration(milliseconds: 400));
    // The open menu is in the overlay, ahead of the page: the first match is its item, not the Folio tab.
    await tester.tap(find.text('Hinglish').first);
    await tester.pump(const Duration(milliseconds: 400));
    expect(LocaleSettings.currentLocale, AppLocale.en);
    expect(h.server.settingsPuts.single, {'language': 'hinglish'});
    await _drain(tester);
  });

  testWidgets('billing and school say they are not connected: no plan, price or invoice is made up', (tester) async {
    await _pump(tester);
    final tp = AppLocale.en.strings.teacherProfile;
    await tester.ensureVisible(find.text(tp.billing.soonTitle));
    await tester.pumpAndSettle();
    expect(find.text(tp.billing.soonTitle), findsOneWidget);
    expect(find.text(tp.school.soonTitle), findsOneWidget);
    expect(find.textContaining('₹'), findsNothing);
    expect(find.text('Soon'), findsWidgets);
    await _drain(tester);
  });

  testWidgets('the password link goes to the signed-in email; Sign out signs out', (tester) async {
    final h = await _pump(tester);
    await _tap(tester, find.text('Email me a link'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(h.links, ['meera@example.com']);
    await _tap(tester, find.text('Sign out'));
    expect(h.signedOut, 1);
    await _drain(tester);
  });

  testWidgets('Download my data fetches the export', (tester) async {
    final h = await _pump(tester);
    await _tap(tester, find.text('Download'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(h.server.calls, contains('GET /me/export'));
    await _drain(tester);
  });

  testWidgets('a section in the address opens there', (tester) async {
    await _pump(tester, location: '/profile?section=folio');
    final top = tester.getTopLeft(find.text(AppLocale.en.strings.teacherProfile.folio.introTitle)).dy;
    expect(top, inInclusiveRange(0, 700));
    await _drain(tester);
  });

  testWidgets('a failed load offers Try again', (tester) async {
    var fail = true;
    final h = await _pump(tester, routes: {...teacherRoutes(), 'GET /me/settings': (o) => fail ? serverError() : teacherSettingsJson()});
    expect(find.text(AppLocale.en.strings.teacherProfile.page.loadError), findsOneWidget);
    fail = false;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Meera Iyer'), findsWidgets);
    expect(h.server.calls.where((c) => c == 'GET /me/settings'), hasLength(2));
    await _drain(tester);
  });

  testWidgets('on a phone the sections are a row of chips and nothing overflows', (tester) async {
    await _pump(tester, size: const Size(400, 900));
    expect(find.text('Profile and settings'), findsOneWidget);
    expect(find.text('Sign-in and devices'), findsWidgets);
    expect(tester.takeException(), isNull);
    await _drain(tester);
  });

  testWidgets('it reads in Hindi, Marathi and Tamil without overflow', (tester) async {
    for (final lang in [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
      LocaleSettings.setLocaleSync(lang);
      await _pump(tester, size: const Size(1280, 1000));
      expect(find.text(lang.strings.teacherProfile.page.title), findsOneWidget, reason: lang.name);
      await tester.ensureVisible(find.text(lang.strings.teacherProfile.data.title).last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: lang.name);
      await _drain(tester);
    }
  });
}
