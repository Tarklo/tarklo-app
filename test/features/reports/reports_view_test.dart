import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/reports/state/export_cubit.dart';
import 'package:tarklo/features/reports/state/reports_cubit.dart';
import 'package:tarklo/features/reports/widgets/class_view.dart';
import 'package:tarklo/features/reports/widgets/report_header.dart';
import 'package:tarklo/features/reports/widgets/student_view.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'fixtures.dart';

/// Lets the entrances, counters and charts finish. (pumpAndSettle never returns: the Folio mascot idles forever.)
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// The Reports screen's own pieces (header, export step, filters and the class or student view) on a
/// fake server. Motion stays on, since the page's AnimatedSize needs it.
Future<(ReportsCubit, ExportCubit)> pumpReports(WidgetTester tester, {Size size = const Size(1440, 2200), int? classId, String? studentId}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final api = TarkloApi(dio: fakeDio(reportsServer()));
  final reports = ReportsCubit(api: api);
  final export = ExportCubit(api: api, saver: (bytes, name, mime) async => name, loadMark: () async => null, clock: () => DateTime(2026, 11, 26));
  addTearDown(reports.close);
  addTearDown(export.close);
  await tester.pumpWidget(
    MaterialApp(
      theme: TarkloTheme.day,
      home: Scaffold(
        body: MultiBlocProvider(
          providers: [
            BlocProvider<ReportsCubit>.value(value: reports),
            BlocProvider<ExportCubit>.value(value: export),
          ],
          child: SingleChildScrollView(
            child: TkPageFrame(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const ReportHeader(),
                  const ExportPanel(),
                  const ReportFilters(),
                  BlocBuilder<ReportsCubit, ReportsState>(
                    buildWhen: (a, b) => a.view != b.view,
                    builder: (context, s) => s.view == ReportsView.student ? const StudentView() : const ClassView(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
  unawaited(reports.start(classId: classId, studentId: studentId));
  await settle(tester);
  return (reports, export);
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('in English', () {
    testWidgets('the class view reads as it always did', (tester) async {
      await pumpReports(tester);
      expect(tester.takeException(), isNull);
      expect(find.text('How your classes are doing'), findsOneWidget);
      expect(find.text('3 classes, 39 students · this term · 7 Sep – 29 Nov'), findsOneWidget);
      expect(find.text('Average over time'), findsOneWidget);
      expect(find.text('+3 pts'), findsOneWidget);
      expect(find.text('Students who need a look'), findsOneWidget);
      expect(find.text('Last 6 months'), findsNothing);
    });

    testWidgets('the student view reads as it always did', (tester) async {
      await pumpReports(tester, classId: 1, studentId: 's-kabir');
      expect(tester.takeException(), isNull);
      expect(find.text('How Kabir is doing'), findsOneWidget);
      expect(find.text('10 B · roll 07 · this term'), findsOneWidget);
      expect(find.text('3rd of 14 in 10 B, by average'), findsOneWidget);
      expect(find.text('Top 30%'), findsOneWidget);
      expect(find.text('1 late · 1 missing'), findsOneWidget);
      expect(find.text('Due Thu, 10 Sep'), findsNothing);
    });

    testWidgets('report cards ask which class first', (tester) async {
      final (_, export) = await pumpReports(tester);
      export.askForClass();
      await settle(tester);
      expect(find.text('Report cards for which class?'), findsOneWidget);
      expect(find.text('Report cards are made one class at a time, a page for each student.'), findsOneWidget);
    });
  });

  for (final lang in const [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
    group('in ${lang.name}', () {
      setUp(() {
        configurePlurals();
        LocaleSettings.setLocaleSync(lang);
      });
      tearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));

      for (final size in const [Size(1440, 2400), Size(820, 3200), Size(380, 4200)]) {
        testWidgets('the class view speaks ${lang.name} without overflow at ${size.width.toInt()}px', (tester) async {
          await pumpReports(tester, size: size);
          expect(tester.takeException(), isNull);
          final l = lang.strings.reports;
          expect(find.text(l.header.titleClasses), findsOneWidget);
          expect(find.text(l.weekly.title), findsOneWidget);
          expect(find.text(l.chapters.title), findsOneWidget);
          expect(find.text(l.spread.title), findsOneWidget);
          expect(find.text(l.watchlist.title), findsOneWidget);
          expect(find.text(l.kpi.onTime), findsOneWidget);
          expect(find.text(l.folio.weakest), findsOneWidget);
          expect(find.text('Average over time'), findsNothing);
          expect(find.text('By chapter'), findsNothing);
          expect(find.text('Students who need a look'), findsNothing);
        });

        testWidgets('the student view speaks ${lang.name} without overflow at ${size.width.toInt()}px', (tester) async {
          await pumpReports(tester, size: size, classId: 1, studentId: 's-kabir');
          expect(tester.takeException(), isNull);
          final l = lang.strings.reports;
          expect(find.text(l.header.titleStudent(name: 'Kabir')), findsOneWidget);
          expect(find.text(l.work.title), findsOneWidget);
          expect(find.text(l.lost.title), findsOneWidget);
          expect(find.text(l.assignments.sub), findsOneWidget);
          expect(find.text(l.student.standingLine(rank: lang.strings.reports.labels.ordinal(n: 3), total: 14, className: '10 B')), findsOneWidget);
          expect(find.text(l.student.card), findsOneWidget);
          expect(find.text('Where marks are lost'), findsNothing);
          expect(find.text('Newest first'), findsNothing);
        });
      }

      testWidgets('the export step and the student picker speak ${lang.name}', (tester) async {
        final l = lang.strings.reports;
        final (_, export) = await pumpReports(tester, size: const Size(1440, 2400), classId: 1, studentId: 's-kabir');
        export.askForClass();
        await settle(tester);
        expect(tester.takeException(), isNull);
        expect(find.text(l.export.whichClass), findsOneWidget);
        expect(find.text(l.export.oneClassAtATime), findsOneWidget);
        export.dismiss();
        await settle(tester);
        await tester.tap(find.text('Kabir Mehta').first);
        await settle(tester);
        expect(find.byType(TextField), findsOneWidget);
        expect(find.text(l.picker.find), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    });
  }
}
