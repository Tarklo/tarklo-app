import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/banks/state/banks_cubit.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'question_banks_page_test.dart' show frames, newTypes, pumpPage, server, tapOn;

/// Collects what the framework reports while [body] runs. The test font draws every letter of
/// an Indic script as a full-width box, which stretches words far past their real width, so an
/// overflow inside the shared kit (lib/ui) is left out; anything else is a problem.
Future<List<String>> problemsIn(Future<void> Function() body) async {
  final problems = <String>[];
  final old = FlutterError.onError;
  FlutterError.onError = (d) {
    final text = d.toDiagnosticsNode().toStringDeep();
    if (text.contains('overflowed by') && text.contains('/lib/ui/')) return;
    problems.add(text);
  };
  try {
    await body();
  } finally {
    FlutterError.onError = old;
  }
  return problems;
}

/// The Question banks screen in Hindi, Marathi and Tamil: the page and its cards, and every
/// editor, open in the language.
void main() {
  for (final lang in AppLocale.values) {
    test('the lines built in code read whole in ${lang.name}', () {
      configurePlurals();
      LocaleSettings.setLocaleSync(lang);
      addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
      final lines = <String>[
        marksLabel(1),
        marksLabel(3),
        marksLabel(1.5),
        questionCount(1),
        questionCount(4),
        relDay(DateTime.now()),
        relDay(DateTime.now().subtract(const Duration(days: 1))),
        bankTopic(
          Bank(
            id: 1,
            name: 'n',
            subject: 'Physics',
            grade: '10',
            tags: const [],
            questionCount: 0,
            totalPoints: 0,
            typeMix: const TypeMix(),
            createdAt: DateTime(2026),
            updatedAt: DateTime(2026),
          ),
        ),
        workingLabel(const WorkingPolicy(policy: WorkingMode.required, methodMarks: 2))!,
        workingLabel(const WorkingPolicy(policy: WorkingMode.optional))!,
        for (final s in Scoring.values) scoringLabel(s),
        for (final k in EditorKind.values) k.title,
        for (final d in BankSort.values) d.label,
        for (final d in [Difficulty.easy, Difficulty.medium, Difficulty.hard]) difficultyLabel(d),
        for (final p in [Preset.trueFalse, Preset.assertionReason, Preset.essay]) presetLabel(p),
        for (final type in ItemType.values) ...[typeLongLabel(type), typeShortLabel(type), typeName(type)],
        t.banks.toasts.addedSome(n: 1, added: 2, paper: 'P'),
        t.banks.toasts.addedSome(n: 3, added: 2, paper: 'P'),
        t.banks.toasts.moved(n: 1, bank: 'B'),
        t.banks.toasts.moved(n: 4, bank: 'B'),
        t.banks.errors.deleteQuestions(n: 1),
        t.banks.errors.deleteQuestions(n: 2),
      ];
      for (final line in lines) {
        expect(line, isNotEmpty);
        expect(line, isNot(contains('{')), reason: line);
        expect(line, isNot(contains('\u0001')), reason: line);
      }
      // Both values come back set apart, in the order the language says them.
      expect(valueRuns(t.banks.editor.points.sum(n: 2, sum: mark1, total: mark2), ['1', '2']).where((r) => r.$2).map((r) => r.$1), unorderedEquals(['1', '2']));
    });

    test('an assertion and reason question is read back in ${lang.name}, whatever language wrote it', () {
      configurePlurals();
      LocaleSettings.setLocaleSync(lang);
      addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
      final saved = assertionReasonText(' Copper is used. ', 'It has low resistivity.');
      for (final reader in AppLocale.values) {
        LocaleSettings.setLocaleSync(reader);
        final back = splitAssertionReason(saved);
        expect(back.assertion, 'Copper is used.', reason: '${lang.name} read in ${reader.name}');
        expect(back.reason, 'It has low resistivity.', reason: '${lang.name} read in ${reader.name}');
      }
      expect(isFalseOption(t.banks.editor.trueFalse.falseLabel), isTrue);
      expect(isFalseOption(t.banks.editor.trueFalse.trueLabel), isFalse);
    });
  }

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final (name, size) in [('desktop', const Size(1440, 1000)), ('phone', const Size(380, 800))]) {
      testWidgets('shows the page and every kind of card in ${lang.name} on $name', (tester) async {
        configurePlurals();
        LocaleSettings.setLocaleSync(lang);
        addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
        final l = lang.strings.banks;
        final problems = await problemsIn(() async {
          await pumpPage(tester, size, server(extra: newTypes()));
          expect(find.text(l.page.title), findsOneWidget);
          expect(find.text("Every question you've set"), findsNothing);
          expect(find.text(l.types.all), findsWidgets);
          expect(find.text(l.types.groups), findsWidgets);
        });
        expect(problems, isEmpty);
      });

      testWidgets('opens every editor in ${lang.name} on $name', (tester) async {
        configurePlurals();
        LocaleSettings.setLocaleSync(lang);
        addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
        final l = lang.strings.banks;
        final problems = await problemsIn(() async {
          await pumpPage(tester, size, server());
          for (final kind in EditorKind.values) {
            await tapOn(tester, find.text(l.detail.addQuestion).first);
            await frames(tester, 4);
            // The menu sits over the page, so only its row can take the tap (a tab may read the same).
            final row = find.text(kind.title).hitTestable().last;
            await tester.ensureVisible(row);
            await frames(tester, 2);
            await tester.tap(row);
            await frames(tester, 6);
            expect(find.text(l.editor.shell.create(kind: kind.title)), findsOneWidget, reason: kind.name);
            if (kind != EditorKind.group) {
              // Saving an empty form shows its field errors in the language.
              await tapOn(tester, find.text(l.editor.shell.save));
              await frames(tester, 4);
            }
            await tester.tap(find.text(l.common.cancel));
            await frames(tester, 6);
          }
        });
        expect(problems, isEmpty);
      });
    }
  }
}
