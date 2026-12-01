import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart' show TkAssets;

import '../export/file_saver.dart';
import '../export/report_csv.dart';
import '../export/report_pdf.dart';
import '../report_format.dart';

enum ExportKind { pdf, spreadsheet, reportCards }

class ExportState {
  const ExportState({
    this.running,
    this.done = 0,
    this.total = 0,
    this.classId,
    this.className = '',
    this.pickClass = false,
    this.error,
    this.failed,
    this.savedTick = 0,
    this.savedMessage = '',
  });

  final ExportKind? running;

  /// Report cards made so far, of [total].
  final int done;
  final int total;
  final int? classId;
  final String className;

  /// Report cards are made for one class: the page asks which.
  final bool pickClass;
  final String? error;
  final ExportKind? failed;

  /// Bumps on every saved file so the page can confirm it with a toast.
  final int savedTick;
  final String savedMessage;

  bool get busy => running != null;

  /// The inline panel under the header is open.
  bool get panelOpen => pickClass || running == ExportKind.reportCards || failed == ExportKind.reportCards;
}

/// The Export menu: a summary PDF, a spreadsheet of the overview tables, and report cards
/// (one page per student of a class, fetched one by one with progress).
class ExportCubit extends Cubit<ExportState> {
  ExportCubit({TarkloApi? api, SaveFile? saver, Future<String?> Function()? loadMark, DateTime Function()? clock})
    : _api = api ?? TarkloApi.instance,
      _save = saver ?? saveReportFile,
      _loadMark = loadMark ?? _defaultMark,
      _clock = clock ?? DateTime.now,
      super(const ExportState());

  final TarkloApi _api;
  final SaveFile _save;
  final Future<String?> Function() _loadMark;
  final DateTime Function() _clock;
  int _run = 0;

  static String get reportCardsErrorText => t.reports.errors.reportCards;
  static String get fileErrorText => t.reports.errors.file;

  static Future<String?> _defaultMark() async {
    try {
      return await rootBundle.loadString(TkAssets.markInk);
    } catch (_) {
      return null;
    }
  }

  @override
  void emit(ExportState state) {
    if (!isClosed) super.emit(state);
  }

  String _stamp() => isoDate(_clock());

  /// [scope] is "All classes" or a class name; it heads the PDF (always English, see report_pdf.dart)
  /// and names the files. [scopeLabel] is the same in the language showing now, for the spreadsheet.
  Future<void> exportOverviewPdf(ReportOverview o, {required String scope}) => _single(ExportKind.pdf, () async {
    final bytes = await overviewPdf(o, scope: scope, markSvg: await _loadMark(), now: _clock());
    return (bytes, 'tarklo-report-${slug(scope)}-${o.weeks}-weeks-${_stamp()}.pdf', 'application/pdf'); // i18n-ignore
  });

  Future<void> exportOverviewSpreadsheet(ReportOverview o, {required String scope, String? scopeLabel}) => _single(ExportKind.spreadsheet, () async {
    final bytes = utf8.encode('\uFEFF${overviewCsv(o, scope: scopeLabel ?? scope)}');
    return (bytes, 'tarklo-marks-${slug(scope)}-${o.weeks}-weeks-${_stamp()}.csv', 'text/csv'); // i18n-ignore
  });

  Future<void> exportStudentPdf(StudentReport r, {required int weeks}) => _single(ExportKind.pdf, () async {
    final bytes = await reportCardsPdf([r], weeks: weeks, markSvg: await _loadMark(), now: _clock());
    return (bytes, 'tarklo-report-card-${slug(r.student.name)}-${_stamp()}.pdf', 'application/pdf'); // i18n-ignore
  });

  Future<void> exportStudentSpreadsheet(StudentReport r, {required int weeks}) => _single(ExportKind.spreadsheet, () async {
    final bytes = utf8.encode('\uFEFF${studentCsv(r, weeks: weeks)}');
    return (bytes, 'tarklo-marks-${slug(r.student.name)}-${_stamp()}.csv', 'text/csv'); // i18n-ignore
  });

  /// Report cards need a class: open the inline "pick a class" step.
  void askForClass() => emit(ExportState(pickClass: true, savedTick: state.savedTick, savedMessage: state.savedMessage));

  /// Closes the inline step (or its error).
  void dismiss() {
    _run++;
    emit(ExportState(savedTick: state.savedTick, savedMessage: state.savedMessage));
  }

  /// Stops making report cards; nothing is saved.
  void cancel() => dismiss();

  Future<void> reportCards({required int classId, required String className, required int weeks}) async {
    if (state.busy) return;
    final run = ++_run;
    emit(ExportState(running: ExportKind.reportCards, classId: classId, className: className, savedTick: state.savedTick, savedMessage: state.savedMessage));
    try {
      final students = await _api.classes.listStudents(classId);
      if (run != _run) return;
      if (students.isEmpty) {
        emit(
          ExportState(
            failed: ExportKind.reportCards,
            classId: classId,
            className: className,
            error: t.reports.errors.noStudents(className: className),
            savedTick: state.savedTick,
            savedMessage: state.savedMessage,
          ),
        );
        return;
      }
      emit(_progress(classId, className, 0, students.length));
      final reports = <StudentReport>[];
      for (final s in students) {
        final report = await _api.reports.student(s.student.id, classId: classId, weeks: weeks);
        if (run != _run) return;
        reports.add(report);
        emit(_progress(classId, className, reports.length, students.length));
      }
      final bytes = await reportCardsPdf(reports, weeks: weeks, markSvg: await _loadMark(), now: _clock());
      if (run != _run) return;
      final name = 'tarklo-report-cards-${slug(className)}-${_stamp()}.pdf'; // i18n-ignore
      await _save(bytes, name, 'application/pdf');
      if (run != _run) return;
      emit(
        ExportState(
          savedTick: state.savedTick + 1,
          savedMessage: t.reports.export.savedCards(className: className, file: name),
        ),
      );
    } catch (_) {
      if (run != _run) return;
      emit(
        ExportState(
          failed: ExportKind.reportCards,
          classId: classId,
          className: className,
          error: reportCardsErrorText,
          savedTick: state.savedTick,
          savedMessage: state.savedMessage,
        ),
      );
    }
  }

  ExportState _progress(int classId, String className, int done, int total) =>
      ExportState(running: ExportKind.reportCards, classId: classId, className: className, done: done, total: total, savedTick: state.savedTick, savedMessage: state.savedMessage);

  Future<void> _single(ExportKind kind, Future<(List<int>, String, String)> Function() build) async {
    if (state.busy) return;
    final run = ++_run;
    emit(ExportState(running: kind, savedTick: state.savedTick, savedMessage: state.savedMessage));
    try {
      final (bytes, name, mime) = await build();
      await _save(bytes, name, mime);
      if (run != _run) return;
      emit(
        ExportState(
          savedTick: state.savedTick + 1,
          savedMessage: t.reports.export.saved(file: name),
        ),
      );
    } catch (_) {
      if (run != _run) return;
      emit(ExportState(failed: kind, error: fileErrorText, savedTick: state.savedTick, savedMessage: state.savedMessage));
    }
  }
}
