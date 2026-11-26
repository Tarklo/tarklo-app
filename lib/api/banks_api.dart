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

  /// Questions across the caller's banks. [q] is a case-insensitive substring of the text; default sort is recent.
  Future<List<QuestionSummary>> listQuestions({int? bankId, QuestionType? type, Difficulty? difficulty, String? q, QuestionSort? sort}) => getJson(
    _dio,
    '/questions',
    query: {'bankId': bankId, 'type': type?.wire, 'difficulty': difficulty?.wire, 'q': q, 'sort': sort?.wire},
    parse: (data) => readList(data, QuestionSummary.fromJson),
  );

  Future<void> moveQuestions(List<QuestionRef> refs, {required int toBankId}) => postNoContent(
    _dio,
    '/questions/move',
    body: {
      'refs': [for (final ref in refs) ref.toJson()],
      'toBankId': toBankId,
    },
  );

  Future<void> deleteQuestions(List<QuestionRef> refs) => postNoContent(
    _dio,
    '/questions/delete',
    body: {
      'refs': [for (final ref in refs) ref.toJson()],
    },
  );
}
