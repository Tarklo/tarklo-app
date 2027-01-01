import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/blocs/auth/auth_bloc.dart';
import 'package:tarklo/features/shell/app_shell.dart';
import 'package:tarklo/features/shell/student_shell.dart';
import 'package:tarklo/features/shell/teacher_shell.dart';
import 'package:tarklo/i18n/app_language.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/models/students.dart';
import 'package:tarklo/models/tarklo_user.dart';
import 'package:tarklo/models/teacher.dart';
import 'package:tarklo/repositories/api_client.dart';
import 'package:tarklo/repositories/auth_repository.dart';
import 'package:tarklo/repositories/user_repository.dart';
import 'package:tarklo/services/email_auth_services.dart';
import 'package:tarklo/services/google_auth_services.dart';
import 'package:tarklo/services/phone_auth_services.dart';
import 'package:tarklo/ui/ui.dart';

import '../../ui/language_setup.dart';

/// An auth bloc that is already signed in (or not), so the shell has a person to show.
class _Bloc extends AuthBloc {
  _Bloc([AuthState? state])
    : super(
        googleAuthServices: GoogleAuthService(),
        phoneAuthServices: PhoneAuth(),
        emailAuthService: EmailAuthService(),
        authRepository: AuthRepository(),
        userRepository: UserRepository(),
      ) {
    if (state != null) emit(state);
  }
}

TarkloUser _user(String role) => TarkloUser(id: '1', firstName: 'Meera', lastName: 'Iyer', email: 'meera@example.com', role: role);

/// Answers the bell's request with [feed], or fails it when [feed] is null.
class _Server implements HttpClientAdapter {
  _Server(this.feed);

  final Object? feed;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    if (feed == null) throw DioException.connectionError(requestOptions: options, reason: 'offline');
    return ResponseBody.fromString(
      jsonEncode(feed),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

final _news = {
  'unread': 2,
  'items': [
    {
      'id': 1,
      'kind': 'submission',
      'title': 'Aarav handed in Ohm quiz',
      'link': '/classes',
      'read': false,
      'createdAt': DateTime.now().subtract(const Duration(minutes: 12)).toUtc().toIso8601String(),
    },
  ],
};

Future<GoRouter> pumpShell(WidgetTester tester, {required bool teacher, required Size size, bool signedIn = true, Object? feed = const {'unread': 0, 'items': <Object>[]}}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  ApiClient.instance.dio.httpClientAdapter = _Server(feed);
  final role = teacher ? 'teacher' : 'student';
  final bloc = _Bloc(
    !signedIn
        ? null
        : teacher
        ? AuthSignedInAsTeacher(user: _user(role), teacher: Teacher.fromUser(_user(role)))
        : AuthSignedInAsStudent(user: _user(role), student: Student.fromUser(_user(role))),
  );
  addTearDown(bloc.close);
  Widget page(String name) => Center(child: Text('page $name'));
  final router = GoRouter(
    initialLocation: teacher ? '/home' : '/student',
    routes: [
      ShellRoute(
        builder: (context, state, child) => teacher ? TeacherShell(location: state.uri.path, child: child) : StudentShell(location: state.uri.path, child: child),
        routes: [
          for (final p in [
            '/home',
            '/classes',
            '/doubts',
            '/banks',
            '/papers',
            '/folio',
            '/reports',
            '/profile',
            '/student',
            '/student/homework',
            '/student/classes',
            '/student/progress',
            '/student/doodle',
            '/student/doubts',
            '/student/profile',
          ])
            GoRoute(
              path: p,
              pageBuilder: (_, _) => NoTransitionPage(child: page(p)),
            ),
        ],
      ),
    ],
  );
  await tester.pumpWidget(
    BlocProvider<AuthBloc>.value(
      value: bloc,
      child: MaterialApp.router(
        theme: TarkloTheme.day,
        routerConfig: router,
        builder: (context, child) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

/// Takes the shell down, so the bell's two-minute timer stops before the test ends.
Future<void> leave(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 7));
}

Future<void> openAccount(WidgetTester tester) async {
  await tester.tap(find.byType(AccountAvatarMenu));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  useLanguages();

  const desktop = Size(1280, 800);
  const phone = Size(380, 800);

  group('the teacher shell in English', () {
    testWidgets('the dock names every section', (tester) async {
      await pumpShell(tester, teacher: true, size: desktop);
      for (final name in ['Today', 'Classes', 'Doubts', 'Question banks', 'Papers', 'Folio', 'Reports']) {
        expect(find.text(name), findsOneWidget, reason: name);
      }
      expect(find.byTooltip('Search questions'), findsOneWidget);
      expect(find.byTooltip('Notifications'), findsOneWidget);
      await leave(tester);
    });

    testWidgets('the phone bar has five pills, and Papers and Reports move into the account menu', (tester) async {
      await pumpShell(tester, teacher: true, size: phone);
      for (final name in ['Today', 'Classes', 'Doubts', 'Banks', 'Folio']) {
        expect(find.text(name), findsOneWidget, reason: name);
      }
      expect(find.text('Papers'), findsNothing);
      await openAccount(tester);
      expect(find.text('Papers'), findsOneWidget);
      expect(find.text('Reports'), findsOneWidget);
      expect(find.text('Language · English'), findsOneWidget);
      await leave(tester);
    });

    testWidgets('the account menu', (tester) async {
      await pumpShell(tester, teacher: true, size: desktop);
      await openAccount(tester);
      for (final row in ['Meera Iyer', 'Profile and settings', 'Language · English', 'Evening theme', 'Sign out']) {
        expect(find.text(row), findsOneWidget, reason: row);
      }
      await leave(tester);
    });

    testWidgets('a person who is not known yet is called Teacher', (tester) async {
      await pumpShell(tester, teacher: true, size: desktop, signedIn: false);
      await openAccount(tester);
      expect(find.text('Teacher'), findsOneWidget);
      await leave(tester);
    });

    testWidgets('the bell says what it has, and what went wrong', (tester) async {
      await pumpShell(tester, teacher: true, size: desktop);
      await tester.tap(find.byTooltip('Notifications'));
      await tester.pumpAndSettle();
      expect(find.text('All caught up'), findsOneWidget);
      expect(find.text('Nothing needs you right now. Folio will tap you when marks are drafted or students get stuck.'), findsOneWidget);
      await leave(tester);

      await pumpShell(tester, teacher: true, size: desktop, feed: null);
      await tester.tap(find.byTooltip('Notifications'));
      await tester.pumpAndSettle();
      expect(find.text("Couldn't load notifications."), findsOneWidget);
      expect(find.text('Check your connection and try again.'), findsOneWidget);
      await leave(tester);

      await pumpShell(tester, teacher: true, size: desktop, feed: _news);
      expect(find.byTooltip('Notifications, 2 unread'), findsOneWidget);
      await tester.tap(find.byTooltip('Notifications, 2 unread'));
      await tester.pumpAndSettle();
      expect(find.text('Aarav handed in Ohm quiz'), findsOneWidget);
      expect(find.text('12 min ago'), findsOneWidget);
      await leave(tester);
    });
  });

  group('the student shell in English', () {
    testWidgets('the dock names every section', (tester) async {
      await pumpShell(tester, teacher: false, size: desktop);
      for (final name in ['Today', 'Homework', 'Classes', 'Progress', 'Doodle', 'Doubts']) {
        expect(find.text(name), findsOneWidget, reason: name);
      }
      await leave(tester);
    });

    testWidgets('the account menu has a Language row now too', (tester) async {
      await pumpShell(tester, teacher: false, size: desktop);
      await openAccount(tester);
      for (final row in ['Meera Iyer', 'Profile and settings', 'My progress', 'Language · English', 'Evening theme', 'Sign out']) {
        expect(find.text(row), findsOneWidget, reason: row);
      }
      await leave(tester);
    });

    testWidgets('a person who is not known yet is called Student', (tester) async {
      await pumpShell(tester, teacher: false, size: desktop, signedIn: false);
      await openAccount(tester);
      expect(find.text('Student'), findsOneWidget);
      await leave(tester);
    });
  });

  group('choosing a language from the account menu', () {
    for (final teacher in [true, false]) {
      testWidgets('${teacher ? 'teacher' : 'student'}: the chooser lists the four languages with the current one checked, and choosing switches the app', (tester) async {
        speak(AppLocale.en);
        await pumpShell(tester, teacher: teacher, size: desktop);
        await openAccount(tester);
        await tester.tap(find.text('Language · English'));
        await tester.pumpAndSettle();

        // The four languages, each in its own script, with English checked.
        for (final l in AppLocale.values) {
          // English is its own native name too, so it is there twice: the name and the small English one.
          expect(find.text(l.native), l == AppLocale.en ? findsNWidgets(2) : findsOneWidget, reason: l.english);
        }
        expect(find.text('Language'), findsOneWidget, reason: 'the chooser has its own heading');
        expect(find.byIcon(LucideIcons.check), findsOneWidget);
        final englishRow = find.ancestor(of: find.text('English').first, matching: find.byType(Row)).first;
        expect(
          find.descendant(of: englishRow, matching: find.byIcon(LucideIcons.check)),
          findsOneWidget,
          reason: 'English is the checked one',
        );

        await tester.tap(find.text('हिन्दी'));
        await tester.pumpAndSettle();
        expect(AppLanguage.current, AppLocale.hi);
        expect((AppLanguage.store as MemoryLanguageStore).saved, 'hi');
        // The whole shell is in Hindi now, without a restart.
        expect(find.text('आज'), findsOneWidget);
        expect(find.text('Today'), findsNothing);
        expect(find.text(teacher ? 'कक्षाएँ' : 'होमवर्क'), findsOneWidget);

        // And the account menu shows the language in use; Hindi is the checked one now.
        await openAccount(tester);
        expect(find.text('भाषा · हिन्दी'), findsOneWidget);
        await tester.tap(find.text('भाषा · हिन्दी'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('தமிழ்'));
        await tester.pumpAndSettle();
        expect(AppLanguage.current, AppLocale.ta);
        expect(find.text('இன்று'), findsOneWidget);
        await leave(tester);
      });
    }
  });

  // The words the shell shows, per language: the dock, the phone bar, the account menu and the bell.
  for (final lang in AppLocale.values.where((l) => l != AppLocale.en)) {
    final l = lang.strings.shell;
    for (final teacher in [true, false]) {
      for (final size in [desktop, phone]) {
        testWidgets('${teacher ? 'teacher' : 'student'} shell in ${lang.english} at ${size.width.toInt()}px', (tester) async {
          speak(lang);
          await pumpShell(tester, teacher: teacher, size: size);

          final dock = teacher
              ? [l.nav.today, l.nav.classes, l.nav.doubts, l.nav.banks, l.nav.papers, l.nav.reports]
              : [l.nav.today, l.nav.homework, l.nav.classes, l.nav.progress, l.nav.doubts];
          final onPhone = teacher ? [l.nav.today, l.nav.classes, l.nav.doubts, l.nav.banksShort] : [l.nav.today, l.nav.homework, l.nav.classes, l.nav.doubts];
          for (final name in size == desktop ? dock : onPhone) {
            expect(find.text(name), findsOneWidget, reason: name);
          }
          expect(find.text(teacher ? 'Folio' : 'Doodle'), findsOneWidget, reason: 'the AI keeps its name');

          await openAccount(tester);
          expect(find.text(l.account.profile), findsOneWidget);
          expect(find.text(l.account.language(name: lang.native)), findsOneWidget);
          expect(find.text(l.account.eveningTheme), findsOneWidget);
          expect(find.text(l.account.signOut), findsOneWidget);
          expect(find.text(teacher ? 'Meera Iyer' : 'Meera Iyer'), findsOneWidget);
          if (!teacher) expect(find.text(l.account.myProgress), findsOneWidget);
          if (teacher && size == phone) {
            expect(find.text(l.nav.papers), findsOneWidget);
            expect(find.text(l.nav.reports), findsOneWidget);
          }

          // The chooser shows English among the four, and the current language checked.
          await tester.tap(find.text(l.account.language(name: lang.native)));
          await tester.pumpAndSettle();
          expect(find.text(l.account.languageTitle), findsOneWidget);
          expect(find.text('English'), findsWidgets);
          expect(find.byIcon(LucideIcons.check), findsOneWidget);
          expect(tester.takeException(), isNull);
          await leave(tester);
        });
      }
    }

    testWidgets('the bell in ${lang.english}', (tester) async {
      speak(lang);
      await pumpShell(tester, teacher: true, size: desktop);
      expect(find.byTooltip(l.notifications.title), findsOneWidget);
      await tester.tap(find.byTooltip(l.notifications.title));
      await tester.pumpAndSettle();
      expect(find.text(l.notifications.emptyTitle), findsOneWidget);
      expect(find.text(l.notifications.emptyTeacher), findsOneWidget);
      await leave(tester);

      await pumpShell(tester, teacher: false, size: phone, feed: null);
      await tester.tap(find.byTooltip(l.notifications.title));
      await tester.pumpAndSettle();
      expect(find.text(l.notifications.failedTitle), findsOneWidget);
      expect(find.text(l.notifications.failedBody), findsOneWidget);
      await leave(tester);

      await pumpShell(tester, teacher: true, size: desktop, feed: _news);
      expect(find.byTooltip(l.notifications.unread(n: 2)), findsOneWidget);
      await tester.tap(find.byTooltip(l.notifications.unread(n: 2)));
      await tester.pumpAndSettle();
      expect(find.text(lang.strings.common.format.ago.minutes(n: 12)), findsOneWidget);
      await leave(tester);
    });
  }

  test('the section lists are read when asked, in the language showing then', () {
    speak(AppLocale.en);
    expect([for (final s in TeacherSection.all) s.label], ['Today', 'Classes', 'Doubts', 'Question banks', 'Papers', 'Folio', 'Reports']);
    expect([for (final s in StudentSection.all) s.label], ['Today', 'Homework', 'Classes', 'Progress', 'Doodle', 'Doubts']);
    expect(TeacherSection.all[3].short, 'Banks');
    speak(AppLocale.hi);
    expect(TeacherSection.all.first.label, 'आज');
    expect(StudentSection.all[1].label, 'होमवर्क');
    // The paths never change with the language.
    expect([for (final s in TeacherSection.all) s.path], ['/home', '/classes', '/doubts', '/banks', '/papers', '/folio', '/reports']);
    expect(TeacherSection.sectionFor('/assignments/new'), '/classes');
    expect(StudentSection.sectionFor('/student/assignments/4'), '/student/homework');
  });
}
