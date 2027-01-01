import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/folio_voice/live/live_events.dart';
import 'package:tarklo/features/folio_voice/live/live_session.dart';
import 'package:tarklo/features/folio_voice/state/voice_cubit.dart';
import 'package:tarklo/features/folio_voice/folio_voice_page.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../folio/language_helpers.dart';
import '../folio/folio_fakes.dart';
import 'voice_live_test.dart' show FakeConnection, FakeMic, FakePlayer;

Future<void> pumpVoice(WidgetTester tester, VoiceCubit cubit, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: TarkloTheme.day,
      builder: (context, child) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: child!),
      home: Scaffold(body: FolioVoicePage(create: () => cubit)),
    ),
  );
  await tester.pumpAndSettle();
}

/// Talk to Folio in Hindi, Marathi and Tamil: the empty screen, the "Try saying" lines, the live
/// conversation with its read-back, and the log.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  test('the Try saying lines keep their Hinglish and explain themselves in every language', () {
    for (final lang in AppLocale.values) {
      useLanguage(lang);
      for (final e in VoiceExample.all) {
        expect(e.phrase, isNotEmpty);
        expectWhole(e.gloss);
        expectWhole(e.what);
      }
      expectWhole(VoiceLanguage.hinglish.note!);
      expect(VoiceLanguage.english.note, isNull);
    }
    LocaleSettings.setLocaleSync(AppLocale.en);
    expect(VoiceExample.all.first.gloss, 'Make an electricity test for tomorrow');
    expect(VoiceLanguage.values.map((l) => l.label), ['Hindi', 'Hinglish', 'English', 'Tamil']);
    expect(VoiceLanguage.hinglish.note, 'Mixed');
  });

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final (name, size) in [('desktop', const Size(1440, 1100)), ('phone', const Size(380, 5200))]) {
      testWidgets('the empty screen, an example and the language menu in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final l = lang.strings.folioVoice;
        final cubit = VoiceCubit(
          api: folioApi(standardServer()),
          deps: LiveDeps(connect: (_) async => throw StateError('offline'), mic: FakeMic.new, player: FakePlayer.new),
        );
        final problems = await problemsIn(() async {
          await pumpVoice(tester, cubit, size);
          expect(find.text(l.page.title), findsOneWidget);
          expect(find.text(l.intro.title), findsOneWidget);
          expect(find.text(l.readback.titleIdle), findsOneWidget);
          expect(find.text(l.readback.pill.none), findsOneWidget);
          expect(find.text(l.side.responseTitle), findsOneWidget);
          expect(find.text(l.side.stepsEmptyTitle), findsOneWidget);
          expect(find.text(l.stage.head.idle), findsOneWidget);
          expect(find.text(l.page.typeInstead), findsOneWidget);
          // Nothing of the screen is left in English.
          expect(find.text('Try saying'), findsNothing);
          expect(find.text('Response time'), findsNothing);

          // A sample line explains what Folio will do, in the language; the sample itself stays Hinglish.
          await tester.tap(find.text('“${VoiceExample.all[1].phrase}”').first);
          await tester.pumpAndSettle();
          expect(find.text(VoiceExample.all[1].gloss), findsOneWidget);
          expect(find.text(VoiceExample.all[1].what), findsOneWidget);
          expect(find.text(l.intro.changes), findsOneWidget);

          // The mic fails to connect: the problem is said in the language.
          await tester.tap(find.byTooltip(l.mic.tipTalk));
          await tester.pumpAndSettle();
          expect(find.textContaining(l.stage.unavailable), findsOneWidget);
          expect(find.text(l.stage.head.waiting), findsOneWidget);

          // The language menu: names in their own script, the toast in the language.
          await tester.tap(find.text('Hinglish'));
          await tester.pumpAndSettle();
          expect(find.text('हिन्दी'), findsOneWidget);
          expect(find.text('தமிழ்'), findsOneWidget);
          expect(find.text(l.page.mixed), findsOneWidget);
          await tester.tap(find.text('English').last);
          await tester.pumpAndSettle();
          expect(find.textContaining(l.page.languageToast(language: 'English')), findsOneWidget);
          await tester.pump(const Duration(seconds: 3));
        });
        expect(problems, isEmpty);
      });
    }

    testWidgets('a live conversation, its read-back and its log in ${lang.name}', (tester) async {
      useLanguage(lang);
      final l = lang.strings.folioVoice;
      final conn = FakeConnection();
      final cubit = VoiceCubit(
        api: folioApi(standardServer()),
        deps: LiveDeps(connect: (_) async => conn, mic: FakeMic.new, player: FakePlayer.new),
      );
      final problems = await problemsIn(() async {
        await pumpVoice(tester, cubit, const Size(1440, 1100));
        await tester.runAsync(cubit.pressMic);
        await tester.runAsync(() async {
          conn.emit(const LiveTranscript(you: true, text: 'Attendance le lo', isFinal: true));
          conn.emit(const LiveStep('Matched 32 names'));
          conn.emit(const LiveConfirm(actionId: 'a1', readBack: 'Attendance for 9B: 31 present, 1 absent.'));
          await Future<void>.delayed(const Duration(milliseconds: 20));
        });
        await tester.pumpAndSettle();
        expect(find.text(l.stage.hint.listening), findsOneWidget);
        expect(find.text(l.stage.head.listening), findsOneWidget);
        expect(find.text(l.stage.you), findsOneWidget);
        expect(find.text('Matched 32 names'), findsOneWidget);
        expect(find.text(l.readback.titleLive), findsOneWidget);
        expect(find.text(l.readback.pill.waiting), findsOneWidget);
        expect(find.text(l.readback.orSay), findsOneWidget);
        expect(find.byTooltip(l.mic.tipEnd), findsOneWidget);

        await tester.tap(find.widgetWithText(TkButton, l.readback.yes));
        await tester.pumpAndSettle();
        expect(conn.texts, ['yes']);
        expect(find.text(l.readback.pill.confirmed), findsOneWidget);
      });
      expect(problems, isEmpty);
    });
  }
}
