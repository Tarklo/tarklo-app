import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/classes.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Classes, students, co-teachers, the class stream (posts and comments), the marks grid, sessions,
/// attendance, materials and membership.
class ClassesApi {
  ClassesApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  /// Teachers get the classes they teach, students the classes they joined.
  Future<List<ClassSummary>> listClasses({bool archived = false}) =>
      getJson(_dio, '/classes', query: {'archived': archived}, parse: (data) => readList(data, ClassSummary.fromJson));

  Future<ClassSummary> createClass({required String name, String? subject, List<String>? tags}) =>
      postJson(_dio, '/classes', body: {'name': name, 'subject': ?subject, 'tags': ?tags}, parse: _classSummary);

  Future<ClassSummary> getClass(int classId) => getJson(_dio, '/classes/$classId', parse: _classSummary);

  Future<ClassSummary> updateClass(int classId, ClassPatch patch) => putJson(_dio, '/classes/$classId', body: patch.toJson(), parse: _classSummary);

  /// Owner only.
  Future<void> deleteClass(int classId) => deleteJson(_dio, '/classes/$classId');

  /// Returns the new join code.
  Future<String> regenerateJoinCode(int classId) => postJson(_dio, '/classes/$classId/join-code', parse: (data) => readString(asJson(data)['joinCode']));

  /// Student-only. Idempotent if already a member.
  Future<ClassSummary> joinClass(String code) => postJson(_dio, '/classes/join', body: {'code': code}, parse: _classSummary);

  /// By roll number.
  Future<List<ClassStudent>> listStudents(int classId) => getJson(_dio, '/classes/$classId/students', parse: (data) => readList(data, ClassStudent.fromJson));

  Future<void> removeStudent(int classId, String studentId) => deleteJson(_dio, '/classes/$classId/students/$studentId');

  /// Owner only. The email must belong to a teacher account (404 otherwise).
  Future<CoTeacher> addCoTeacher(int classId, {required String email, String? label}) =>
      postJson(_dio, '/classes/$classId/co-teachers', body: {'email': email, 'label': ?label}, parse: (data) => CoTeacher.fromJson(asJson(data)));

  Future<void> removeCoTeacher(int classId, String userId) => deleteJson(_dio, '/classes/$classId/co-teachers/$userId');

  /// Pinned first, then newest first; comments oldest first.
  Future<List<Post>> listPosts(int classId) => getJson(_dio, '/classes/$classId/posts', parse: (data) => readList(data, Post.fromJson));

  Future<Post> createPost(int classId, {String? title, required String body, String? attachmentName, bool? pinned}) =>
      postJson(_dio, '/classes/$classId/posts', body: {'title': ?title, 'body': body, 'attachmentName': ?attachmentName, 'pinned': ?pinned}, parse: _post);

  Future<Post> updatePost(int postId, {String? title, String? body, bool? pinned}) =>
      putJson(_dio, '/posts/$postId', body: {'title': ?title, 'body': ?body, 'pinned': ?pinned}, parse: _post);

  Future<void> deletePost(int postId) => deleteJson(_dio, '/posts/$postId');

  Future<Comment> addComment(int postId, String body) => postJson(_dio, '/posts/$postId/comments', body: {'body': body}, parse: (data) => Comment.fromJson(asJson(data)));

  Future<void> deleteComment(int commentId) => deleteJson(_dio, '/comments/$commentId');

  Future<MarksGrid> marksGrid(int classId) => getJson(_dio, '/classes/$classId/marks', parse: (data) => MarksGrid.fromJson(asJson(data)));

  /// Sessions of every class the caller teaches or is in, starting between [from] and [to], by start time.
  Future<List<Session>> listSessions({required DateTime from, required DateTime to}) =>
      getJson(_dio, '/sessions', query: {'from': writeDateTime(from), 'to': writeDateTime(to)}, parse: (data) => readList(data, Session.fromJson));

  Future<Session> createSession(int classId, {required DateTime startsAt, int? durationMinutes, required String title, String? material}) => postJson(
    _dio,
    '/classes/$classId/sessions',
    body: {'startsAt': writeDateTime(startsAt), 'durationMinutes': ?durationMinutes, 'title': title, 'material': ?material},
    parse: (data) => Session.fromJson(asJson(data)),
  );

  Future<void> deleteSession(int sessionId) => deleteJson(_dio, '/sessions/$sessionId');

  // ---- Attendance ----

  /// One date's register (server default: today in the teacher's timezone).
  Future<AttendanceSheet> getAttendance(int classId, {DateTime? date}) =>
      getJson(_dio, '/classes/$classId/attendance', query: {'date': date == null ? null : writeDate(date)}, parse: _attendance);

  /// Dates with a session or any record, plus today, newest first (server default limit 5).
  Future<List<AttendanceDay>> attendanceDays(int classId, {int? limit}) =>
      getJson(_dio, '/classes/$classId/attendance/days', query: {'limit': limit}, parse: (data) => readList(data, AttendanceDay.fromJson));

  /// Teachers only. [allPresent] marks every student still unmarked on [date] present.
  Future<AttendanceSheet> saveAttendance(int classId, {required DateTime date, List<AttendanceRecordInput> records = const [], bool? allPresent}) => putJson(
    _dio,
    '/classes/$classId/attendance',
    body: {
      'date': writeDate(date),
      'records': [for (final r in records) r.toJson()],
      'allPresent': ?allPresent,
    },
    parse: _attendance,
  );

  /// Student: their own records (server default: the last 30 days).
  Future<List<StudentAttendance>> myAttendance({DateTime? from, DateTime? to}) => getJson(
    _dio,
    '/me/attendance',
    query: {'from': from == null ? null : writeDate(from), 'to': to == null ? null : writeDate(to)},
    parse: (data) => readList(data, StudentAttendance.fromJson),
  );

  // ---- Materials ----

  /// Teachers and members.
  Future<List<ClassMaterial>> listMaterials(int classId) => getJson(_dio, '/classes/$classId/materials', parse: (data) => readList(data, ClassMaterial.fromJson));

  /// Teachers. Video and link need [url] (http or https); a file needs [uploadId].
  Future<ClassMaterial> createMaterial(int classId, {required String title, required MaterialKind kind, String? url, int? uploadId}) => postJson(
    _dio,
    '/classes/$classId/materials',
    body: {'title': title, 'kind': kind.wire, 'url': ?url, 'uploadId': ?uploadId},
    parse: (data) => ClassMaterial.fromJson(asJson(data)),
  );

  Future<void> deleteMaterial(int materialId) => deleteJson(_dio, '/materials/$materialId');

  // ---- People and membership ----

  /// Members see first names only; teachers get the same shape.
  Future<ClassPeople> people(int classId) => getJson(_dio, '/classes/$classId/people', parse: (data) => ClassPeople.fromJson(asJson(data)));

  /// Student: preview a class before joining. 404 when no class has [code].
  Future<ClassPreview> lookupByCode(String code) => getJson(_dio, '/classes/lookup', query: {'code': code}, parse: (data) => ClassPreview.fromJson(asJson(data)));

  /// Student: mute or unmute this class's notifications.
  Future<void> setMuted(int classId, bool muted) => putNoContent(_dio, '/classes/$classId/membership', body: {'muted': muted});

  /// Student leaves the class; their submissions stay.
  Future<void> leaveClass(int classId) => deleteJson(_dio, '/classes/$classId/membership');

  static AttendanceSheet _attendance(dynamic data) => AttendanceSheet.fromJson(asJson(data));

  static ClassSummary _classSummary(dynamic data) => ClassSummary.fromJson(asJson(data));

  static Post _post(dynamic data) => Post.fromJson(asJson(data));
}
