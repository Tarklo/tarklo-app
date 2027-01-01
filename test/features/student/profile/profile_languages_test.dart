import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/profile/profile_fields.dart';
import 'package:tarklo/features/student/profile/state/profile_cubit.dart';
import 'package:tarklo/features/student/profile/student_profile_page.dart';
import 'package:tarklo/features/student/profile/widgets/family_section.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../doodle_home/language_check.dart';
import 'profile_cubit_test.dart' show SaveFileFake;
import 'profile_fakes.dart';

Future<FakeServer> _pump(WidgetTester tester, Size size, {String location = '/student/profile', Map<String, Handler>? routes}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final server = FakeServer(routes ?? profileRoutes());
  final api = apiFor(server);
  final saver = SaveFileFake();
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/student/profile',
        builder: (context, state) => Scaffold(
          body: StudentProfileView(api: api, section: state.uri.queryParameters['section'], saveFile: saver.call, email: 'aarav@example.com', onSignOut: () {}),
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
  return server;
}

/// Profile and settings in Hindi, Marathi and Tamil: the lines built in code, and every section
/// pumped on a desktop and a phone, including the family steps.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final lang in AppLocale.values) {
    test('the lines built in code read whole in ${lang.name}', () {
      inLanguage(lang);
      final guardian = Guardian.fromJson(const {
        'id': 1,
        'name': 'Rajesh Shah',
        'relation': 'Father',
        'contact': '+91 98000 00210',
        'code': 'K4X92Q',
        'linked': true,
        'createdAt': '2026-11-01T10:00:00Z',
      });
      final lines = <String>[
        for (final s in ProfileSection.values) s.label,
        for (final s in DoodleSpeed.values) speedLabel(s),
        for (final b in boardChoices('MP Board')) boardLabel(b),
        for (final r in relations) relationLabel(r),
        relationLabel('Aunt'),
        guardianTitle(guardian),
        validateFirstName('')!,
        validateFirstName('x' * 61)!,
        validateLastName('x' * 61)!,
        validateClassmateName('')!,
        validateClassmateName('x' * 41)!,
        validatePhone('abc')!,
        validatePhone('12345')!,
        validatePhone('1234567890123456')!,
        ProfileCubit.loadErrorText,
        ProfileCubit.saveErrorText,
        ProfileCubit.guardiansErrorText,
        ProfileCubit.addErrorText,
        ProfileCubit.removeErrorText,
        ProfileCubit.exportErrorText,
      ];
      lines.forEach(expectWhole);
      expect(validateFirstName('x' * 61), validateLastName('x' * 61), reason: 'the same line for the same problem');
      expect(boardLabel('CBSE'), 'CBSE');
      expect(boardLabel('MP Board'), 'MP Board', reason: 'a board nobody translated is shown as it was stored');
      expect(relationLabel('Aunt'), 'Aunt');
    });
  }

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final (name, size) in languageSizes) {
      testWidgets('shows every section in ${lang.name} on $name', (tester) async {
        inLanguage(lang);
        final l = lang.strings.student.profile;
        final problems = await problemsIn(() async {
          await _pump(tester, Size(size.width, 6000));
          expect(find.text(l.page.title), findsOneWidget);
          for (final title in [l.sections.profile, l.sections.language, l.sections.notify, l.sections.family, l.sections.privacy, l.sections.account]) {
            expect(find.text(title), findsWidgets, reason: title);
          }
          expect(find.text(l.language.title), findsWidgets);
          expect(find.text(l.language.speeds.normal), findsOneWidget);
          expect(find.text(l.language.englishLines), findsOneWidget);
          expect(find.text(l.notify.newHomework), findsOneWidget);
          expect(find.text(l.notify.quiet), findsOneWidget);
          expect(find.text(l.privacy.teacherChats), findsOneWidget);
          expect(find.text(l.sees.teachers), findsOneWidget);
          expect(find.text(l.details.firstName), findsOneWidget);
          expect(find.text(l.details.board), findsOneWidget);
          expect(find.text(l.family.list.weekly), findsOneWidget);
          expect(find.text(l.account.thisDevice), findsOneWidget);
          expect(find.text(l.account.download), findsWidgets);
          expect(find.text('Profile and settings'), findsNothing);
          expect(find.text('Teachers can read my Doodle chats'), findsNothing);
        });
        expect(problems, isEmpty);
      });

      testWidgets('adds and removes family in ${lang.name} on $name', (tester) async {
        inLanguage(lang);
        final l = lang.strings.student.profile;
        final problems = await problemsIn(() async {
          final server = await _pump(tester, Size(size.width, 2400), location: '/student/profile?section=family');
          expect(find.text(l.family.list.relations.father), findsNothing, reason: 'the list shows the relation with the name');
          expect(find.text('${l.family.list.relations.father} · Rajesh Shah'), findsOneWidget);
          await tester.tap(find.widgetWithText(TkButton, l.family.list.add));
          await tester.pumpAndSettle();
          expect(find.text(l.family.form.title), findsOneWidget);
          await tester.tap(find.text(l.family.form.addGetCode));
          await tester.pumpAndSettle();
          expect(find.text(l.family.form.nameRequired), findsOneWidget);
          await tester.tap(find.text(l.family.list.relations.mother));
          await tester.enterText(find.descendant(of: find.widgetWithText(TkTextField, l.family.form.theirName), matching: find.byType(EditableText)), 'Sunita Shah');
          await tester.enterText(find.descendant(of: find.widgetWithText(TkTextField, l.family.form.phoneOrEmail), matching: find.byType(EditableText)), 'sunita@example.com');
          await tester.tap(find.text(l.family.form.addGetCode));
          await tester.pumpAndSettle();
          expect(server.requests.last.data, {
            'name': 'Sunita Shah',
            'relation': 'Mother',
            'contact': 'sunita@example.com',
          }, reason: 'the relation is stored in English whatever the language');
          expect(find.text('H7K2PZ'), findsOneWidget);
          expect(find.text(l.family.code.askEnter), findsOneWidget);
          expect(find.text(l.family.code.cantSend(contact: 'sunita@example.com')), findsOneWidget);
          await tester.tap(find.text(l.family.code.done));
          await tester.pumpAndSettle();
          expect(find.text('${l.family.list.relations.mother} · Sunita Shah'), findsOneWidget);
          expect(find.text(l.family.list.waitingCode), findsOneWidget);
          await tester.tap(find.widgetWithText(TkButton, l.family.list.remove).first);
          await tester.pumpAndSettle();
          expect(find.text(l.family.removal.title(name: 'Rajesh Shah')), findsOneWidget);
          expect(find.text(l.family.removal.body), findsOneWidget);
          await tester.pump(const Duration(seconds: 3));
        });
        expect(problems, isEmpty);
      });
    }

    testWidgets('a failed load and a bad name read in ${lang.name}', (tester) async {
      inLanguage(lang);
      final l = lang.strings.student.profile;
      final problems = await problemsIn(() async {
        await _pump(tester, const Size(1280, 1000), routes: {'GET /me/settings': (_) => serverError(), 'GET /me/guardians': (_) => <Object?>[]});
        expect(find.text(l.errors.load), findsOneWidget);
      });
      expect(problems, isEmpty);

      await _pump(tester, const Size(1280, 1000));
      final first = find.widgetWithText(TkTextField, l.details.firstName);
      await tester.enterText(find.descendant(of: first, matching: find.byType(EditableText)), '  ');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(find.text(l.validation.firstNameRequired), findsOneWidget);
    });
  }
}
