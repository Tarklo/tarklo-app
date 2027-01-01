import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/classes/student_classes_page.dart';
import 'package:tarklo/ui/ui.dart';

import 'fakes.dart';

const _me = UserRef(id: 's1', name: 'Aarav Shah', initials: 'AS');

Future<(GoRouter, FakeServer, List<ClassMaterial>)> pumpClasses(
  WidgetTester tester, {
  String location = '/student/classes',
  Size size = const Size(1280, 1800),
  Map<String, Object? Function(RequestOptions)>? routes,
  bool evening = false,
  bool motion = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final (api, server) = fakeApi(routes ?? busyStudent());
  final opened = <ClassMaterial>[];
  int? asInt(String? v) => v == null ? null : int.tryParse(v);
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/student/classes',
        builder: (context, state) {
          final q = state.uri.queryParameters;
          return Scaffold(
            body: StudentClassesView(api: api, me: _me, opener: (m) async => opened.add(m), classId: asInt(q['class']), tab: q['tab'], joinCode: q['code']),
          );
        },
      ),
      GoRoute(
        path: '/student/assignments/:id',
        builder: (context, state) => Scaffold(body: Text('work ${state.pathParameters['id']}')),
      ),
    ],
  );
  await tester.pumpWidget(
    MaterialApp.router(
      theme: evening ? TarkloTheme.evening : TarkloTheme.day,
      routerConfig: router,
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
  return (router, server, opened);
}

String _uri(GoRouter r) => r.routerDelegate.currentConfiguration.uri.toString();

/// Lets toasts run out so no timers are left.
Future<void> _drain(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 7));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final size in const [Size(1440, 1800), Size(1280, 1800), Size(1024, 2200), Size(820, 2600), Size(380, 4200)]) {
    for (final tab in const ['stream', 'classwork', 'materials', 'people']) {
      testWidgets('$tab lays out at ${size.width.toInt()}px', (tester) async {
        await pumpClasses(tester, location: '/student/classes?class=1&tab=$tab', size: size);
        expect(tester.takeException(), isNull);
        expect(find.text('Classes'), findsWidgets);
        expect(find.text('Physics · 10 B'), findsWidgets);
        expect(find.text('Join a class'), findsOneWidget);
        switch (tab) {
          case 'stream':
            expect(find.text('Unit test on Tuesday covers chapters 10 to 12.'), findsOneWidget);
            expect(find.text('Pinned'), findsOneWidget);
            expect(find.text('Coming up'), findsOneWidget);
            expect(find.text('Timetable'), findsOneWidget);
          case 'classwork':
            expect(find.text('Lens formula practice'), findsOneWidget);
            expect(find.text('7 / 10'), findsOneWidget);
            expect(find.text('Missed'), findsOneWidget);
            expect(find.text('Waiting for marks'), findsOneWidget);
          case 'materials':
            expect(find.text('Ask Doodle about it'), findsNWidgets(2));
            expect(find.text('Open'), findsNWidgets(2));
          case 'people':
            expect(find.text('Classmates see your first name only. Your marks and Doodle chats are private.'), findsOneWidget);
            expect(find.text('(you)'), findsOneWidget);
            expect(find.text('Meera Iyer'), findsWidgets);
        }
        expect(find.textContaining('verdue'), findsNothing);
      });
    }
  }

  for (final tab in const ['stream', 'classwork', 'materials', 'people']) {
    testWidgets('$tab lays out in the Evening theme', (tester) async {
      await pumpClasses(tester, location: '/student/classes?class=2&tab=$tab', evening: true);
      expect(tester.takeException(), isNull);
      expect(find.text('Maths · 10 B'), findsWidgets);
    });
  }

  testWidgets('class cards show the teacher and how much is to do', (tester) async {
    await pumpClasses(tester);
    expect(find.textContaining('Meera Iyer · '), findsWidgets);
    expect(find.text('Fatima Sheikh · All done'), findsOneWidget);
  });

  testWidgets('with motion on, entrances and tab switches run cleanly', (tester) async {
    Future<void> step() async {
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await pumpClasses(tester, location: '/student/classes?class=1', motion: true);
    expect(tester.takeException(), isNull);
    for (final t in ['Classwork', 'Materials', 'People', 'Stream']) {
      await tester.tap(find.text(t));
      await step();
    }
    await tester.tap(find.text('Materials'));
    await step();
    await tester.tap(find.text('Ask Doodle about it').first);
    await step();
    expect(find.byType(DoodleNotConnected), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('class and tab go through the URL', (tester) async {
    final (router, _, _) = await pumpClasses(tester);
    await tester.tap(find.text('Classwork'));
    await tester.pumpAndSettle();
    expect(_uri(router), '/student/classes?class=1&tab=classwork');
    await tester.tap(find.text('Chemistry · 10 B'));
    await tester.pumpAndSettle();
    expect(_uri(router), '/student/classes?class=3&tab=classwork');
    expect(find.text('No classwork yet'), findsOneWidget);
    await tester.tap(find.text('Stream'));
    await tester.pumpAndSettle();
    expect(_uri(router), '/student/classes?class=3');
    expect(find.text('No posts yet'), findsOneWidget);
  });

  testWidgets('a classwork row opens the work', (tester) async {
    final (router, _, _) = await pumpClasses(tester, location: '/student/classes?class=1&tab=classwork');
    await tester.tap(find.text('Electricity test 3'));
    await tester.pumpAndSettle();
    expect(_uri(router), '/student/assignments/12');
  });

  testWidgets('a code from a link finds the class; Join shows you are in', (tester) async {
    final (router, server, _) = await pumpClasses(tester, location: '/student/classes?code=k4x92q');
    expect(server.calls, contains('GET /classes/lookup'));
    expect(find.text('English · 10 C'), findsOneWidget);
    expect(find.textContaining('Priya Menon · '), findsOneWidget);
    server.on('GET /me/assignments', (_) => [work(40, 4, 'Essay plan', days: 0)]);
    await tester.tap(find.text('Join'));
    await tester.pumpAndSettle();
    expect(find.text("You're in 10 C"), findsOneWidget);
    expect(find.textContaining('Essay plan is waiting, due today'), findsOneWidget);
    expect(_uri(router), '/student/classes?class=4');
    expect(find.text('English · 10 C'), findsWidgets, reason: 'the new class is selected');
    await tester.tap(find.text('Start homework'));
    await tester.pumpAndSettle();
    expect(_uri(router), '/student/assignments/40');
    await _drain(tester);
  });

  testWidgets('Not mine goes back to empty boxes', (tester) async {
    await pumpClasses(tester, location: '/student/classes?code=K4X92Q');
    await tester.tap(find.text('Not mine'));
    await tester.pumpAndSettle();
    expect(find.text('Find class'), findsOneWidget);
    final boxes = tester.widgetList<TextField>(find.descendant(of: find.byType(Row), matching: find.byType(TextField))).where((t) => t.textAlign == TextAlign.center);
    expect(boxes.every((t) => t.controller!.text.isEmpty), isTrue);
  });

  testWidgets('pasting fills every box; an unknown code is an inline error', (tester) async {
    await pumpClasses(tester);
    final firstBox = find.bySemanticsLabel('Code letter 1');
    expect(firstBox, findsOneWidget);
    await tester.enterText(find.descendant(of: firstBox, matching: find.byType(TextField)), 'zz-zzzz');
    await tester.pumpAndSettle();
    for (var i = 1; i <= 6; i++) {
      final f = tester.widget<TextField>(find.descendant(of: find.bySemanticsLabel('Code letter $i'), matching: find.byType(TextField)));
      expect(f.controller!.text, 'Z');
    }
    await tester.tap(find.text('Find class'));
    await tester.pumpAndSettle();
    expect(find.text('No class with that code. Check it with your teacher.'), findsOneWidget);
  });

  testWidgets('a short code asks for all 6 letters without calling the server', (tester) async {
    final (_, server, _) = await pumpClasses(tester);
    final calls = server.calls.length;
    await tester.enterText(find.descendant(of: find.bySemanticsLabel('Code letter 1'), matching: find.byType(TextField)), 'K');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Find class'));
    await tester.pumpAndSettle();
    expect(find.text('Type all 6 letters of the code.'), findsOneWidget);
    expect(server.calls.length, calls);
  });

  testWidgets('More mutes the class and leaving asks first', (tester) async {
    final (router, server, _) = await pumpClasses(tester, location: '/student/classes?class=1');
    await tester.tap(find.bySemanticsLabel('More for Physics · 10 B'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mute this class'));
    await tester.pumpAndSettle();
    expect(find.text('Muted'), findsOneWidget);
    expect(find.text('Notifications from Physics · 10 B muted'), findsOneWidget);
    expect(server.calls, contains('PUT /classes/1/membership'));
    await _drain(tester);

    await tester.tap(find.bySemanticsLabel('More for Physics · 10 B'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Leave class'));
    await tester.pumpAndSettle();
    expect(find.text('Leave Physics · 10 B?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(server.calls, isNot(contains('DELETE /classes/1/membership')));

    await tester.tap(find.bySemanticsLabel('More for Physics · 10 B'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Leave class'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Leave class').last);
    await tester.pumpAndSettle();
    expect(server.calls, contains('DELETE /classes/1/membership'));
    expect(_uri(router), '/student/classes');
    expect(find.text('Physics · 10 B'), findsNothing);
    expect(find.text('Maths · 10 B'), findsWidgets);
    await _drain(tester);
  });

  testWidgets('a refused mute shows an inline notice and rolls back', (tester) async {
    final (_, server, _) = await pumpClasses(tester, location: '/student/classes?class=1');
    server.failing.add('PUT /classes/1/membership');
    await tester.tap(find.bySemanticsLabel('More for Physics · 10 B'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mute this class'));
    await tester.pumpAndSettle();
    expect(find.text("Couldn't mute Physics · 10 B. Check your connection and try again."), findsOneWidget);
    expect(find.text('Muted'), findsNothing);
  });

  testWidgets('a class comment posts to the stream', (tester) async {
    final (_, server, _) = await pumpClasses(tester, location: '/student/classes?class=1');
    // Six code boxes come first, then one comment box per post (pinned, homework, notes).
    await tester.enterText(find.byType(TextField).at(8), 'Thank you');
    await tester.tap(find.text('Post').at(2));
    await tester.pumpAndSettle();
    expect(server.calls, contains('POST /posts/103/comments'));
    expect(find.text('Comment posted to the class'), findsOneWidget);
    expect(find.textContaining('Thank you'), findsWidgets);
    await _drain(tester);
  });

  testWidgets('homework in a post opens the work; an attachment opens its material', (tester) async {
    final (router, _, opened) = await pumpClasses(tester, location: '/student/classes?class=1');
    await tester.tap(find.text('Series and parallel notes.pdf'));
    await tester.pumpAndSettle();
    expect(opened.single.id, 1);
    await tester.tap(find.textContaining('Electricity test 3 · '));
    await tester.pumpAndSettle();
    expect(_uri(router), '/student/assignments/12');
  });

  testWidgets('Open opens a material; Ask Doodle says Doodle is not connected', (tester) async {
    final (_, _, opened) = await pumpClasses(tester, location: '/student/classes?class=1&tab=materials');
    await tester.tap(find.text('Open').first);
    await tester.pumpAndSettle();
    expect(opened.single.title, 'Series and parallel notes.pdf');
    await tester.tap(find.text('Ask Doodle about it').first);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(DoodleNotConnected), findsOneWidget);
    expect(find.byType(DoodleMascot), findsOneWidget);
  });

  testWidgets('a material that will not open says so inline', (tester) async {
    tester.view.physicalSize = const Size(1280, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final (api, _) = fakeApi(busyStudent());
    await tester.pumpWidget(
      MaterialApp(
        theme: TarkloTheme.day,
        home: MediaQuery(
          data: const MediaQueryData(size: Size(1280, 1800), disableAnimations: true),
          child: Scaffold(
            body: StudentClassesView(api: api, classId: 1, tab: 'materials', opener: (_) async => throw StateError('no')),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open').first);
    await tester.pumpAndSettle();
    expect(find.text("Couldn't open Series and parallel notes.pdf. Check your connection and try again."), findsOneWidget);
  });

  testWidgets('a failed load says so and offers Try again', (tester) async {
    final routes = busyStudent()..remove('GET /classes');
    final (_, server, _) = await pumpClasses(tester, routes: routes);
    expect(find.text("Couldn't load your classes. Check your connection and try again."), findsOneWidget);
    server.on('GET /classes', (_) => [klass(1, '10 B', 'Physics')]);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Physics · 10 B'), findsWidgets);
  });

  testWidgets('no classes yet points to Join a class', (tester) async {
    await pumpClasses(tester, routes: {'GET /classes': (_) => [], 'GET /me/assignments': (_) => [], 'GET /sessions': (_) => []});
    expect(find.text("You're not in a class yet"), findsOneWidget);
    expect(find.text('Join a class'), findsOneWidget);
  });
}
