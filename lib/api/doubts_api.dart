import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/doubts.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Doubts students pass to their teachers, with a reply thread.
class DoubtsApi {
  DoubtsApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  // ---- Student ----

  /// Notifies the class teachers.
  Future<Doubt> createDoubt(NewDoubtInput input) => postJson(_dio, '/doubts', body: input.toJson(), parse: (data) => Doubt.fromJson(asJson(data)));

  /// [status] [DoubtStatus.open] (open, answered or in class) or [DoubtStatus.solved]; null = all.
  Future<List<Doubt>> myDoubts({DoubtStatus? status}) => getJson(_dio, '/me/doubts', query: {'status': status?.wire}, parse: _doubts);

  Future<void> solve(int doubtId) => postNoContent(_dio, '/doubts/$doubtId/solve');

  /// Only while no teacher has replied.
  Future<void> withdraw(int doubtId) => postNoContent(_dio, '/doubts/$doubtId/withdraw');

  // ---- Both ----

  Future<DoubtDetail> getDoubt(int doubtId) => getJson(_dio, '/doubts/$doubtId', parse: (data) => DoubtDetail.fromJson(asJson(data)));

  /// A teacher reply marks the doubt answered and notifies the student; a student follow-up on an answered
  /// doubt opens it again. Reload with [getDoubt] for the new thread.
  Future<void> sendMessage(int doubtId, String text) => postNoContent(_dio, '/doubts/$doubtId/messages', body: {'text': text});

  // ---- Teacher ----

  /// Doubts in the classes the caller teaches. [status] is [DoubtStatus.open] or [DoubtStatus.answered].
  Future<List<Doubt>> listDoubts({int? classId, DoubtStatus? status, DoubtKind? kind}) =>
      getJson(_dio, '/doubts', query: {'classId': classId, 'status': status?.wire, 'kind': kind?.wire}, parse: _doubts);

  /// Open doubts grouped by (class, assignment question).
  Future<List<DoubtGroup>> groups({int? classId}) => getJson(_dio, '/doubts/groups', query: {'classId': classId}, parse: (data) => readList(data, DoubtGroup.fromJson));

  Future<DoubtStats> stats({int? classId}) => getJson(_dio, '/doubts/stats', query: {'classId': classId}, parse: (data) => DoubtStats.fromJson(asJson(data)));

  /// Marks [ids] in class and tells each student it will be gone over in class.
  Future<void> markInClass(List<int> ids) => postNoContent(_dio, '/doubts/in-class', body: {'ids': ids});

  /// Sends the same reply to every doubt in [ids].
  Future<void> replyAll(List<int> ids, String text) => postNoContent(_dio, '/doubts/reply-all', body: {'ids': ids, 'text': text});

  static List<Doubt> _doubts(dynamic data) => readList(data, Doubt.fromJson);
}
