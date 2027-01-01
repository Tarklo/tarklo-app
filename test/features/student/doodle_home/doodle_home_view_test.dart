import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/student/doodle/doodle_home_page.dart';
import 'package:tarklo/features/student/doodle/state/doodle_home_cubit.dart';
import 'package:tarklo/features/student/doodle/widgets/doodle_bits.dart';
import 'package:tarklo/ui/ui.dart';

import 'doodle_fakes.dart';

Future<(GoRouter, DoodleHomeCubit)> pumpDoodle(WidgetTester tester, DoodleFakeServer server, {Size size = const Size(1440, 900), String location = '/student/doodle'}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final cubit = DoodleHomeCubit(api: fakeApi(server));
  int? chatOf(GoRouterState s) => int.tryParse(s.uri.queryParameters['chat'] ?? '');
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/student/doodle',
        builder: (_, state) => Scaffold(
          body: BlocProvider.value(
            value: cubit,
            child: DoodleHomeView(chatId: chatOf(state)),
          ),
        ),
        routes: [
          GoRoute(
            path: 'question',
            builder: (_, state) => Scaffold(body: Text('question ${state.uri}')),
          ),
        ],
      ),
      GoRoute(
        path: '/student/assignments/:id',
        builder: (_, state) => Scaffold(body: Text('work ${state.uri}')),
      ),
    ],
  );
  cubit.load(chatId: int.tryParse(Uri.parse(location).queryParameters['chat'] ?? ''));
  await tester.pumpWidget(
    MaterialApp.router(
      theme: TarkloTheme.day,
      routerConfig: router,
      builder: (context, child) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
    ),
  );
  await tester.pumpAndSettle();
  return (router, cubit);
}

String where(GoRouter router) => router.routerDelegate.currentConfiguration.uri.toString();

Finder composer() => find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == 'Ask Doodle, in any language');

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('wide: chats, hello with suggestions from real work, practice sets and how Doodle works', (tester) async {
    await pumpDoodle(tester, standardDoodleServer());
    expect(find.text('New chat'), findsOneWidget);
    expect(find.text("Q3 · Ohm's law practice"), findsOneWidget);
    expect(find.text('Doubt sent to Ms Iyer'), findsOneWidget);
    expect(find.text('What are we learning, Aarav?'), findsOneWidget);
    expect(find.text('Go over what I lost in Lens formula practice'), findsOneWidget);
    expect(find.text('Revise for Electricity · test 3'), findsOneWidget);
    expect(find.text('I = V / R'), findsOneWidget);
    expect(find.text('From Ms Iyer'), findsOneWidget);
    expect(find.text('Not tracked yet'), findsOneWidget);
    expect(find.text('How Doodle works'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('picking a suggestion fills the composer; sending stores it and Doodle says it is not connected', (tester) async {
    final server = standardDoodleServer();
    final (router, _) = await pumpDoodle(tester, server);
    await tester.tap(find.text('Revise for Electricity · test 3'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(composer()).controller!.text, 'Help me revise for Electricity · test 3.');
    expect(server.sent('POST /doodle/chats'), isEmpty);

    await tester.tap(find.bySemanticsLabel('Send'));
    await tester.pumpAndSettle();
    expect(server.sent('POST /doodle/chats'), hasLength(1));
    expect(find.text('Help me revise for Electricity · test 3.'), findsWidgets);
    expect(find.text(doodleReplyNotConnected), findsOneWidget);
    expect(where(router), '/student/doodle?chat=100');
    expect(tester.widget<TextField>(composer()).controller!.text, isEmpty);
  });

  testWidgets('mic and photo say Doodle is not connected, inline', (tester) async {
    await pumpDoodle(tester, standardDoodleServer());
    await tester.tap(find.bySemanticsLabel('Talk'));
    await tester.pumpAndSettle();
    expect(find.text(doodleVoiceNotConnected), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Add a photo'));
    await tester.pumpAndSettle();
    expect(find.text(doodlePhotoNotConnected), findsOneWidget);
  });

  testWidgets('a chat from a question links to that question', (tester) async {
    final (router, _) = await pumpDoodle(tester, standardDoodleServer(), location: '/student/doodle?chat=1');
    expect(find.text('Is it 6 / 12?'), findsOneWidget);
    expect(find.text(doodleReplyNotConnected), findsOneWidget);
    await tester.tap(find.text('Go to the question'));
    await tester.pumpAndSettle();
    expect(where(router), '/student/doodle/question?assignment=11&question=31');
  });

  testWidgets('opening a chat from the list moves ?chat=', (tester) async {
    final (router, _) = await pumpDoodle(tester, standardDoodleServer());
    await tester.tap(find.text('Explain refraction'));
    await tester.pumpAndSettle();
    expect(where(router), '/student/doodle?chat=2');
  });

  testWidgets('narrow: the conversation alone, chats and practice behind buttons, no overflow', (tester) async {
    await pumpDoodle(tester, standardDoodleServer(), size: const Size(390, 800));
    expect(find.text('New chat'), findsNothing);
    expect(composer(), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Your chats'));
    await tester.pumpAndSettle();
    expect(find.text('Explain refraction'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('medium width holds up too', (tester) async {
    await pumpDoodle(tester, standardDoodleServer(), size: const Size(1000, 760));
    expect(find.text('New chat'), findsOneWidget);
    expect(find.text('How Doodle works'), findsNothing);
    await tester.tap(find.bySemanticsLabel('Practice sets and how Doodle works'));
    await tester.pumpAndSettle();
    expect(find.text('How Doodle works'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('narrow, in a chat from a question: header holds up', (tester) async {
    await pumpDoodle(tester, standardDoodleServer(), size: const Size(380, 760), location: '/student/doodle?chat=1');
    expect(find.text('Go to the question'), findsOneWidget);
    expect(find.text(doodleReplyNotConnected), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
