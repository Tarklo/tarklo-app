import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/features/doubts/state/doubts_cubit.dart';
import 'package:tarklo/features/doubts/teacher_doubts_page.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'doubts_fakes.dart';

const notConnectedStart = "Folio isn't connected yet";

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
    // English line only where the server sent one; Doodle's note when present.
    expect(find.text('I got 0.5 A.'), findsOneWidget);
    expect(find.text('Gave 2 hints on I = V / R.'), findsNothing); // inside a Text.rich
    expect(find.textContaining('Gave 2 hints', findRichText: true), findsOneWidget);
  });

  testWidgets("Folio's read shows in the block, and a practice set comes back with a link to its chat", (tester) async {
    await pumpDoubts(tester, standardServer());
    expect(find.text('They divide R by V instead of V by R.'), findsOneWidget);
    expect(find.text('Re-teach: Rearrange V = I R before putting numbers in.'), findsOneWidget);
    // Tests have no speech: Hear it says so instead of pretending.
    await tester.tap(find.text('Hear it'));
    await tester.pump();
    expect(find.text("This browser can't read aloud."), findsOneWidget);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Make a practice set for these 2'));
    // The reply streams through Dio, which needs real time to finish.
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('Building it now. It will show up in this chat and your bell.'), findsOneWidget);
    expect(find.text('Open in Folio'), findsOneWidget);
    await tester.pump(const Duration(seconds: 7)); // the toast leaves
  });

  testWidgets('opening a doubt shows the Doodle chat, puts it in the URL, and Reply answers it', (tester) async {
    final server = standardServer();
    final (router, _) = await pumpDoubts(tester, server);
    await tester.tap(find.text('Why is it 2 A?').first);
    await tester.pumpAndSettle();
    expect(where(router), '/doubts?doubt=1');
    expect(find.text('DOODLE · HINT 1'), findsOneWidget);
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

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    group('in ${lang.name}', () {
      setUp(() {
        configurePlurals();
        LocaleSettings.setLocaleSync(lang);
      });
      tearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));

      for (final size in const [Size(1440, 1400), Size(820, 2400), Size(380, 2400)]) {
        testWidgets('the inbox and groups speak ${lang.name} without overflow at ${size.width.toInt()}px', (tester) async {
          await pumpDoubts(tester, standardServer(), size: size);
          expect(tester.takeException(), isNull);
          final l = lang.strings.doubts;
          expect(find.text(l.page.title), findsOneWidget);
          expect(find.text(l.groups.title), findsOneWidget);
          expect(find.text(l.inbox.title), findsOneWidget);
          expect(find.text(l.groups.replyMany(n: 2)), findsOneWidget);
          expect(find.text(l.labels.kind.extension), findsOneWidget);
          expect(find.text(l.summary.hear), findsOneWidget);
          expect(find.text('Where they’re stuck'), findsNothing);
          expect(find.text('Inbox'), findsNothing);
        });
      }

      testWidgets('an opened doubt, the reply-all box and the answered tab speak ${lang.name}', (tester) async {
        final l = lang.strings.doubts;
        await pumpDoubts(tester, standardServer(), size: const Size(1440, 2400));
        await tester.tap(find.text('Why is it 2 A?').first);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text(l.detail.reply), findsOneWidget);
        expect(find.text(l.common.draft), findsOneWidget);
        expect(find.text(l.detail.doodleHint(hint: 1)), findsOneWidget);
        await tester.tap(find.text(l.common.draft));
        await tester.pumpAndSettle();
        expect(find.text('Start from V = I R and divide both sides by R.'), findsOneWidget, reason: "Folio's draft fills the reply box");
        await tester.tap(find.text(l.groups.replyMany(n: 2)));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.enterText(find.byType(TextField).last, 'x');
        await tester.pump();
        expect(find.text(l.replyAll.sendMany(n: 2)), findsOneWidget);
        await tester.tap(find.text(l.inbox.answeredCount(n: 1)));
        await tester.pumpAndSettle();
        expect(find.text(l.labels.status.answered), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('a failed load shows the error line in ${lang.name}', (tester) async {
        final l = lang.strings.doubts;
        await pumpDoubts(tester, standardServer(extra: {'GET /doubts/groups': (_) => const Fail.offline()}));
        expect(find.text(l.errors.load), findsOneWidget);
      });
    });
  }
}
