import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'language_setup.dart';

Future<void> pumpKit(WidgetTester tester, Size size, Widget child) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: TarkloTheme.day,
      builder: (context, c) => MediaQuery(data: MediaQuery.of(context).copyWith(disableAnimations: true), child: c!),
      home: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Align(alignment: Alignment.topLeft, child: child),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// The kit's own text: what it says when the page gives it no words, in each language, on a
/// desktop and on a 380px phone.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  useLanguages();

  final sizes = [const Size(1280, 800), const Size(380, 800)];

  for (final lang in AppLocale.values) {
    final l = lang.strings;
    for (final size in sizes) {
      group('${lang.english} at ${size.width.toInt()}px', () {
        testWidgets('the default words come from the language', (tester) async {
          speak(lang);
          final handle = tester.ensureSemantics();
          await pumpKit(
            tester,
            size,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TkErrorState(message: 'm', onRetry: () {}),
                const TkSoonPill(),
                const TkSearchField(),
                TkMarkStepper(value: 1, max: 5, onChanged: (_) {}),
                const TkDifficulty('easy'),
                const TkDifficulty('Hard'),
                const TkDifficulty('extreme'),
                TkRemovableChip(label: 'Optics', onRemove: () {}),
                const FolioNotConnected(),
                const DoodleNotConnected(),
              ],
            ),
          );
          expect(find.text(l.common.ui.tryAgain), findsOneWidget);
          expect(find.text(l.common.ui.soon), findsOneWidget);
          expect(find.text(l.common.ui.folioNotConnected), findsOneWidget);
          expect(find.text(l.common.ui.doodleNotConnected), findsOneWidget);
          expect(find.text(l.common.enums.difficulty.easy), findsOneWidget);
          expect(find.text(l.common.enums.difficulty.hard), findsOneWidget);
          expect(find.text('Extreme'), findsOneWidget, reason: 'a word the kit does not know is shown as it came');
          // The search box's placeholder, the stepper's buttons and the chip's remove button speak too.
          expect(find.text(l.common.ui.search), findsOneWidget);
          expect(find.bySemanticsLabel(l.common.ui.stepLess), findsOneWidget);
          expect(find.bySemanticsLabel(l.common.ui.stepMore), findsOneWidget);
          expect(find.bySemanticsLabel(l.common.ui.remove(label: 'Optics')), findsOneWidget);
          expect(tester.takeException(), isNull);
          handle.dispose();
        });

        testWidgets('words a page gives win over the defaults', (tester) async {
          speak(lang);
          await pumpKit(
            tester,
            size,
            const Column(
              children: [
                TkSoonPill(label: 'Later'),
                TkSearchField(hint: 'Find a bank'),
                FolioNotConnected(message: 'Not today'),
              ],
            ),
          );
          expect(find.text('Later'), findsOneWidget);
          expect(find.text('Find a bank'), findsOneWidget);
          expect(find.text('Not today'), findsOneWidget);
          expect(find.text(l.common.ui.soon), findsNothing);
        });

        testWidgets('Cancel, Undo and Close are in the language', (tester) async {
          speak(lang);
          late BuildContext context;
          await pumpKit(
            tester,
            size,
            Builder(
              builder: (c) {
                context = c;
                return const SizedBox();
              },
            ),
          );

          confirmTk(context, title: 'Delete?', body: 'Gone for good.', confirmLabel: 'Delete', danger: true);
          await tester.pumpAndSettle();
          expect(find.text(l.common.ui.cancel), findsOneWidget);
          expect(find.text('Delete'), findsOneWidget);
          await tester.tap(find.text(l.common.ui.cancel));
          await tester.pumpAndSettle();

          TkToast.undo(context, 'Removed', () {});
          await tester.pump(const Duration(milliseconds: 600));
          expect(find.text(l.common.ui.undo), findsOneWidget);
          await tester.pump(const Duration(seconds: 7));

          showTkDrawer<void>(
            context,
            builder: (c) => const TkDrawerScaffold(title: 'Filters', body: SizedBox()),
          );
          await tester.pumpAndSettle();
          expect(find.byTooltip(l.common.ui.close), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      });
    }
  }

  test('the short question type names follow the language', () {
    for (final lang in AppLocale.values) {
      speak(lang);
      final short = lang.strings.common.enums.typeShort;
      expect(TkQuestionTypes.label('mcq'), short.mcq);
      expect(TkQuestionTypes.label('nat'), short.nat);
      expect(TkQuestionTypes.label('fill_blank'), short.fillBlank);
      expect(TkQuestionTypes.label('match'), short.match);
      expect(TkQuestionTypes.label('ordering'), short.ordering);
      expect(TkQuestionTypes.label('group'), short.group);
      expect(TkQuestionTypes.label('subjective'), short.subjective);
      expect(TkQuestionTypes.label('anything else'), short.subjective);
    }
    speak(AppLocale.en);
    expect(
      [
        for (final w in ['mcq', 'msq', 'nat', 'fill_blank', 'match', 'ordering', 'group', 'subjective']) TkQuestionTypes.label(w),
      ],
      ['MCQ', 'MSQ', 'Numerical', 'Blanks', 'Match', 'Ordering', 'Group', 'Written'],
    );
  });

  testWidgets('the English defaults are exactly the old words', (tester) async {
    speak(AppLocale.en);
    await pumpKit(
      tester,
      const Size(1280, 800),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TkErrorState(message: 'm'),
          TkSoonPill(),
          TkSearchField(),
          FolioNotConnected(),
          DoodleNotConnected(),
        ],
      ),
    );
    expect(find.text('Soon'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text("Folio isn't connected yet. This will work once the Folio service is live."), findsOneWidget);
    expect(find.text("Doodle isn't connected yet. Your teacher can still help: ask them from Doubts."), findsOneWidget);
  });

  testWidgets('the icon-only menu button keeps its label while the language changes', (tester) async {
    speak(AppLocale.en);
    await pumpKit(tester, const Size(1280, 800), TkIconButton(icon: LucideIcons.x, label: 'Close', onPressed: () {}));
    expect(find.byTooltip('Close'), findsOneWidget);
  });
}
