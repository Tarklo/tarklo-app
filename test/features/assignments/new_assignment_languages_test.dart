import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/assignments/new_assignment_page.dart';
import 'package:tarklo/features/assignments/state/assign_text.dart';
import 'package:tarklo/features/assignments/state/assignment_draft.dart';
import 'package:tarklo/features/assignments/state/new_assignment_cubit.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'assignment_draft_test.dart' show groupOf, q;
import 'fake_api.dart';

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

int? _int(String? v) => v == null ? null : int.tryParse(v);

GoRouter _router(String initial) => GoRouter(
  initialLocation: initial,
  routes: [
    GoRoute(
      path: '/classes',
      builder: (context, state) => const Scaffold(body: Text('Classes page')),
    ),
    ShellRoute(
      builder: (context, state, child) => Scaffold(body: child),
      routes: [
        GoRoute(
          path: '/assignments/new/:step',
          pageBuilder: (context, state) {
            final q = state.uri.queryParameters;
            return NoTransitionPage(
              key: const ValueKey('new-assignment'),
              child: NewAssignmentPage(step: state.pathParameters['step']!, classId: _int(q['class']), paperId: _int(q['paper'])),
            );
          },
        ),
      ],
    ),
  ],
);

/// The New assignment flow in Hindi, Marathi and Tamil: every step and question source open in the
/// language, and every line built in code reads whole.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final lang in AppLocale.values) {
    test('the lines built in code read whole in ${lang.name}', () {
      configurePlurals();
      LocaleSettings.setLocaleSync(lang);
      addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
      final now = DateTime(2026, 11, 26, 15);
      final draft = AssignmentDraft.fresh(now, classIds: [3]).copyWith(lateUntilDay: DateTime(2026, 12, 2), doodleHints: true);
      final lines = <String>[
        for (final s in AssignStep.values) s.label,
        for (final d in DueTime.values) d.label,
        for (final p in DuePreset.values) p.label,
        for (final k in AssignmentKind.values) ...[kindLabel(k), kindHelp(k)],
        for (final type in ItemType.values) typeLabel(type),
        for (final d in [Difficulty.easy, Difficulty.medium, Difficulty.hard]) difficultyLabel(d),
        marksText(1),
        marksText(3),
        marksText(1.5),
        questionsText(1),
        questionsText(12),
        studentsText(1),
        studentsText(30),
        partsText(1),
        partsText(3),
        groupsText(2),
        groupLine(groupOf(9, 3)),
        assignLabel([]),
        assignLabel(['10 B']),
        assignLabel(['10 B', '10 A', '9 C']),
        joinNames(['10 B', '10 A', '9 C']),
        typeMixLine([q(1, QuestionType.mcq), q(2, QuestionType.nat), q(3, QuestionType.fillBlank), q(4, QuestionType.match), q(5, QuestionType.ordering), groupOf(9, 3)]),
        optionsLine(draft),
        optionsLine(draft.copyWith(allowLate: false, shuffle: false, doodleHints: false, showAnswers: false)),
        studentDue(DateTime(2026, 11, 26, 9), now),
        studentDue(DateTime(2026, 11, 27, 9), now),
        studentDue(DateTime(2026, 12, 1, 9), now),
        studentDue(DateTime(2026, 12, 9, 9), now),
        classesError,
        questionsError,
        titleMissing,
        dueMissing,
        duePassed,
        lateBeforeDue,
        t.assignments.sources.paper.added(n: 1, title: 'T'),
        t.assignments.sources.paper.added(n: 3, title: 'T'),
        t.assignments.sources.past.rightOn(rate: '86%', name: '10 B', date: 'Wed, 18 Nov'),
        t.assignments.errors.load.classes,
        t.assignments.errors.assign,
        t.assignments.assigned.bodyDue(students: studentsText(14), title: 'T', due: 'Fri, 27 Nov, 11:59 pm'),
      ];
      for (final line in lines) {
        expect(line, isNotEmpty);
        expect(line, isNot(contains('{')), reason: line);
        expect(line, isNot(contains('\u0001')), reason: line);
      }
    });
  }

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final (name, size) in [('desktop', const Size(1440, 1100)), ('phone', const Size(380, 900))]) {
      testWidgets('every step and source lays out in ${lang.name} on $name', (tester) async {
        configurePlurals();
        LocaleSettings.setLocaleSync(lang);
        addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
        final l = lang.strings.assignments;
        final server = FakeServer();
        server.bankQuestions = [
          ...server.bankQuestions,
          groupJson(7, 'Series circuit', 'A 6 V battery, a 2 Ω and a 4 Ω resistor are in series with an ammeter.', [
            question(30, 'fill_blank', 'The SI unit of current is the {{1}}.', 1),
            question(31, 'nat', 'Find the potential difference across the 4 Ω resistor.', 2),
          ]),
        ];
        NewAssignmentCubit.clearParked();
        NewAssignmentPage.debugCreateCubit = () => NewAssignmentCubit(api: server.api, clock: () => DateTime(2026, 11, 26, 15), searchDelay: Duration.zero);
        addTearDown(() => NewAssignmentPage.debugCreateCubit = null);
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
        final compact = size.width < 560;

        final problems = await problemsIn(() async {
          final router = _router('/assignments/new/class?class=3&paper=5');
          await tester.pumpWidget(MaterialApp.router(routerConfig: router, theme: TarkloTheme.day));
          await tester.pumpAndSettle();
          expect(find.text(l.classStep.title), findsOneWidget);
          expect(find.text('Who is it for?'), findsNothing);
          expect(find.text(l.page.title), findsOneWidget);

          Future<void> tap(String text) async {
            await tester.ensureVisible(find.text(text));
            await tester.tap(find.text(text));
            await tester.pumpAndSettle();
          }

          for (final step in ['questions', 'settings', 'review']) {
            router.go('/assignments/new/$step?class=3&paper=5');
            await tester.pumpAndSettle();
            if (step == 'questions') {
              expect(find.text(l.questions.title), findsOneWidget);
              await tap(l.sources.paper.allPapers);
              await tap(compact ? l.questions.tabs.bankShort : l.questions.tabs.bank);
              await tap('Series circuit');
              await tap(compact ? l.questions.tabs.pastShort : l.questions.tabs.past);
              expect(find.textContaining('86%'), findsOneWidget);
            }
            if (step == 'settings') expect(find.text(l.settings.title), findsOneWidget);
            if (step == 'review') {
              expect(find.text(l.review.title), findsOneWidget);
              await tap(l.folio.ask);
            }
          }
          await tap(l.footer.assignTo(name: '10 B'));
          expect(find.text(l.assigned.title(names: '10 B')), findsOneWidget);
          expect(find.text(l.page.titleSent), findsOneWidget);
        });
        expect(problems, isEmpty, reason: problems.join('\n'));
      });
    }
  }
}
