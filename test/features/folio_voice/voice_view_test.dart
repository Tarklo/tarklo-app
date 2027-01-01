import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/folio_voice/live/live_events.dart';
import 'package:tarklo/features/folio_voice/live/live_session.dart';
import 'package:tarklo/features/folio_voice/state/voice_cubit.dart';
import 'package:tarklo/features/folio_voice/widgets/stage.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../folio/folio_fakes.dart';
import 'voice_live_test.dart' show FakeConnection, FakeMic, FakePlayer;

const _set = ChatCard(
  kind: ChatCardKind.questions,
  items: [
    {'number': 1, 'text': 'A wire of 12 Ω carries 0.5 A. Find the voltage.', 'points': 1, 'difficulty': 'easy', 'type': 'nat'},
    {'number': 2, 'text': 'State Ohm’s law.', 'points': 2, 'difficulty': 'medium', 'type': 'subjective'},
  ],
);

/// The listening mascot loops, so the screen never settles: pump past the animations instead.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// The line was opened inside runAsync, so its events are delivered there too.
Future<void> send(WidgetTester tester, FakeConnection conn, LiveEvent e) async {
  await tester.runAsync(() async {
    conn.emit(e);
    await Future<void>.delayed(const Duration(milliseconds: 10));
  });
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  setUp(() => LocaleSettings.setLocaleSync(AppLocale.en));

  Future<(VoiceCubit, FakeConnection)> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final conn = FakeConnection();
    final cubit = VoiceCubit(
      api: folioApi(standardServer()),
      deps: LiveDeps(connect: (_) async => conn, mic: () => FakeMic(allowed: true), player: () => FakePlayer(supported: true)),
    );
    addTearDown(cubit.close);
    await tester.pumpWidget(
      MaterialApp(
        theme: TarkloTheme.day,
        builder: (context, child) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
        home: Scaffold(
          body: BlocProvider.value(value: cubit, child: const VoiceStage(expand: false)),
        ),
      ),
    );
    await tester.runAsync(cubit.pressMic);
    await settle(tester);
    return (cubit, conn);
  }

  testWidgets('while a practice set is being built the screen says so', (tester) async {
    final (_, conn) = await pump(tester);
    await send(tester, conn, const LiveWorking('make_practice_set'));
    await settle(tester);
    expect(find.text(AppLocale.en.strings.folioVoice.stage.hint.workingPractice), findsOneWidget);
    expect(find.text(AppLocale.en.strings.folioVoice.stage.head.working), findsOneWidget);
  });

  testWidgets('with something to look at, the read-back has View; the drawer shows it and can answer', (tester) async {
    final (cubit, conn) = await pump(tester);
    final l = AppLocale.en.strings.folioVoice.readback;
    await send(tester, conn, const LiveConfirm(actionId: 'a1', readBack: 'Assign 2 questions on Ohm’s law to 10 B, due Friday.'));
    await settle(tester);
    expect(find.text(l.view), findsNothing, reason: 'nothing made yet, so nothing to view');

    await send(tester, conn, const LiveCard(_set));
    await settle(tester);
    await tester.ensureVisible(find.text(l.view));
    await tester.tap(find.text(l.view));
    await settle(tester);
    expect(find.text(l.viewTitle), findsOneWidget);
    expect(find.textContaining('State Ohm’s law.'), findsWidgets);

    // Nothing is saved until yes: the drawer's own Yes answers the read-back.
    expect(conn.texts, isEmpty);
    await tester.tap(find.text(l.yes).last);
    await settle(tester);
    expect(conn.texts, ['yes']);
    expect(cubit.state.confirm!.status, VoiceConfirmStatus.confirmed);
    expect(find.text(l.viewTitle), findsNothing);
  });

  testWidgets('pcm stays bytes', (tester) async => expect(LiveAudio(Uint8List(2)).pcm, hasLength(2)));
}
