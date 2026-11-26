import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/doubts/state/doubts_cubit.dart';
import 'package:tarklo/features/doubts/teacher_doubts_page.dart';
import 'package:tarklo/ui/ui.dart';

import 'doubts_fakes.dart';

const notConnectedStart = "Zuro isn't connected yet";

Future<(GoRouter, DoubtsCubit)> pumpDoubts(WidgetTester tester, DoubtsFakeServer server, {Size size = const Size(1440, 1400), String location = '/doubts'}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final uri = Uri.parse(location);
  final cubit = DoubtsCubit(api: server.api(), leaveDelay: Duration.zero)
    ..start(classId: int.tryParse(uri.queryParameters['class'] ?? ''), doubtId: int.tryParse(uri.queryParameters['doubt'] ?? ''));
  addTearDown(cubit.close);
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/doubts',
        builder: (_, _) => Scaffold(
          body: BlocProvider.value(value: cubit, child: const DoubtsView()),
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
  return (router, cubit);
}

String where(GoRouter r) => r.routerDelegate.currentConfiguration.uri.toString();

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('shows the counts, the server’s groups and the inbox', (tester) async {
    await pumpDoubts(tester, standardServer());
    expect(find.text('Doubts'), findsOneWidget);
    expect(find.text('Not tracked yet'), findsOneWidget);
    expect(find.text('about 42 min'), findsOneWidget);
    expect(find.text('Where they’re stuck'), findsOneWidget);
    expect(find.text('A 12 V battery drives current through 6 Ω. Find I.'), findsOneWidget);
    expect(find.text('Reply to all 2'), findsOneWidget);
    expect(find.text('Asks for more time'), findsOneWidget);
    // English line only where the server sent one; Pilo's note when present.
    expect(find.text('I got 0.5 A.'), findsOneWidget);
    expect(find.text('Gave 2 hints on I = V / R.'), findsNothing); // inside a Text.rich
    expect(find.textContaining('Gave 2 hints', findRichText: true), findsOneWidget);
  });

  testWidgets('Hear it and the practice set say Zuro isn’t connected', (tester) async {
    await pumpDoubts(tester, standardServer());
    await tester.tap(find.text('Hear it'));
    await tester.pumpAndSettle();
    expect(find.textContaining(notConnectedStart), findsOneWidget);
    await tester.tap(find.text('Make a practice set for these 2'));
    await tester.pumpAndSettle();
    expect(find.textContaining(notConnectedStart), findsNWidgets(2));
  });

  testWidgets('opening a doubt shows the Pilo chat, puts it in the URL, and Reply answers it', (tester) async {
    final server = standardServer();
    final (router, _) = await pumpDoubts(tester, server);
    await tester.tap(find.text('Why is it 2 A?').first);
    await tester.pumpAndSettle();
    expect(where(router), '/doubts?doubt=1');
    expect(find.text('PILO · HINT 1'), findsOneWidget);
    expect(find.text('Ab formula likho: I = ? / ?'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'V goes on top.');
    await tester.pump();
    await tester.tap(find.text('Reply'));
    await tester.pumpAndSettle();
    expect(server.callsTo('POST', '/doubts/1/messages'), hasLength(1));
    expect(where(router), '/doubts');
    expect(find.text('Aarav sees your reply in their doubts'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('holds up at phone width', (tester) async {
    await pumpDoubts(tester, standardServer(), size: const Size(380, 2400));
    expect(tester.takeException(), isNull);
    expect(find.text('Inbox'), findsOneWidget);
  });

  testWidgets('a failed load offers Try again', (tester) async {
    await pumpDoubts(tester, standardServer(extra: {'GET /doubts/groups': (_) => const Fail.offline()}));
    expect(find.text(DoubtsCubit.loadErrorText), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });
}
