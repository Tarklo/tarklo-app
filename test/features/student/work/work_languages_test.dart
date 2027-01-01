import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/work/answers/answer_logic.dart';
import 'package:tarklo/features/student/work/state/work_cubit.dart';
import 'package:tarklo/features/student/work/state/work_items.dart';
import 'package:tarklo/features/student/work/state/work_text.dart';
import 'package:tarklo/features/student/work/student_work_page.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'fake_work_server.dart';
import 'language_support.dart';

/// A work screen in Hindi, Marathi and Tamil: each answer type, the review, the wait after handing
/// in and the marked result, on a phone and on a desktop, and the lines the code builds.
void main() {
  late FakeWorkServer server;

  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  setUp(() {
    server = FakeWorkServer();
    StudentWorkPage.debugCreateCubit = (id) => WorkCubit(assignmentId: id, api: server.api, saveDelay: const Duration(milliseconds: 10));
  });

  tearDown(() => StudentWorkPage.debugCreateCubit = null);

  Future<void> open(WidgetTester tester, String location, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final router = GoRouter(
      initialLocation: location,
      routes: [
        ShellRoute(
          builder: (context, state, child) => Scaffold(body: child),
          routes: [
            GoRoute(path: '/student/homework', builder: (context, state) => const Text('Homework page')),
            GoRoute(
              path: '/student/assignments/:id',
              pageBuilder: (context, state) => NoTransitionPage(
                key: ValueKey('student-work-${state.pathParameters['id']}'),
                child: StudentWorkPage(assignmentId: int.parse(state.pathParameters['id']!), step: state.uri.queryParameters['step']),
              ),
            ),
          ],
        ),
      ],
    );
    await tester.pumpWidget(MaterialApp.router(routerConfig: router, theme: TarkloTheme.day));
    await tester.pumpAndSettle();
  }

  for (final lang in indicLanguages) {
    test('the lines built in code read whole in ${lang.name}', () {
      useLanguage(lang);
      final detail = StudentAssignmentDetail.fromJson(detailJson());
      final all = detail.questions;
      expectWhole([
        for (final k in AssignmentKind.values) kindText(k),
        questionsText(1),
        questionsText(7),
        marksText(1),
        marksText(2.5),
        wordsText(1),
        wordsText(120),
        teacherFallback(),
        teacherFallback(capital: true),
        dueText(null),
        dueText(DateTime.now()),
        dueText(DateTime.now().add(const Duration(days: 1))),
        dueText(DateTime.now().add(const Duration(days: 9))),
        dueText(DateTime.now().subtract(const Duration(days: 9))),
        wordCountLabel(1, null),
        wordCountLabel(120, const WordRange(min: 150, max: 200)),
        wordCountLabel(120, const WordRange(min: 150, max: 0)),
        wordCountLabel(120, const WordRange(min: 0, max: 200)),
        loadFailed,
        saveFailed,
        photoFailed,
        submitFailed,
        askFailed,
        for (final q in all) typeLabelOf(q),
        for (final item in buildItems(all)) item.typeLabel,
        for (final preset in [Preset.trueFalse, Preset.assertionReason, Preset.essay]) typeLabelOf(StudentQuestion.fromJson({...questions().first, 'preset': preset.wire})),
        for (final q in all)
          answerSummary(q, const {
            'attachments': [1],
          }),
      ]);
    });

    for (final (name, size) in screenSizes) {
      final tall = tallOf(size, 4200);
      for (final step in const ['q1', 'q2', 'q3', 'q4', 'q5', 'q6', 'q7', 'review']) {
        testWidgets('shows $step in ${lang.name} on $name', (tester) async {
          useLanguage(lang);
          final l = lang.strings.student.work;
          final problems = await problemsIn(() async {
            await open(tester, '/student/assignments/$assignmentId?step=$step', tall);
            expect(find.text('Electricity · test 3'), findsOneWidget);
            if (step == 'review') {
              expect(find.text(l.review.title), findsOneWidget);
              expect(find.text('Review before you submit'), findsNothing);
            } else {
              expect(find.text(l.question.previous), findsOneWidget);
              expect(find.text(l.attempt.questions), findsWidgets);
              expect(find.text('Previous'), findsNothing);
            }
          });
          expect(problems, isEmpty);
        });
      }

      testWidgets('walks to the confirm step in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final l = lang.strings.student.work;
        final problems = await problemsIn(() async {
          await open(tester, '/student/assignments/$assignmentId?step=review', tall);
          await tester.tap(find.text(l.review.submitKind(kind: lang.strings.student.work.kinds.test.toLowerCase())));
          await tester.pumpAndSettle();
          expect(find.text(l.review.confirmTitle(title: 'Electricity · test 3')), findsOneWidget);
          expect(find.text(l.review.confirmBody(answered: 0, total: 6)), findsOneWidget);
        });
        expect(problems, isEmpty);
      });

      testWidgets('shows Doodle off and the working photo help in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        server.detail = detailJson(doodleHints: false);
        final l = lang.strings.student.work;
        final problems = await problemsIn(() async {
          await open(tester, '/student/assignments/$assignmentId?step=q3', tall);
          expect(find.text(l.page.doodleOff(kind: l.kinds.test.toLowerCase())), findsOneWidget);
          expect(find.text(l.answers.working.add), findsOneWidget);
          expect(find.text(l.answers.working.optional(teacher: 'Ms Iyer')), findsNothing);
          expect(find.text(l.answers.working.method(teacher: 'Ms Iyer')), findsOneWidget);
        });
        expect(problems, isEmpty);
      });

      testWidgets('shows the calm wait after handing in in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        server.detail = detailJson(status: 'handed_in', submission: {'submittedAt': '2026-11-30T10:00:00Z', 'released': false, 'answers': <dynamic>[]});
        final l = lang.strings.student.work;
        final problems = await problemsIn(() async {
          await open(tester, '/student/assignments/$assignmentId', tall);
          expect(find.text(l.page.handedIn), findsOneWidget);
          expect(find.text(l.handedIn.marksLater(teacher: 'Ms Iyer')), findsOneWidget);
          await tester.tap(find.text(l.handedIn.show));
          await tester.pumpAndSettle();
          expect(find.text(l.handedIn.yourAnswers), findsOneWidget);
          expect(find.text(l.handedIn.hide), findsOneWidget);
        });
        expect(problems, isEmpty);
      });

      testWidgets('shows the marked result and the question to the teacher in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        server.detail = detailJson(submission: releasedSubmission(), status: 'marked', score: 2, percent: 50);
        final l = lang.strings.student.work;
        final problems = await problemsIn(() async {
          await open(tester, '/student/assignments/$assignmentId', tall);
          expect(find.text(l.result.list.title), findsOneWidget);
          expect(find.text(l.result.box.lastN(n: 3, subject: 'Physics')), findsOneWidget);
          await tester.tap(find.text(l.result.list.lostOnly));
          await tester.pumpAndSettle();
          await tester.tap(find.text(l.result.question.askAbout).first);
          await tester.pumpAndSettle();
          expect(find.text(l.result.question.askBody(teacher: 'Ms Iyer')), findsOneWidget);
          await tester.tap(find.text(l.result.question.send(teacher: 'Ms Iyer')));
          await tester.pumpAndSettle();
          expect(find.text(l.result.question.sent(teacher: 'Ms Iyer')), findsOneWidget);
          expect(find.text(l.result.box.whereWent(marks: marksText(3))), findsOneWidget);
        });
        expect(problems, isEmpty);
      });
    }
  }
}
