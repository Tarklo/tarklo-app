import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/assignments.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Assignments, marking and release (teachers), plus the student `/me/assignments` endpoints.
class AssignmentsApi {
  AssignmentsApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  /// Creates one copy per class in [input.classIds] and returns one summary per class.
  Future<List<AssignmentSummary>> createAssignments(NewAssignmentInput input) =>
      postJson(_dio, '/assignments', body: input.toJson(), parse: (data) => readList(data, AssignmentSummary.fromJson));

  /// Students only see assigned ones.
  Future<List<AssignmentSummary>> listClassAssignments(int classId) => getJson(_dio, '/classes/$classId/assignments', parse: (data) => readList(data, AssignmentSummary.fromJson));

  Future<AssignmentDetail> getAssignment(int assignmentId) => getJson(_dio, '/assignments/$assignmentId', parse: _detail);

  Future<AssignmentDetail> updateAssignment(int assignmentId, AssignmentPatch patch) => putJson(_dio, '/assignments/$assignmentId', body: patch.toJson(), parse: _detail);

  Future<void> deleteAssignment(int assignmentId) => deleteJson(_dio, '/assignments/$assignmentId');

  /// Notifies students who haven't handed in (only [studentIds] when given). Returns how many were reminded.
  Future<int> remind(int assignmentId, {List<String>? studentIds}) =>
      postJson(_dio, '/assignments/$assignmentId/remind', body: {'studentIds': ?studentIds}, parse: (data) => readInt(asJson(data)['reminded']));

  /// Handed-in answers, unmarked first then by roll number; only [questionId]'s answers when given.
  Future<MarkingSheet> marking(int assignmentId, {int? questionId}) =>
      getJson(_dio, '/assignments/$assignmentId/marking', query: {'questionId': questionId}, parse: (data) => MarkingSheet.fromJson(asJson(data)));

  Future<MarkingAnswer> mark(int answerId, MarkInput input) =>
      putJson(_dio, '/answers/$answerId/mark', body: input.toJson(), parse: (data) => MarkingAnswer.fromJson(asJson(data)));

  /// Releases every fully marked, unreleased submission. Returns how many were released.
  Future<int> release(int assignmentId) => postJson(_dio, '/assignments/$assignmentId/release', parse: (data) => readInt(asJson(data)['released']));

  /// Assigned, due-passed assignments of the caller's classes, newest first (server default limit 20).
  Future<List<PastAssignment>> pastAssignments({int? classId, int? limit}) =>
      getJson(_dio, '/assignments/past', query: {'classId': classId, 'limit': limit}, parse: (data) => readList(data, PastAssignment.fromJson));

  /// The teacher's overall note on [studentId]'s hand-in (shown once released).
  Future<void> setStudentNote(int assignmentId, String studentId, String note) => putNoContent(_dio, '/assignments/$assignmentId/students/$studentId/note', body: {'note': note});

  // ---- Student ----

  Future<List<StudentAssignment>> myAssignments() => getJson(_dio, '/me/assignments', parse: (data) => readList(data, StudentAssignment.fromJson));

  Future<StudentAssignmentDetail> myAssignment(int assignmentId) => getJson(_dio, '/me/assignments/$assignmentId', parse: _studentDetail);

  /// Saves (upserts) a draft answer. Fails with 409 after hand-in.
  Future<SavedAnswer> saveAnswer(int assignmentId, AnswerInput answer, {bool? flagged}) => putJson(
    _dio,
    '/me/assignments/$assignmentId/answers/${answer.questionId}',
    body: {'response': answer.response, 'flagged': ?flagged},
    parse: (data) => SavedAnswer.fromJson(asJson(data)),
  );

  /// Hands in [answers], or the saved drafts when [answers] is null. Fails with 409 if already handed in, or
  /// late when late work isn't allowed.
  Future<StudentAssignmentDetail> submit(int assignmentId, [List<AnswerInput>? answers]) => postJson(
    _dio,
    '/me/assignments/$assignmentId/submit',
    body: answers == null
        ? null
        : {
            'answers': [for (final a in answers) a.toJson()],
          },
    parse: _studentDetail,
  );

  static AssignmentDetail _detail(dynamic data) => AssignmentDetail.fromJson(asJson(data));

  static StudentAssignmentDetail _studentDetail(dynamic data) => StudentAssignmentDetail.fromJson(asJson(data));
}
