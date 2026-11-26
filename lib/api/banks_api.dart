import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/banks.dart';
import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Question banks and the cross-bank question list (teacher-only).
class BanksApi {
  BanksApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  /// Most recently updated first.
  Future<List<Bank>> listBanks() => getJson(_dio, '/banks', parse: (data) => readList(data, Bank.fromJson));

  Future<Bank> createBank({required String name, String? subject, String? grade, List<String>? tags}) =>
      postJson(_dio, '/banks', body: {'name': name, 'subject': ?subject, 'grade': ?grade, 'tags': ?tags}, parse: (data) => Bank.fromJson(asJson(data)));

  Future<Bank> getBank(int bankId) => getJson(_dio, '/banks/$bankId', parse: (data) => Bank.fromJson(asJson(data)));

  Future<Bank> updateBank(int bankId, BankPatch patch) => putJson(_dio, '/banks/$bankId', body: patch.toJson(), parse: (data) => Bank.fromJson(asJson(data)));

  /// Deletes the bank and every question in it.
  Future<void> deleteBank(int bankId) => deleteJson(_dio, '/banks/$bankId');

  /// Top-level items across the caller's banks: questions not in a group, plus one `group` summary per group
  /// (with its children). [type] `ItemType.group` lists only groups. [q] is a case-insensitive substring of the
  /// text; default sort is recent.
  Future<List<QuestionSummary>> listQuestions({int? bankId, ItemType? type, Difficulty? difficulty, String? q, QuestionSort? sort}) => getJson(
    _dio,
    '/questions',
    query: {'bankId': bankId, 'type': type?.wire, 'difficulty': difficulty?.wire, 'q': q, 'sort': sort?.wire},
    parse: (data) => readList(data, QuestionSummary.fromJson),
  );

  /// Group refs are allowed; moving a group moves its children.
  Future<void> moveQuestions(List<QuestionRef> refs, {required int toBankId}) => postNoContent(
    _dio,
    '/questions/move',
    body: {
      'refs': [for (final ref in refs) ref.toJson()],
      'toBankId': toBankId,
    },
  );

  /// Group refs are allowed; deleting a group deletes its children.
  Future<void> deleteQuestions(List<QuestionRef> refs) => postNoContent(
    _dio,
    '/questions/delete',
    body: {
      'refs': [for (final ref in refs) ref.toJson()],
    },
  );

  // ---- Groups ----

  /// The caller's groups, or only [bankId]'s.
  Future<List<QuestionGroup>> listGroups({int? bankId}) => getJson(_dio, '/groups', query: {'bankId': bankId}, parse: (data) => readList(data, QuestionGroup.fromJson));

  Future<QuestionGroup> createGroup(int bankId, NewGroupInput input) => postJson(_dio, '/banks/$bankId/groups', body: input.toJson(), parse: _group);

  Future<QuestionGroup> getGroup(int groupId) => getJson(_dio, '/groups/$groupId', parse: _group);

  Future<QuestionGroup> updateGroup(int groupId, GroupPatch patch) => putJson(_dio, '/groups/$groupId', body: patch.toJson(), parse: _group);

  /// Deletes the group and its children.
  Future<void> deleteGroup(int groupId) => deleteJson(_dio, '/groups/$groupId');

  /// Sets the group's parts in order (positions 1..n). Questions left out leave the group; all must be in the
  /// group's bank. Returns the updated group, or null if the server answers without a body.
  Future<QuestionGroup?> setGroupChildren(int groupId, List<QuestionRef> children) => putJson(
    _dio,
    '/groups/$groupId/children',
    body: {
      'children': [for (final ref in children) ref.toJson()],
    },
    parse: (data) => data is Map ? QuestionGroup.fromJson(asJson(data)) : null,
  );

  static QuestionGroup _group(dynamic data) => QuestionGroup.fromJson(asJson(data));
}
