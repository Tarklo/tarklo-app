import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tarklo/features/folio/state/folio_cubit.dart';
import 'package:tarklo/features/folio/state/folio_models.dart';
import 'package:tarklo/features/folio/state/folio_state.dart' show LoadStatus;
import 'package:tarklo/features/folio/state/folio_text.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'language_helpers.dart';
import 'folio_fakes.dart';
import 'folio_view_test.dart' show drain, pumpFolio;

/// The Folio screen in Hindi, Marathi and Tamil: every pane, the + picker and the lines built in code.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final lang in AppLocale.values) {
    test('the lines built in code read whole in ${lang.name}', () {
      useLanguage(lang);
      final now = DateTime(2026, 11, 26, 15);
      final lines = <String>[
        for (final p in FolioPhase.values) p.label,
        for (final a in ChatAge.values) a.label,
        folioDue(null),
        folioDue(now, now: now),
        folioDue(now.add(const Duration(days: 1)), now: now),
        folioDue(now.subtract(const Duration(days: 1)), now: now),
        folioDue(now.subtract(const Duration(days: 5)), now: now),
        folioDue(now.add(const Duration(days: 5)), now: now),
        folioMarks(1),
        folioMarks(3),
        folioMarks(1.5),
        for (final type in ['mcq', 'msq', 'nat', 'fill_blank', 'match', 'ordering', 'group', 'subjective']) folioTypeLabel(type),
        for (final d in ['easy', 'medium', 'hard']) folioDifficultyLabel(d),
        chatTitleText(newChatTitle),
        chatTitleText('Ray diagrams'),
        chatsLoadError,
        threadLoadError,
        chatMissingError,
        sendError,
        contextSaveError,
        renameError,
        deleteError,
        docsLoadError,
        t.folio.errors.upload(name: 'a.pdf'),
        t.folio.errors.deleteDoc(name: 'a.pdf'),
        for (final n in [1, 2, 5]) ...[t.folio.thread.steps(n: n), t.folio.docs.pages(n: n), t.folio.picker.students(n: n)],
        for (final s in buildSuggestions()) ...[s.text, s.sub],
      ];
      for (final line in lines) {
        expectWhole(line);
      }
    });
  }

  test('the English marks and dates read as they always did', () {
    final now = DateTime(2026, 11, 26, 15);
    expect(folioMarks(1), '1 mark');
    expect(folioMarks(3), '3 marks');
    expect(folioMarks(1.5), '1.5 marks');
    expect(folioDue(null), 'No due date');
    expect(folioDue(now, now: now), 'Due today, 15:00');
    expect(folioDue(now.add(const Duration(days: 1)), now: now), 'Due tomorrow, 15:00');
    expect(folioDue(now.subtract(const Duration(days: 1)), now: now), 'Closed yesterday');
    expect(AppLocale.en.strings.folio.thread.stepsHeader(steps: AppLocale.en.strings.folio.thread.steps(n: 1)), 'How Folio did it · 1 step');
  });

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final (name, size) in [('desktop', const Size(1440, 900)), ('phone', const Size(390, 800))]) {
      testWidgets('shows a chat, the greeting and the + picker in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final l = lang.strings.folio;
        final problems = await problemsIn(() async {
          final (_, cubit) = await pumpFolio(tester, standardServer(), size: size, location: '/folio?chat=1');
          expect(find.text('Here are three, easiest first.'), findsOneWidget);
          // The steps line, the card's buttons and the composer hint are in the language, not English.
          expect(find.text(l.thread.stepsHeader(steps: l.thread.steps(n: 1))), findsOneWidget);
          expect(find.text(l.card.saveToBank), findsOneWidget);
          expect(find.text(l.card.addToPaper), findsOneWidget);
          expect(find.text('Save to a bank'), findsNothing);
          expect(find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == l.composer.hint), findsOneWidget);
          expect(find.text(l.status.ready), findsWidgets);
          if (size.width > 1200) {
            expect(find.text(l.context.title), findsOneWidget);
            expect(find.text(l.chats.groups.today), findsWidgets);
          } else {
            expect(find.text(l.context.title), findsNothing);
          }

          cubit.openChat(null, force: true);
          await tester.pumpAndSettle();
          expect(find.text(l.greeting.titleNamed(name: 'Meera')), findsOneWidget);
          expect(find.text(l.greeting.sub), findsOneWidget);
          expect(find.text(l.greeting.suggest.testClass(name: '10 A')), findsOneWidget);

          await tester.tap(find.byTooltip(l.composer.addContext));
          await tester.pump(const Duration(milliseconds: 400));
          expect(find.text(l.picker.aClass), findsOneWidget);
          expect(find.text(l.picker.aStudent), findsOneWidget);
          await tester.tap(find.text(l.picker.aStudent));
          await tester.pump(const Duration(milliseconds: 400));
          expect(find.text(l.picker.pickClassForStudent), findsOneWidget);
          await drain(tester, cubit);
        });
        expect(problems, isEmpty);
      });
    }
  }

  testWidgets('the document pane and its delete dialog are in Hindi', (tester) async {
    useLanguage(AppLocale.hi);
    final l = AppLocale.hi.strings.folio;
    final problems = await problemsIn(() async {
      final (_, cubit) = await pumpFolio(tester, standardServer(), location: '/folio?chat=1');
      expect(find.text(l.docs.title), findsOneWidget);
      expect(find.text(l.docs.upload), findsOneWidget);
      expect(find.text(l.docs.status.ready), findsWidgets);
      expect(find.textContaining(l.docs.pages(n: 32)), findsOneWidget);
      await tester.tap(find.byTooltip(l.docs.delete(name: 'NCERT Physics Ch 10 · Light')));
      await tester.pumpAndSettle();
      expect(find.text(l.docs.deleteTitle), findsOneWidget);
      expect(find.text(l.docs.deleteBody(name: 'NCERT Physics Ch 10 · Light')), findsOneWidget);
      await tester.tap(find.text(l.docs.deleteConfirm));
      await tester.pumpAndSettle();
      await drain(tester, cubit);
    });
    expect(problems, isEmpty);
  });

  testWidgets('a failed load says so in the language', (tester) async {
    useLanguage(AppLocale.ta);
    final l = AppLocale.ta.strings.folio;
    final server = standardServer()..on('GET /folio/chats', (_) => FakeFailure(500));
    final problems = await problemsIn(() async {
      final (_, cubit) = await pumpFolio(tester, server);
      expect(cubit.state.chatsStatus, LoadStatus.error);
      expect(find.text(l.errors.chatsLoad), findsOneWidget);
      await drain(tester, cubit);
    });
    expect(problems, isEmpty);
  });
}
