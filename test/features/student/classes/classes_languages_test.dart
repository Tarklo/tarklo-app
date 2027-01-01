import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/classes/state/classes_logic.dart';
import 'package:tarklo/features/student/classes/state/classes_text.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../work/language_support.dart';
import 'fakes.dart';
import 'student_classes_page_test.dart' show pumpClasses;

/// The student's Classes in Hindi, Marathi and Tamil: the list, every tab, joining a class and the
/// menu in each language, and the lines the code builds.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final lang in indicLanguages) {
    test('the lines built in code read whole in ${lang.name}', () {
      useLanguage(lang);
      final now = DateTime(2026, 12, 2, 10);
      final due = DateTime(2026, 12, 2, 17);
      final todo = StudentAssignment.fromJson(work(40, 4, 'Essay plan', days: 0));
      expectWhole([
        for (final k in AssignmentKind.values) kindText(k),
        for (final tab in StudentClassTab.values) tab.label,
        questionsText(1),
        questionsText(9),
        marksText(1),
        marksText(2.5),
        for (final offset in [-9, -1, 0, 1, 2, 12]) ...[
          dueText(due.add(Duration(days: offset)), now: now),
          relDayText(due.add(Duration(days: offset)), now: now),
          dueShort(due.add(Duration(days: offset)), now: now),
        ],
        dueText(null),
        dueShort(null),
        toDoLabel(0),
        toDoLabel(3),
        waitingLine(const [], '', now: now),
        waitingLine(const [], 'Ms Iyer', now: now),
        waitingLine([todo], 'Ms Iyer', now: now),
        waitingLine([todo, todo, todo], 'Ms Iyer', now: now),
        for (final a in [todo]) ...[classworkMeta(a), workStatus(a, now: now).label],
        loadClassesError,
        noClassForCode,
        codeTooShort,
        for (final entry in timetableFor([], 1)) entry.label,
      ]);
    });

    for (final (name, size) in screenSizes) {
      for (final tab in const ['stream', 'classwork', 'materials', 'people']) {
        testWidgets('shows $tab in ${lang.name} on $name', (tester) async {
          useLanguage(lang);
          final l = lang.strings.student.classes;
          final problems = await problemsIn(() async {
            await pumpClasses(tester, location: '/student/classes?class=1&tab=$tab', size: tallOf(size, 4200));
            expect(find.text(l.page.title), findsWidgets);
            expect(find.text(l.join.title), findsOneWidget);
            expect(find.text('Classes'), findsNothing);
            switch (tab) {
              case 'stream':
                expect(find.text(l.stream.comingUp), findsOneWidget);
                expect(find.text(l.stream.timetable), findsOneWidget);
                expect(find.text(l.stream.pinned), findsOneWidget);
              case 'classwork':
                expect(find.text(l.status.missed), findsOneWidget);
                expect(find.text(l.status.waiting), findsOneWidget);
              case 'materials':
                expect(find.text(l.materials.askDoodle), findsNWidgets(2));
                expect(find.text(l.materials.open), findsNWidgets(2));
              case 'people':
                expect(find.text(l.people.privacy), findsOneWidget);
                expect(find.text(l.people.you), findsOneWidget);
            }
          });
          expect(problems, isEmpty);
        });
      }

      testWidgets('joins a class from a code in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final l = lang.strings.student.classes;
        final problems = await problemsIn(() async {
          final (_, server, _) = await pumpClasses(tester, location: '/student/classes?code=k4x92q', size: tallOf(size, 4200));
          expect(find.text(l.join.found), findsOneWidget);
          server.on('GET /me/assignments', (_) => [work(40, 4, 'Essay plan', days: 0)]);
          await tester.tap(find.text(l.join.join));
          await tester.pumpAndSettle();
          expect(find.text(l.join.youAreIn(name: '10 C')), findsOneWidget);
          expect(find.text(l.join.startHomework), findsOneWidget);
          await tester.pump(const Duration(seconds: 7));
          await tester.pumpAndSettle();
        });
        expect(problems, isEmpty);
      });

      testWidgets('an unknown or short code says so in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final l = lang.strings.student.classes;
        final problems = await problemsIn(() async {
          await pumpClasses(tester, size: tallOf(size, 4200));
          await tester.tap(find.text(l.join.find));
          await tester.pumpAndSettle();
          expect(find.text(l.errors.codeTooShort), findsOneWidget);
        });
        expect(problems, isEmpty);
      });

      testWidgets('the class menu mutes and asks before leaving in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final l = lang.strings.student.classes;
        final problems = await problemsIn(() async {
          await pumpClasses(tester, location: '/student/classes?class=1', size: tallOf(size, 4200));
          await tester.tap(find.bySemanticsLabel(l.header.more(title: 'Physics · 10 B')));
          await tester.pumpAndSettle();
          await tester.tap(find.text(l.header.mute));
          await tester.pumpAndSettle();
          expect(find.text(l.header.muted), findsOneWidget);
          expect(find.text(l.toasts.muted(title: 'Physics · 10 B')), findsOneWidget);
          await tester.pump(const Duration(seconds: 7));
          await tester.pumpAndSettle();
          await tester.tap(find.bySemanticsLabel(l.header.more(title: 'Physics · 10 B')));
          await tester.pumpAndSettle();
          await tester.tap(find.text(l.header.leave));
          await tester.pumpAndSettle();
          expect(find.text(l.leave.title(title: 'Physics · 10 B')), findsOneWidget);
        });
        expect(problems, isEmpty);
      });

      testWidgets('a class with nothing in it reads gently in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final l = lang.strings.student.classes;
        final problems = await problemsIn(() async {
          await pumpClasses(tester, location: '/student/classes?class=3&tab=classwork', size: tallOf(size, 4200));
          expect(find.text(l.classwork.emptyTitle), findsOneWidget);
          await tester.tap(find.text(l.tabs.stream));
          await tester.pumpAndSettle();
          expect(find.text(l.stream.emptyTitle), findsOneWidget);
        });
        expect(problems, isEmpty);
      });
    }
  }
}
