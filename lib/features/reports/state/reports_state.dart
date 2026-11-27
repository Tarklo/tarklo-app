import 'package:tarklo/api/api.dart';

import '../report_format.dart';

enum ReportsView { classes, student }

enum Load { idle, loading, ready, failed }

/// Everything the Reports page shows. The class view reads [overview] (scoped to [classId])
/// and [contextOverview] (all classes, for the chart's other lines). The One student view
/// reads [student], picked from [rosters].
class ReportsState {
  const ReportsState({
    this.view = ReportsView.classes,
    this.classId,
    this.weeks = defaultWeeks,
    this.studentId,
    this.studentClassId,
    this.classesLoad = Load.idle,
    this.classes = const [],
    this.classesError,
    this.overviewLoad = Load.idle,
    this.overview,
    this.contextOverview,
    this.overviewError,
    this.studentLoad = Load.idle,
    this.student,
    this.studentError,
    this.rostersLoad = Load.idle,
    this.rosters = const {},
    this.rostersError,
  });

  final ReportsView view;

  /// The class tab; null = All classes.
  final int? classId;
  final int weeks;

  /// The student in the One student view and the class their report is for.
  final String? studentId;
  final int? studentClassId;

  final Load classesLoad;
  final List<ClassSummary> classes;
  final String? classesError;

  final Load overviewLoad;
  final ReportOverview? overview;
  final ReportOverview? contextOverview;
  final String? overviewError;

  final Load studentLoad;
  final StudentReport? student;
  final String? studentError;

  /// Students per class id, for the student picker.
  final Load rostersLoad;
  final Map<int, List<ClassStudent>> rosters;
  final String? rostersError;

  ClassSummary? get selectedClass => classById(classId);

  ClassSummary? classById(int? id) {
    if (id == null) return null;
    for (final c in classes) {
      if (c.id == id) return c;
    }
    return null;
  }

  /// The route that shows this selection.
  String get route =>
      view == ReportsView.student && studentId != null ? reportsRoute(classId: studentClassId, studentId: studentId, weeks: weeks) : reportsRoute(classId: classId, weeks: weeks);

  /// The roster entry for the current student, when the rosters are loaded.
  ClassStudent? get studentEntry {
    final list = rosters[studentClassId];
    if (list == null) return null;
    for (final s in list) {
      if (s.student.id == studentId) return s;
    }
    return null;
  }

  ReportsState copyWith({
    ReportsView? view,
    int? Function()? classId,
    int? weeks,
    String? Function()? studentId,
    int? Function()? studentClassId,
    Load? classesLoad,
    List<ClassSummary>? classes,
    String? Function()? classesError,
    Load? overviewLoad,
    ReportOverview? Function()? overview,
    ReportOverview? Function()? contextOverview,
    String? Function()? overviewError,
    Load? studentLoad,
    StudentReport? Function()? student,
    String? Function()? studentError,
    Load? rostersLoad,
    Map<int, List<ClassStudent>>? rosters,
    String? Function()? rostersError,
  }) => ReportsState(
    view: view ?? this.view,
    classId: classId != null ? classId() : this.classId,
    weeks: weeks ?? this.weeks,
    studentId: studentId != null ? studentId() : this.studentId,
    studentClassId: studentClassId != null ? studentClassId() : this.studentClassId,
    classesLoad: classesLoad ?? this.classesLoad,
    classes: classes ?? this.classes,
    classesError: classesError != null ? classesError() : this.classesError,
    overviewLoad: overviewLoad ?? this.overviewLoad,
    overview: overview != null ? overview() : this.overview,
    contextOverview: contextOverview != null ? contextOverview() : this.contextOverview,
    overviewError: overviewError != null ? overviewError() : this.overviewError,
    studentLoad: studentLoad ?? this.studentLoad,
    student: student != null ? student() : this.student,
    studentError: studentError != null ? studentError() : this.studentError,
    rostersLoad: rostersLoad ?? this.rostersLoad,
    rosters: rosters ?? this.rosters,
    rostersError: rostersError != null ? rostersError() : this.rostersError,
  );
}
