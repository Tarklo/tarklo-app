import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/folio/state/folio_cubit.dart';
import 'package:tarklo/features/folio/folio_page.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/folio_voice/live/live_session.dart';
import 'package:tarklo/features/folio_voice/state/voice_cubit.dart';
import 'package:tarklo/features/folio_voice/folio_voice_page.dart';
import 'package:tarklo/ui/ui.dart';

import '../folio/folio_fakes.dart';
import 'voice_live_test.dart' show FakeMic, FakePlayer;

Future<GoRouter> pumpApp(WidgetTester tester, {required String location, required Widget Function(GoRouterState) folio, Size size = const Size(1440, 1100)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/folio',
        builder: (_, s) => Scaffold(body: folio(s)),
      ),
      GoRoute(
        path: '/folio/voice',
        builder: (_, _) => Scaffold(body: FolioVoicePage(create: failingVoice)),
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
  return router;
}

/// Voice whose line can't be opened, as when the Folio service is down.
VoiceCubit failingVoice() => VoiceCubit(
  api: folioApi(standardServer()),
  deps: LiveDeps(connect: (_) async => throw ApiException('502'), mic: FakeMic.new, player: FakePlayer.new),
);

String where(GoRouter r) => r.routerDelegate.currentConfiguration.uri.toString();

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('VoiceCubit', () {
    test('starts in Hinglish, idle, with nothing heard', () {
      final c = failingVoice();
      expect(c.state.language, VoiceLanguage.hinglish);
      expect(c.state.example, isNull);
      expect(c.state.phase, VoicePhase.idle);
      expect(c.state.lines, isEmpty);
      c.close();
    });

    test('an example toggles', () {
      final c = failingVoice()..pickExample('test');
      expect(c.state.example, 'test');
      c.pickExample('test');
      expect(c.state.example, isNull);
      c.close();
    });

    test('every example says whether it changes anything', () {
      expect(VoiceExample.all.where((e) => e.changes).map((e) => e.key), ['test', 'attendance', 'remind']);
      expect(VoiceLanguage.values.map((l) => l.label), ['Hindi', 'Hinglish', 'English', 'Tamil']);
    });
  });

  testWidgets('opens empty: explains itself, read-back card switched off, log and times empty', (tester) async {
    await pumpApp(tester, location: '/folio/voice', folio: (_) => const Text('chat'));
    expect(find.text('Talk to Folio'), findsOneWidget);
    expect(find.text('Talk to Folio in Hindi, Hinglish or English'), findsOneWidget);
    expect(find.text('Before any change, Folio reads it back'), findsOneWidget);
    expect(find.text('Nothing to confirm yet'), findsOneWidget);
    expect(find.text('Steps appear here as Folio works.'), findsOneWidget);
    expect(find.text('–'), findsNWidgets(3));
    // The confirm button is there but can't be pressed.
    final yes = tester.widget<TkButton>(find.widgetWithText(TkButton, 'Haan, go ahead'));
    expect(yes.onPressed, isNull);
  });

  testWidgets('when Folio can’t be reached the mic says so; nothing appears in the transcript', (tester) async {
    await pumpApp(tester, location: '/folio/voice', folio: (_) => const Text('chat'));
    await tester.tap(find.byTooltip('Talk'));
    await tester.pumpAndSettle();
    expect(find.textContaining("Folio can't listen right now"), findsOneWidget);
    expect(find.text('Waiting for the Folio service'), findsOneWidget);
    expect(find.text('You'), findsNothing);
  });

  testWidgets('a Try saying line explains what Folio will do', (tester) async {
    await pumpApp(tester, location: '/folio/voice', folio: (_) => const Text('chat'));
    await tester.tap(find.text('“Meri class ka kya haal hai?”'));
    await tester.pumpAndSettle();
    expect(find.text('Read only'), findsOneWidget);
    expect(find.textContaining('nothing has been done'), findsOneWidget);
  });

  testWidgets('the language menu lists Hindi, Hinglish, English and Tamil', (tester) async {
    await pumpApp(tester, location: '/folio/voice', folio: (_) => const Text('chat'));
    await tester.tap(find.text('Hinglish'));
    await tester.pumpAndSettle();
    expect(find.text('हिन्दी'), findsOneWidget);
    expect(find.text('தமிழ்'), findsOneWidget);
    await tester.tap(find.text('English').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('Folio will answer in English'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('back and Type instead go to the Folio chat', (tester) async {
    final router = await pumpApp(tester, location: '/folio/voice', folio: (_) => const Text('chat'));
    await tester.tap(find.text('Type instead'));
    await tester.pumpAndSettle();
    expect(where(router), '/folio');
  });

  testWidgets('holds up at phone width', (tester) async {
    await pumpApp(tester, location: '/folio/voice', folio: (_) => const Text('chat'), size: const Size(380, 2600));
    expect(tester.takeException(), isNull);
    expect(find.text('Response time'), findsOneWidget);
  });

  testWidgets('the Folio chat composer has a Talk to Folio button beside Send', (tester) async {
    final cubit = FolioCubit(api: folioApi(standardServer()), processingHold: Duration.zero, undoWindow: const Duration(milliseconds: 50));
    addTearDown(cubit.close);
    cubit.load();
    final router = await pumpApp(
      tester,
      location: '/folio',
      folio: (_) => BlocProvider.value(value: cubit, child: const FolioView()),
    );
    final talk = find.byTooltip('Talk to Folio');
    expect(talk, findsOneWidget);
    await tester.tap(talk);
    await tester.pumpAndSettle();
    expect(where(router), '/folio/voice');
  });
}
