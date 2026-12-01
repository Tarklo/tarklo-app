import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/homework/state/homework_logic.dart';
import 'package:tarklo/features/student/homework/state/homework_text.dart';
import 'package:tarklo/features/student/homework/widgets/homework_parts.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../work/language_support.dart';
import 'homework_test.dart' show items, now, pumpHomework, server;

/// The student's Homework in Hindi, Marathi and Tamil: the list, the tabs, the week strip and the
/// opened piece in each language, and the lines the code builds.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final lang in indicLanguages) {
    test('the lines built in code read whole in ${lang.name}', () {
      useLanguage(lang);
      expectWhole([
        for (final k in AssignmentKind.values) kindText(k),
        for (final tab in HomeworkTab.values) tab.label,
        for (final g in DueGroup.values) g.label,
        questionsText(1),
        questionsText(6),
        marksText(1),
        marksText(1.5),
        marksText(20),
        thingsText(1),
        thingsText(3),
        aboutText(15),
        aboutText(60),
        aboutText(80),
        dueWhen(null),
        dueWhen(now),
        for (final a in items()) rowMeta(a),
      ]);
    });

    for (final (name, size) in screenSizes) {
      final tall = tallOf(size);
      testWidgets('shows the list and an opened piece in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final l = lang.strings.student.homework;
        final problems = await problemsIn(() async {
          await pumpHomework(tester, size: tall, location: '/student/homework?assignment=11');
          expect(find.text(l.page.title), findsOneWidget);
          expect(find.text(l.page.subtitle), findsOneWidget);
          expect(find.text(l.groups.today), findsOneWidget);
          expect(find.text(l.tabs.todo), findsWidgets);
          expect(find.text('Homework'), findsNothing);
        });
        expect(problems, isEmpty);
      });

      testWidgets('shows the done and missed lists in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final problems = await problemsIn(() async {
          await pumpHomework(tester, size: tall, location: '/student/homework?tab=done&assignment=20');
          await pumpHomework(tester, size: tall, location: '/student/homework?tab=missed&assignment=30');
        });
        expect(problems, isEmpty);
      });

      testWidgets('asks for more time in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final l = lang.strings.student.homework.detail;
        final problems = await problemsIn(() async {
          await pumpHomework(tester, size: tall, location: '/student/homework?tab=missed&assignment=30');
          await tester.pump(const Duration(milliseconds: 100));
          expect(find.text(l.actions.doNow), findsOneWidget);
          await tester.tap(find.text(l.actions.askMore));
          await tester.pumpAndSettle();
          expect(find.text(l.ask.title(teacher: 'Ms Iyer')), findsOneWidget);
          expect(find.text(l.ask.hint), findsOneWidget);
          await tester.tap(find.text(l.ask.send(teacher: 'Ms Iyer')));
          await tester.pumpAndSettle();
          expect(find.text(lang.strings.student.homework.errors.writeFirst), findsOneWidget);
        });
        expect(problems, isEmpty);
      });

      testWidgets('says so when a list is empty in ${lang.name} on $name', (tester) async {
        useLanguage(lang);
        final l = lang.strings.student.homework.empty;
        final problems = await problemsIn(() async {
          await pumpHomework(
            tester,
            size: tall,
            respond: server(homework: []),
            location: '/student/homework?tab=missed',
          );
          expect(find.text(l.missedTitle), findsOneWidget);
          expect(find.text(l.missedBody), findsOneWidget);
        });
        expect(problems, isEmpty);
      });
    }
  }
}
