import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import '../report_format.dart';
import 'reports_state.dart';

export 'reports_state.dart';

/// Loads the Reports page: the teacher's classes, the overview for the chosen class and
/// period (plus the all-classes overview for the chart's other lines), the class rosters
/// for the student picker, and one student's report. Read-only: nothing here mutates.
class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit({TarkloApi? api}) : _api = api ?? TarkloApi.instance, super(const ReportsState());

  final TarkloApi _api;
  final Map<String, ReportOverview> _cache = {};
  int _overviewToken = 0;
  int _studentToken = 0;
  Future<void>? _rosterFuture;

  static const classesErrorText = "Couldn't load your classes. Check your connection and try again.";
  static const overviewErrorText = "Couldn't load the report. Check your connection and try again.";
  static const studentErrorText = "Couldn't load this student's report. Check your connection and try again.";
  static const rostersErrorText = "Couldn't load your students. Check your connection and try again.";
  static const studentNotFoundText = "Couldn't find that student in your classes.";

  TarkloApi get api => _api;

  @override
  void emit(ReportsState state) {
    // Loads can finish after the page has gone.
    if (!isClosed) super.emit(state);
  }

  /// First load, from the route: `/reports?class=<id>&student=<uuid>&weeks=<n>`.
  Future<void> start({int? classId, String? studentId, int? weeks}) async {
    final toStudent = studentId != null && studentId.isNotEmpty;
    emit(
      state.copyWith(
        view: toStudent ? ReportsView.student : ReportsView.classes,
        classId: () => classId,
        weeks: normaliseWeeks(weeks),
        studentId: () => toStudent ? studentId : null,
        studentClassId: () => toStudent ? classId : null,
      ),
    );
    await _loadClasses();
  }

  /// The route changed underneath the page (back, forward, a link from Classes).
  Future<void> applyRoute({int? classId, String? studentId}) async {
    if (state.classesLoad != Load.ready) return;
    if (studentId != null && studentId.isNotEmpty) {
      final same = state.view == ReportsView.student && state.studentId == studentId && (classId == null || classId == state.studentClassId);
      if (!same) await openStudent(studentId, classId: classId);
      return;
    }
    if (state.view == ReportsView.classes && state.classId == classId) return;
    emit(state.copyWith(view: ReportsView.classes, classId: () => classId));
    await _loadOverview();
  }

  /// A class tab; null = All classes.
  Future<void> selectClass(int? classId) async {
    if (state.view == ReportsView.classes && state.classId == classId) return;
    emit(state.copyWith(view: ReportsView.classes, classId: () => classId));
    if (state.classes.isNotEmpty) await _loadOverview();
  }

  Future<void> selectWeeks(int weeks) async {
    final w = normaliseWeeks(weeks);
    if (w == state.weeks) return;
    emit(state.copyWith(weeks: w));
    if (state.view == ReportsView.student) {
      await _loadStudent();
    } else {
      await _loadOverview();
    }
  }

  Future<void> showClasses() async {
    if (state.view == ReportsView.classes) return;
    emit(state.copyWith(view: ReportsView.classes));
    await _loadOverview();
  }

  /// The One student switch. Keeps the last student, else opens the first one to watch,
  /// else the first student of the chosen class.
  Future<void> showStudentView() async {
    if (state.view == ReportsView.student) return;
    final id = state.studentId;
    if (id != null) {
      emit(state.copyWith(view: ReportsView.student));
      unawaited(loadRosters());
      if (state.student?.student.id != id || state.studentLoad == Load.failed) await _loadStudent();
      return;
    }
    final watch = state.overview?.watchlist ?? const <WatchlistStudent>[];
    if (watch.isNotEmpty) {
      await openStudent(watch.first.student.id, classId: watch.first.classId);
      return;
    }
    emit(state.copyWith(view: ReportsView.student));
    await _pickDefaultStudent();
  }

  Future<void> openStudent(String studentId, {int? classId}) async {
    emit(
      state.copyWith(
        view: ReportsView.student,
        studentId: () => studentId,
        studentClassId: () => classId,
        studentError: () => null,
        student: state.student?.student.id == studentId ? null : () => null,
      ),
    );
    unawaited(loadRosters());
    await _resolveStudent();
  }

  Future<void> retry() async {
    if (state.classesLoad == Load.failed) return _loadClasses();
    if (state.view == ReportsView.student) {
      if (state.studentId == null) return _pickDefaultStudent(force: true);
      return _resolveStudent();
    }
    _cache.clear();
    await _loadOverview();
  }

  /// Loads every class's students once (for the picker and to find a student's class).
  Future<void> loadRosters({bool force = false}) {
    if (!force && state.rostersLoad == Load.ready) return Future.value();
    if (!force && state.rostersLoad == Load.loading && _rosterFuture != null) return _rosterFuture!;
    return _rosterFuture = _fetchRosters();
  }

  // ---------------------------------------------------------------------------

  String _key(int? classId, int weeks) => '${classId ?? 'all'}|$weeks';

  Future<void> _loadClasses() async {
    emit(state.copyWith(classesLoad: Load.loading, classesError: () => null));
    try {
      final classes = await _api.classes.listClasses();
      final tabExists = state.classId == null || classes.any((c) => c.id == state.classId);
      emit(state.copyWith(classesLoad: Load.ready, classes: classes, classId: tabExists ? null : () => null));
    } catch (_) {
      emit(state.copyWith(classesLoad: Load.failed, classesError: () => classesErrorText));
      return;
    }
    if (state.classes.isEmpty) return;
    if (state.view == ReportsView.student) {
      unawaited(loadRosters());
      await _resolveStudent();
    } else {
      await _loadOverview();
    }
  }

  Future<void> _loadOverview() async {
    final token = ++_overviewToken;
    final classId = state.classId, weeks = state.weeks;
    final cachedMain = _cache[_key(classId, weeks)];
    final cachedAll = _cache[_key(null, weeks)];
    if (cachedMain != null && (classId == null || cachedAll != null)) {
      emit(state.copyWith(overviewLoad: Load.ready, overview: () => cachedMain, contextOverview: () => cachedAll ?? cachedMain, overviewError: () => null));
      return;
    }
    emit(state.copyWith(overviewLoad: Load.loading, overviewError: () => null));
    try {
      final results = await Future.wait<ReportOverview?>([
        if (cachedMain != null) Future.value(cachedMain) else _api.reports.overview(classId: classId, weeks: weeks),
        if (classId != null) cachedAll != null ? Future.value(cachedAll) : _allOrNull(weeks),
      ]);
      if (token != _overviewToken) return;
      final main = results.first!;
      final all = classId == null ? main : results[1];
      _cache[_key(classId, weeks)] = main;
      if (all != null) _cache[_key(null, weeks)] = all;
      emit(state.copyWith(overviewLoad: Load.ready, overview: () => main, contextOverview: () => all));
    } catch (_) {
      if (token != _overviewToken) return;
      emit(state.copyWith(overviewLoad: Load.failed, overviewError: () => overviewErrorText));
    }
  }

  /// The all-classes overview only adds context lines to the chart, so its failure is quiet.
  Future<ReportOverview?> _allOrNull(int weeks) async {
    try {
      return await _api.reports.overview(weeks: weeks);
    } catch (_) {
      return null;
    }
  }

  Future<void> _resolveStudent() async {
    final id = state.studentId;
    if (id == null) return;
    if (state.studentClassId == null) {
      emit(state.copyWith(studentLoad: Load.loading, studentError: () => null));
      await loadRosters();
      if (state.studentId != id) return;
      if (state.rostersLoad != Load.ready) {
        emit(state.copyWith(studentLoad: Load.failed, studentError: () => rostersErrorText));
        return;
      }
      int? found;
      for (final c in state.classes) {
        if ((state.rosters[c.id] ?? const []).any((s) => s.student.id == id)) {
          found = c.id;
          break;
        }
      }
      if (found == null) {
        emit(state.copyWith(studentLoad: Load.failed, studentError: () => studentNotFoundText));
        return;
      }
      emit(state.copyWith(studentClassId: () => found));
    }
    await _loadStudent();
  }

  Future<void> _loadStudent() async {
    final id = state.studentId, classId = state.studentClassId;
    if (id == null || classId == null) return;
    final token = ++_studentToken;
    emit(state.copyWith(studentLoad: Load.loading, studentError: () => null));
    try {
      final report = await _api.reports.student(id, classId: classId, weeks: state.weeks);
      if (token != _studentToken) return;
      emit(state.copyWith(studentLoad: Load.ready, student: () => report));
    } on ApiException catch (e) {
      if (token != _studentToken) return;
      final notFound = e.statusCode == 404 || e.statusCode == 403;
      emit(state.copyWith(studentLoad: Load.failed, studentError: () => notFound ? studentNotFoundText : studentErrorText));
    } catch (_) {
      if (token != _studentToken) return;
      emit(state.copyWith(studentLoad: Load.failed, studentError: () => studentErrorText));
    }
  }

  Future<void> _pickDefaultStudent({bool force = false}) async {
    emit(state.copyWith(studentLoad: Load.loading, studentError: () => null));
    await loadRosters(force: force);
    if (state.view != ReportsView.student || state.studentId != null) return;
    if (state.rostersLoad != Load.ready) {
      emit(state.copyWith(studentLoad: Load.failed, studentError: () => rostersErrorText));
      return;
    }
    final order = [?state.classId, for (final c in state.classes) c.id];
    for (final classId in order) {
      final list = state.rosters[classId];
      if (list != null && list.isNotEmpty) {
        await openStudent(list.first.student.id, classId: classId);
        return;
      }
    }
    // Nobody has joined any class yet.
    emit(state.copyWith(studentLoad: Load.ready, student: () => null));
  }

  Future<void> _fetchRosters() async {
    final classes = state.classes;
    emit(state.copyWith(rostersLoad: Load.loading, rostersError: () => null));
    try {
      final lists = await Future.wait([for (final c in classes) _api.classes.listStudents(c.id)]);
      emit(state.copyWith(rostersLoad: Load.ready, rosters: {for (var i = 0; i < classes.length; i++) classes[i].id: lists[i]}));
    } catch (_) {
      emit(state.copyWith(rostersLoad: Load.failed, rostersError: () => rostersErrorText));
    }
  }
}
