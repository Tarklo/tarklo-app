import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/folio/state/folio_cubit.dart';
import 'package:tarklo/features/folio/folio_page.dart';
import 'package:tarklo/ui/ui.dart';

import 'folio_fakes.dart';

const notConnected = "Folio isn't connected yet. This will work once the Folio service is live.";

/// Pumps the Folio screen on a fake API at [size], with reduced motion so entrances settle at once.
Future<(GoRouter, FolioCubit)> pumpFolio(
  WidgetTester tester,
  FolioFakeServer server, {
  Size size = const Size(1440, 900),
  String location = '/folio',
  Duration undo = const Duration(milliseconds: 50),
  bool reduceMotion = true,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final cubit = FolioCubit(api: folioApi(server), processingHold: Duration.zero, undoWindow: undo);
  int? chatOf(GoRouterState s) => int.tryParse(s.uri.queryParameters['chat'] ?? '');
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/folio',
        builder: (_, state) => Scaffold(
          body: BlocProvider.value(
            value: cubit,
            child: FolioView(chatId: chatOf(state)),
          ),
        ),
      ),
      GoRoute(
        path: '/reports',
        builder: (_, state) => Scaffold(body: Text('reports ${state.uri}')),
      ),
    ],
  );
  cubit.load(chatId: int.tryParse(Uri.parse(location).queryParameters['chat'] ?? ''));
  await tester.pumpWidget(
    MaterialApp.router(
      theme: TarkloTheme.day,
      routerConfig: router,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
        child: child!,
      ),
    ),
  );
  if (reduceMotion) {
    await tester.pumpAndSettle();
  } else {
    // The mascot loops forever with motion on, so step the clock instead of settling.
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
  }
  return (router, cubit);
}

String where(GoRouter router) => router.routerDelegate.currentConfiguration.uri.toString();

Finder composer() => find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == 'Ask Folio, or attach a class, student or file');

/// Lets toasts and the Undo window run out so no timer is left behind.
Future<void> drain(WidgetTester tester, FolioCubit cubit) async {
  await tester.pump(const Duration(seconds: 7));
  await tester.pumpAndSettle();
  await cubit.close();
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final size in const [Size(1440, 900), Size(1280, 800), Size(1024, 768), Size(820, 1000), Size(390, 800)]) {
    testWidgets('lays out without overflow at ${size.width.toInt()}px', (tester) async {
      final (_, cubit) = await pumpFolio(tester, standardServer(), size: size, location: '/folio?chat=1');
      expect(tester.takeException(), isNull);
      expect(find.text('Here are three, easiest first.'), findsOneWidget);
      expect(find.text('How Folio did it · 1 step'), findsOneWidget);
      expect(find.text('Save to a bank'), findsOneWidget);
      // Three panes from 1100px of content; below that, context folds behind a button.
      expect(find.text('What Folio is using'), size.width >= 1180 ? findsOneWidget : findsNothing);

      cubit.openChat(null, force: true);
      await tester.pumpAndSettle();
      expect(find.text('What shall we work on, Meera?'), findsOneWidget);
      expect(find.text('Make a 20 mark test for 10 A'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await drain(tester, cubit);
    });
  }

  testWidgets('with motion on, entrances, the mascot and a send run without errors', (tester) async {
    final (_, cubit) = await pumpFolio(tester, standardServer(), location: '/folio?chat=1', reduceMotion: false);
    expect(find.text('Here are three, easiest first.'), findsOneWidget);
    await tester.tap(find.text('How Folio did it · 1 step'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Looked at the marks'), findsOneWidget);
    await tester.enterText(composer(), 'Make it harder');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    expect(find.text(notConnected), findsOneWidget);
    await tester.tap(find.byTooltip('Add context'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('A document'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Upload a file'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();
    expect(find.text('Upload a file'), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pump(const Duration(seconds: 7));
    await cubit.close();
  });

  testWidgets('a first message makes the chat, Folio says it is not connected, and the URL follows', (tester) async {
    final server = standardServer();
    final (router, cubit) = await pumpFolio(tester, server);
    await tester.enterText(composer(), 'Plan a 40 minute lesson');
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Plan a 40 minute lesson'), findsWidgets);
    expect(find.text(notConnected), findsOneWidget);
    expect(where(router), '/folio?chat=100');
    expect(server.sent('POST /folio/chats'), hasLength(1));
    expect(cubit.state.phase.name, 'waiting');
    // The box is empty again and Send sleeps.
    expect(tester.widget<TextField>(composer()).controller!.text, isEmpty);
    await drain(tester, cubit);
  });

  testWidgets('Shift+Enter starts a new line instead of sending', (tester) async {
    final server = standardServer();
    final (_, cubit) = await pumpFolio(tester, server);
    await tester.enterText(composer(), 'Line one');
    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await tester.pumpAndSettle();
    expect(server.sent('POST /folio/chats'), isEmpty);
    await drain(tester, cubit);
  });

  testWidgets('a suggestion fills the composer and adds its context', (tester) async {
    final (_, cubit) = await pumpFolio(tester, standardServer());
    await tester.tap(find.text('Make a 20 mark test for 10 A'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(composer()).controller!.text, 'Make a 20 mark test for 10 A');
    expect(find.widgetWithText(TkRemovableChip, '10 A'), findsOneWidget);
    expect(cubit.state.draftContext.single.id, '7');
    await drain(tester, cubit);
  });

  testWidgets('+ adds a class from the menu, step by step', (tester) async {
    final (_, cubit) = await pumpFolio(tester, standardServer(), location: '/folio?chat=2');
    await tester.tap(find.byTooltip('Add context'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('A class'));
    await tester.pumpAndSettle();
    expect(find.text('Pick a class'), findsOneWidget);
    await tester.tap(find.text('10 A'));
    await tester.pumpAndSettle();
    expect(cubit.state.context.single.label, '10 A');
    expect(find.widgetWithText(TkRemovableChip, '10 A'), findsOneWidget);
    await drain(tester, cubit);
  });

  testWidgets('delete from the row menu, then Undo', (tester) async {
    final server = standardServer();
    final (_, cubit) = await pumpFolio(tester, server, location: '/folio?chat=2', undo: const Duration(seconds: 6));
    await tester.tap(find.byTooltip('More for Ray diagrams practice for 10 A'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Ray diagrams practice for 10 A'), findsNothing);
    expect(find.text('Chat deleted'), findsOneWidget);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Ray diagrams practice for 10 A'), findsOneWidget);
    await drain(tester, cubit);
    expect(server.sent('DELETE /folio/chats/1'), isEmpty);
  });

  testWidgets('on a phone the chats drop from the title button', (tester) async {
    final (router, cubit) = await pumpFolio(tester, standardServer(), size: const Size(390, 800));
    await tester.tap(find.text('Chats'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Marking the refraction worksheet'));
    await tester.pumpAndSettle();
    expect(where(router), '/folio?chat=2');
    expect(cubit.state.selectedChatId, 2);
    expect(tester.takeException(), isNull);
    await drain(tester, cubit);
  });

  testWidgets('a student card links to their report', (tester) async {
    final server = standardServer()
      ..on(
        'GET /folio/chats/1',
        (_) => {
          'chat': chatJson(1, title: 'Who needs help'),
          'messages': [
            messageJson(11, 'Who in 10 A should get this first?'),
            messageJson(
              12,
              'Riya has the lowest score on ray diagrams.',
              role: 'folio',
              card: {
                'kind': 'students',
                'items': [
                  {
                    'studentId': 'u-1',
                    'name': 'Riya Pillai',
                    'classId': 7,
                    'lines': ['35% on ray diagrams'],
                  },
                ],
              },
            ),
          ],
        },
      );
    final (router, cubit) = await pumpFolio(tester, server, location: '/folio?chat=1');
    expect(find.text('35% on ray diagrams'), findsOneWidget);
    await tester.tap(find.text('Report'));
    await tester.pumpAndSettle();
    expect(where(router), '/reports?class=7&student=u-1');
    await cubit.close();
  });
}
