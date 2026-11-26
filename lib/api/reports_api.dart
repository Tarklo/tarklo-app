import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/reports.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Read-only reports, the teacher home summary and the student overview and progress.
class ReportsApi {
  ReportsApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  /// [classId] null = every class the caller teaches. [weeks] is 4, 8, 12 or 26 (server default 12).
  Future<ReportOverview> overview({int? classId, int? weeks}) =>
      getJson(_dio, '/reports/overview', query: {'classId': classId, 'weeks': weeks}, parse: (data) => ReportOverview.fromJson(asJson(data)));

  Future<StudentReport> student(String studentId, {required int classId, int? weeks}) =>
      getJson(_dio, '/reports/students/$studentId', query: {'classId': classId, 'weeks': weeks}, parse: (data) => StudentReport.fromJson(asJson(data)));

  // ---- Student ----

  /// The student overview.
  Future<TodayStudent> meToday() => getJson(_dio, '/me/today', parse: (data) => TodayStudent.fromJson(asJson(data)));

  /// [classId] null = every class the student is in.
  Future<StudentProgress> myProgress({int? classId}) => getJson(_dio, '/me/progress', query: {'classId': classId}, parse: (data) => StudentProgress.fromJson(asJson(data)));

  Future<HomeToday> homeToday() => getJson(_dio, '/home/today', parse: (data) => HomeToday.fromJson(asJson(data)));
}
