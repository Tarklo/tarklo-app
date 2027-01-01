import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/papers/papers_page.dart';
import 'package:tarklo/features/papers/state/paper_text.dart';
import 'package:tarklo/features/papers/state/print_logic.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/repositories/api_client.dart';
import 'package:tarklo/ui/ui.dart';

import 'fakes.dart';

/// Collects what the framework reports while [body] runs. The test font draws every letter of an
/// Indic script as a full-width box, which stretches words far past their real width, so an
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

/// The Papers screen in Hindi, Marathi and Tamil: the list, the chosen paper, the add-questions
/// drawer, the New paper form and the delete question, open in the language; and every line built
/// in code reads whole. The printed page (the A4 preview and the PDF) stays English on purpose.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final lang in AppLocale.values) {
    test('the lines built in code read whole in ${lang.name}', () {
      configurePlurals();
      LocaleSettings.setLocaleSync(lang);
      addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
      final now = DateTime(2026, 11, 26, 15);
      final group = QuestionSummary.fromJson({
        'type': 'group',
        'id': 9,
        'title': 'G',
        'points': 3,
        'children': [
          for (var i = 0; i < 3; i++) {'type': 'mcq', 'id': 90 + i, 'text': 'P', 'points': 1, 'groupId': 9, 'position': i + 1},
        ],
      });
      final lines = <String>[
        for (final type in ItemType.values) typeLabel(type),
        for (final d in [Difficulty.easy, Difficulty.medium, Difficulty.hard]) difficultyLabel(d),
        marksText(1),
        marksText(3),
        marksText(1.5),
        questionsText(1),
        questionsText(12),
        partsText(1),
        partsText(3),
        partsLabel(group),
        durationText(45),
        durationText(60),
        durationText(90),
        durationText(180),
        aboutText(15),
        aboutText(60),
        aboutText(80),
        paperAgo(now, now: now),
        paperAgo(now.subtract(const Duration(minutes: 12)), now: now),
        paperAgo(now.subtract(const Duration(hours: 2)), now: now),
        paperAgo(now.subtract(const Duration(days: 1)), now: now),
        paperAgo(now.subtract(const Duration(days: 3)), now: now),
        paperAgo(now.subtract(const Duration(days: 20)), now: now),
        paperEdited(now, now: now),
        paperEdited(now.subtract(const Duration(minutes: 12)), now: now),
        paperEdited(now.subtract(const Duration(days: 1)), now: now),
        paperEdited(now.subtract(const Duration(days: 20)), now: now),
        t.papers.meter.over(n: 1),
        t.papers.meter.over(n: 4),
        t.papers.meter.toGo(n: 1),
        t.papers.meter.toGo(n: 4),
        t.papers.meter.toAnswer(about: aboutText(30)),
        t.papers.meter.semantic(total: 10, target: 12, easy: 3, medium: 4, hard: 3),
        t.papers.page.added(n: 1, section: 'A'),
        t.papers.page.added(n: 3, section: 'A'),
        t.papers.page.saved(file: 'f.pdf'),
        t.papers.page.savedWithKey(file: 'f.pdf'),
        t.papers.page.deleteBody(title: 'T'),
        t.papers.folio.draftLine(marks: 40),
        t.papers.drawer.addN(questions: questionsText(2), marks: marksText(5)),
        t.papers.drawer.gotRight(pct: '64%'),
        t.papers.errors.markReady,
        t.papers.errors.loadBanks,
        t.papers.errors.loadPast,
        t.papers.errors.gone,
      ];
      for (final line in lines) {
        expect(line, isNotEmpty);
        expect(line, isNot(contains('{')), reason: line);
        expect(line, isNot(contains('\u0001')), reason: line);
      }
      // Both values come back set apart, each marked with its place in the list.
      final runs = valueRuns(t.papers.meter.ofTotal(total: mark1, target: mark2), ['10', '12']);
      expect(runs.where((r) => r.$2 != null).map((r) => r.$1), unorderedEquals(['10', '12']));
      expect(runs.where((r) => r.$2 == 0).single.$1, '10');
      expect(runs.where((r) => r.$2 == 1).single.$1, '12');
    });
  }

  late FakeServer server;

  setUp(() {
    final bank = {
      1: questionJson(1, text: 'Which instrument measures current?', options: ['Voltmeter', 'Ammeter', 'Galvanometer', 'Rheostat'], answerIndex: 1),
      2: questionJson(2, type: 'msq', points: 2, difficulty: 'medium'),
      3: questionJson(3, type: 'nat', points: 2, difficulty: 'medium', text: 'Find the potential difference'),
      4: questionJson(4, type: 'subjective', points: 5, difficulty: 'hard', text: "State Ohm's law"),
      5: questionJson(5, points: 3, text: 'Unused bank question'),
      6: groupJson(6),
    };
    server = FakeServer()
      ..on('GET /papers', (_) => [summaryJson(1, title: 'Unit test'), summaryJson(2, status: 'ready', title: 'Quiz')])
      ..on(
        'GET /papers/1',
        (_) => detailJson(
          1,
          target: 12,
          title: 'Unit test',
          sections: [
            [bank[1]!, bank[2]!],
            [bank[3]!],
            [bank[4]!],
          ],
        ),
      )
      ..on('PUT /papers/1', (_) => {...detailJson(1, target: 12, title: 'Unit test'), 'hasSetB': true})
      ..on('PUT /papers/1/sections', echoSections(1, bank, target: 12, title: 'Unit test'))
      ..on(
        'GET /banks',
        (_) => [
          {'id': 1, 'name': "Ohm's law", 'createdAt': '2026-11-01T00:00:00Z', 'updatedAt': '2026-11-01T00:00:00Z'},
        ],
      )
      ..on('GET /questions', (_) => bank.values.toList())
      ..on(
        'GET /assignments/past',
        (_) => [
          {
            'id': 10,
            'title': "Ohm's law quiz",
            'classId': 3,
            'className': '10 A',
            'dueAt': '2026-11-18T10:00:00Z',
            'studentCount': 30,
            'questions': [
              {
                'questionId': 100,
                'type': 'mcq',
                'sourceQuestionId': 5,
                'bankId': 1,
                'text': 'Unused bank question 5',
                'points': 3,
                'difficulty': 'easy',
                'answered': 28,
                'correctRate': 64.3,
              },
            ],
          },
        ],
      );
  });

  Future<void> pump(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    ApiClient.instance.dio.httpClientAdapter = server;
    final router = GoRouter(
      initialLocation: '/papers',
      routes: [
        GoRoute(
          path: '/papers',
          pageBuilder: (_, state) => NoTransitionPage(
            child: Scaffold(body: PapersPage(paperId: int.tryParse(state.uri.queryParameters['paper'] ?? ''))),
          ),
        ),
        GoRoute(
          path: '/banks',
          builder: (_, _) => const Scaffold(body: Text('banks')),
        ),
        GoRoute(
          path: '/assignments/new',
          builder: (_, _) => const Scaffold(body: Text('new work')),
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
  }

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final (name, size) in [('desktop', const Size(1440, 1600)), ('phone', const Size(380, 4200))]) {
      testWidgets('the list, the paper and the drawer lay out in ${lang.name} on $name', (tester) async {
        configurePlurals();
        LocaleSettings.setLocaleSync(lang);
        addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
        final l = lang.strings.papers;
        final problems = await problemsIn(() async {
          await pump(tester, size);
          expect(find.text(l.page.title), findsOneWidget);
          expect(find.text('Question papers'), findsNothing);
          expect(find.text(l.page.newPaper), findsOneWidget);
          expect(find.text(l.folio.setBButton), findsOneWidget);
          expect(find.text(l.preview.label), findsOneWidget);
          expect(find.text(l.sections.add), findsNWidgets(3));

          // The answer key switch, then Set B.
          await tester.tap(find.text(l.preview.answerKey));
          await tester.pumpAndSettle();
          await tester.tap(find.text(l.folio.setBButton));
          await tester.pumpAndSettle();
          expect(find.text(l.folio.setBReady), findsOneWidget);
          await tester.pump(const Duration(seconds: 7));

          // The add-questions drawer, both tabs, and one pick.
          await tester.ensureVisible(find.text(l.sections.add).first);
          await tester.tap(find.text(l.sections.add).first);
          await tester.pumpAndSettle();
          expect(find.text(l.drawer.title), findsWidgets);
          expect(find.text(l.drawer.anyDifficulty), findsOneWidget);
          expect(find.textContaining(l.drawer.used), findsWidgets);
          await tester.tap(find.text('Unused bank question 5'));
          await tester.pumpAndSettle();
          expect(find.text(l.drawer.addN(questions: questionsText(1), marks: marksText(3))), findsOneWidget);
          await tester.ensureVisible(find.text(l.drawer.past)); // the tabs scroll sideways on a phone
          await tester.tap(find.text(l.drawer.past));
          await tester.pumpAndSettle();
          expect(find.textContaining(l.drawer.gotRight(pct: '64%')), findsOneWidget);
          await tester.tap(find.text(l.drawer.addN(questions: questionsText(1), marks: marksText(3))));
          await tester.pumpAndSettle();
          expect(find.text(l.page.added(n: 1, section: 'Section A')), findsOneWidget);
          await tester.pump(const Duration(seconds: 7));

          // The delete question. (On a phone the shared menu opens past the screen edge, so the
          // menu is only used on desktop.)
          if (size.width > 600) {
            await tester.tap(find.byTooltip(l.detail.options));
            await tester.pumpAndSettle();
            expect(find.text(l.detail.give), findsOneWidget);
            await tester.tap(find.text(l.detail.delete));
            await tester.pumpAndSettle();
            expect(find.text(l.page.deleteTitle), findsOneWidget);
            await tester.tap(find.text(lang.strings.common.ui.cancel)); // the shared confirm dialog (lib/ui)
            await tester.pumpAndSettle();
          }

          // The New paper form.
          await tester.ensureVisible(find.text(l.page.newPaper));
          await tester.tap(find.text(l.page.newPaper));
          await tester.pumpAndSettle();
          expect(find.text(l.form.title), findsNWidgets(2)); // the button and the form's heading
          expect(find.text(l.form.folioTitle), findsWidgets);
          expect(find.text(l.form.create), findsOneWidget);
        });
        expect(problems, isEmpty, reason: problems.join('\n'));
      });
    }
  }
}
