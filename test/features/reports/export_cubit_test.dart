import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/reports/state/export_cubit.dart';

import 'fixtures.dart';

void main() {
  late List<(List<int>, String, String)> saved;
  late FakeAdapter adapter;

  ExportCubit cubitWith(Future<ResponseBody> Function(RequestOptions) respond) {
    saved = [];
    final dio = fakeDio(respond);
    adapter = dio.httpClientAdapter as FakeAdapter;
    return ExportCubit(
      api: TarkloApi(dio: dio),
      saver: (bytes, name, mime) async {
        saved.add((bytes, name, mime));
        return name;
      },
      loadMark: () async => null,
      clock: () => DateTime(2026, 11, 26),
    );
  }

  test('report cards fetch every student with progress and save one PDF', () async {
    final cubit = cubitWith(reportsServer());
    final progress = <String>[];
    final sub = cubit.stream.listen((s) {
      if (s.running == ExportKind.reportCards) progress.add('${s.done}/${s.total}');
    });
    await cubit.reportCards(classId: 1, className: '10 B', weeks: 12);
    await sub.cancel();
    expect(progress, ['0/0', '0/2', '1/2', '2/2']);
    expect(adapter.requests.map((r) => r.path), ['/classes/1/students', '/reports/students/s-kabir', '/reports/students/s-ishita']);
    expect(saved.single.$2, 'tarklo-report-cards-10-b-2026-11-26.pdf');
    expect(saved.single.$3, 'application/pdf');
    expect(ascii.decode(saved.single.$1.take(4).toList()), '%PDF');
    expect(cubit.state.busy, isFalse);
    expect(cubit.state.savedTick, 1);
    expect(cubit.state.savedMessage, contains('Report cards for 10 B saved'));
  });

  test('a failed student report stops with an inline error, and nothing is saved', () async {
    final cubit = cubitWith(reportsServer(override: (o) => o.path == '/reports/students/s-ishita' ? Future.value(jsonBody({'error': 'x'}, 500)) : null));
    await cubit.reportCards(classId: 1, className: '10 B', weeks: 12);
    expect(cubit.state.failed, ExportKind.reportCards);
    expect(cubit.state.error, ExportCubit.reportCardsErrorText);
    expect(cubit.state.classId, 1);
    expect(saved, isEmpty);
  });

  test('a class with no students says so', () async {
    final cubit = cubitWith(reportsServer(override: (o) => o.path == '/classes/1/students' ? Future.value(jsonBody(<Object>[])) : null));
    await cubit.reportCards(classId: 1, className: '10 B', weeks: 12);
    expect(cubit.state.error, 'No students in 10 B yet.');
  });

  test('without a class, report cards ask which one first', () async {
    final cubit = cubitWith(reportsServer());
    cubit.askForClass();
    expect(cubit.state.pickClass, isTrue);
    expect(cubit.state.panelOpen, isTrue);
    cubit.dismiss();
    expect(cubit.state.panelOpen, isFalse);
  });

  test('the summary PDF and the spreadsheet are saved under clear names', () async {
    final cubit = cubitWith(reportsServer());
    final o = ReportOverview.fromJson(overviewJson());
    await cubit.exportOverviewPdf(o, scope: 'All classes');
    await cubit.exportOverviewSpreadsheet(o, scope: 'All classes');
    expect(saved.map((s) => s.$2), ['tarklo-report-all-classes-12-weeks-2026-11-26.pdf', 'tarklo-marks-all-classes-12-weeks-2026-11-26.csv']);
    expect(ascii.decode(saved.first.$1.take(4).toList()), '%PDF');
    expect(saved.last.$1.take(3), [0xEF, 0xBB, 0xBF]); // BOM, so spreadsheet apps read UTF-8
    expect(utf8.decode(saved.last.$1), contains('Tarklo report,All classes'));
    expect(cubit.state.savedTick, 2);
  });

  test("one student's report card and marks", () async {
    final cubit = cubitWith(reportsServer());
    final r = StudentReport.fromJson(studentJson('s-kabir', 1));
    await cubit.exportStudentPdf(r, weeks: 12);
    await cubit.exportStudentSpreadsheet(r, weeks: 12);
    expect(saved.map((s) => s.$2), ['tarklo-report-card-kabir-mehta-2026-11-26.pdf', 'tarklo-marks-kabir-mehta-2026-11-26.csv']);
  });
}
