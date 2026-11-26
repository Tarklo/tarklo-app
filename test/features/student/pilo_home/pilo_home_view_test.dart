import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/student/pilo/pilo_home_page.dart';
import 'package:tarklo/features/student/pilo/state/pilo_home_cubit.dart';
import 'package:tarklo/features/student/pilo/widgets/pilo_bits.dart';
import 'package:tarklo/ui/ui.dart';

import 'pilo_fakes.dart';

Future<(GoRouter, PiloHomeCubit)> pumpPilo(WidgetTester tester, PiloFakeServer server, {Size size = const Size(1440, 900), String location = '/student/pilo'}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final cubit = PiloHomeCubit(api: fakeApi(server));
  int? chatOf(GoRouterState s) => int.tryParse(s.uri.queryParameters['chat'] ?? '');
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/student/pilo',
        builder: (_, state) => Scaffold(
          body: BlocProvider.value(
            value: cubit,
            child: PiloHomeView(chatId: chatOf(state)),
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

Finder composer() => find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == 'Ask Pilo, in any language');

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('wide: chats, hello with suggestions from real work, practice sets and how Pilo works', (tester) async {
    await pumpPilo(tester, standardPiloServer());
    expect(find.text('New chat'), findsOneWidget);
    expect(find.text("Q3 · Ohm's law practice"), findsOneWidget);
    expect(find.text('Doubt sent to Ms Iyer'), findsOneWidget);
    expect(find.text('What are we learning, Aarav?'), findsOneWidget);
    expect(find.text('Go over what I lost in Lens formula practice'), findsOneWidget);
    expect(find.text('Revise for Electricity · test 3'), findsOneWidget);
    expect(find.text('I = V / R'), findsOneWidget);
    expect(find.text('From Ms Iyer'), findsOneWidget);
    expect(find.text('Not tracked yet'), findsOneWidget);
    expect(find.text('How Pilo works'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('picking a suggestion fills the composer; sending stores it and Pilo says it is not connected', (tester) async {
    final server = standardPiloServer();
    final (router, _) = await pumpPilo(tester, server);
    await tester.tap(find.text('Revise for Electricity · test 3'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(composer()).controller!.text, 'Help me revise for Electricity · test 3.');
    expect(server.sent('POST /pilo/chats'), isEmpty);

    await tester.tap(find.bySemanticsLabel('Send'));
    await tester.pumpAndSettle();
    expect(server.sent('POST /pilo/chats'), hasLength(1));
    expect(find.text('Help me revise for Electricity · test 3.'), findsWidgets);
    expect(find.text(piloReplyNotConnected), findsOneWidget);
    expect(where(router), '/student/pilo?chat=100');
    expect(tester.widget<TextField>(composer()).controller!.text, isEmpty);
  });

  testWidgets('mic and photo say Pilo is not connected, inline', (tester) async {
    await pumpPilo(tester, standardPiloServer());
    await tester.tap(find.bySemanticsLabel('Talk'));
    await tester.pumpAndSettle();
    expect(find.text(piloVoiceNotConnected), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Add a photo'));
    await tester.pumpAndSettle();
    expect(find.text(piloPhotoNotConnected), findsOneWidget);
  });

  testWidgets('a chat from a question links to that question', (tester) async {
    final (router, _) = await pumpPilo(tester, standardPiloServer(), location: '/student/pilo?chat=1');
    expect(find.text('Is it 6 / 12?'), findsOneWidget);
    expect(find.text(piloReplyNotConnected), findsOneWidget);
    await tester.tap(find.text('Go to the question'));
    await tester.pumpAndSettle();
    expect(where(router), '/student/pilo/question?assignment=11&question=31');
  });

  testWidgets('opening a chat from the list moves ?chat=', (tester) async {
    final (router, _) = await pumpPilo(tester, standardPiloServer());
    await tester.tap(find.text('Explain refraction'));
    await tester.pumpAndSettle();
    expect(where(router), '/student/pilo?chat=2');
  });

  testWidgets('narrow: the conversation alone, chats and practice behind buttons, no overflow', (tester) async {
    await pumpPilo(tester, standardPiloServer(), size: const Size(390, 800));
    expect(find.text('New chat'), findsNothing);
    expect(composer(), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Your chats'));
    await tester.pumpAndSettle();
    expect(find.text('Explain refraction'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('medium width holds up too', (tester) async {
    await pumpPilo(tester, standardPiloServer(), size: const Size(1000, 760));
    expect(find.text('New chat'), findsOneWidget);
    expect(find.text('How Pilo works'), findsNothing);
    await tester.tap(find.bySemanticsLabel('Practice sets and how Pilo works'));
    await tester.pumpAndSettle();
    expect(find.text('How Pilo works'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('narrow, in a chat from a question: header holds up', (tester) async {
    await pumpPilo(tester, standardPiloServer(), size: const Size(380, 760), location: '/student/pilo?chat=1');
    expect(find.text('Go to the question'), findsOneWidget);
    expect(find.text(piloReplyNotConnected), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
