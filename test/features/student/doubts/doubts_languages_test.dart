import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/doubts/state/doubts_cubit.dart';
import 'package:tarklo/features/student/doubts/state/doubts_logic.dart';
import 'package:tarklo/features/student/doubts/widgets/doubt_thread.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../doodle_home/language_check.dart';
import 'doubts_fakes.dart';
import 'doubts_view_test.dart' show pumpDoubts;

/// My doubts in Hindi, Marathi and Tamil: the lines built in code, and the list and the thread
/// pumped on a desktop and a phone.
void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  for (final lang in AppLocale.values) {
    test('the lines built in code read whole in ${lang.name}', () {
      inLanguage(lang);
      final d = Doubt.fromJson(doubtJson(1, where: whereJson()));
      final lines = <String>[
        for (final tab in DoubtsTab.values) tab.label,
        for (final s in DoubtStatus.values) doubtLook(s).label,
        whereLabel(d),
        whereLabel(Doubt.fromJson(doubtJson(1, kind: 'mark_query', where: whereJson()))),
        whereLabel(Doubt.fromJson(doubtJson(1, kind: 'mark_query'))),
        whereLabel(Doubt.fromJson(doubtJson(1, kind: 'extension', where: whereJson()))),
        whereLabel(Doubt.fromJson(doubtJson(1, kind: 'extension'))),
        whereLabel(Doubt.fromJson(doubtJson(1, doodleChatId: 4))),
        whereLabel(Doubt.fromJson(doubtJson(1))),
        whenLabel(DateTime.now()),
        whenLabel(DateTime.now().subtract(const Duration(days: 1))),
        teacherFor(d, const {}),
        doubtsLoadError,
        doubtLoadError,
        doubtMissing,
        solveError,
        withdrawError,
        replyError,
        stillConfusedStart,
      ];
      lines.forEach(expectWhole);
      if (lang != AppLocale.en) {
        expect(doubtLook(DoubtStatus.answered).label, isNot('Answered'));
        expect(teacherFor(d, const {}), isNot('your teacher'));
      }
    });
  }

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    for (final (name, size) in languageSizes) {
      testWidgets('shows the list and an answered thread in ${lang.name} on $name', (tester) async {
        inLanguage(lang);
        final l = lang.strings.student.doubts;
        final problems = await problemsIn(() async {
          await pumpDoubts(tester, standardDoubtsServer(), size: size);
          expect(find.text(l.page.title), findsOneWidget);
          expect(find.text('${l.list.openTab} · 3'), findsOneWidget);
          expect(find.text('${l.list.solvedTab} · 1'), findsOneWidget);
          expect(find.text(l.status.answered), findsWidgets);
          expect(find.text(l.status.waiting), findsOneWidget);
          expect(find.text(l.actions.thanks), findsOneWidget);
          expect(find.text(l.actions.stillConfused), findsOneWidget);
          expect(find.text(l.thread.openChat), findsOneWidget);
          expect(find.text('Open · 3'), findsNothing);
          expect(find.text('Thanks, got it'), findsNothing);
        });
        expect(problems, isEmpty);
      });

      testWidgets('a waiting doubt names the teacher, or says "your teacher", in ${lang.name} on $name', (tester) async {
        inLanguage(lang);
        final l = lang.strings.student.doubts;
        final problems = await problemsIn(() async {
          final server = standardDoubtsServer();
          await pumpDoubts(tester, server, size: size, location: '/student/doubts?doubt=2&tab=open');
          expect(find.text(l.notes.waiting(teacher: 'Ms Iyer')), findsOneWidget);
          expect(find.text(l.actions.withdraw), findsOneWidget);
        });
        expect(problems, isEmpty);

        final bare = standardDoubtsServer()..on('GET /classes', (_) => <Object?>[]);
        final again = await problemsIn(() async {
          await pumpDoubts(tester, bare, size: size, location: '/student/doubts?doubt=2&tab=open');
          expect(find.text(l.notes.waitingYours), findsOneWidget);
        });
        expect(again, isEmpty);
      });

      testWidgets('the empty states read in ${lang.name} on $name', (tester) async {
        inLanguage(lang);
        final l = lang.strings.student.doubts;
        final problems = await problemsIn(() async {
          final server = standardDoubtsServer()..on('GET /me/doubts', (_) => <Object?>[]);
          await pumpDoubts(tester, server, size: size);
          expect(find.text(l.list.openTitle), findsOneWidget);
          expect(find.text(l.thread.noneTitle), findsOneWidget);
          expect(find.text(l.thread.noneBody), findsOneWidget);
        });
        expect(problems, isEmpty);
      });
    }
  }
}
