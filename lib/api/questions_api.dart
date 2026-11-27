import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/questions.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Create, read, update and delete one question through its type's endpoints:
/// `POST /banks/{bankId}/{type}` and `GET|PUT|DELETE /{type}/{id}` (fill_blank's segment is `fill-blank`).
/// Writes need the caller to own the bank.
class QuestionsApi {
  QuestionsApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  // ---- Any type ----

  /// Creates [input] in [bankId] through its type's endpoint.
  Future<BankQuestion> create(int bankId, QuestionInput input) => _create(bankId, input, (json) => BankQuestion.parse(input.type, json));

  /// Group refs aren't questions; use `BanksApi.getGroup`.
  Future<BankQuestion> get(QuestionRef ref) {
    final type = _questionType(ref);
    return _get(type, ref.questionId, (json) => BankQuestion.parse(type, json));
  }

  Future<BankQuestion> update(int id, QuestionInput input) => _update(id, input, (json) => BankQuestion.parse(input.type, json));

  /// Deletes a question, or a group with its children.
  Future<void> delete(QuestionRef ref) => switch (ref.type) {
    final QuestionType type => _delete(type, ref.questionId),
    GroupItemType.group => deleteJson(_dio, '/groups/${ref.questionId}'),
  };

  // ---- MCQ ----

  Future<McqQuestion> createMcq(int bankId, McqInput input) => _create(bankId, input, McqQuestion.fromJson);

  Future<McqQuestion> getMcq(int id) => _get(QuestionType.mcq, id, McqQuestion.fromJson);

  Future<McqQuestion> updateMcq(int id, McqInput input) => _update(id, input, McqQuestion.fromJson);

  Future<void> deleteMcq(int id) => _delete(QuestionType.mcq, id);

  // ---- MSQ ----

  Future<MsqQuestion> createMsq(int bankId, MsqInput input) => _create(bankId, input, MsqQuestion.fromJson);

  Future<MsqQuestion> getMsq(int id) => _get(QuestionType.msq, id, MsqQuestion.fromJson);

  Future<MsqQuestion> updateMsq(int id, MsqInput input) => _update(id, input, MsqQuestion.fromJson);

  Future<void> deleteMsq(int id) => _delete(QuestionType.msq, id);

  // ---- Numerical ----

  Future<NatQuestion> createNat(int bankId, NatInput input) => _create(bankId, input, NatQuestion.fromJson);

  Future<NatQuestion> getNat(int id) => _get(QuestionType.nat, id, NatQuestion.fromJson);

  Future<NatQuestion> updateNat(int id, NatInput input) => _update(id, input, NatQuestion.fromJson);

  Future<void> deleteNat(int id) => _delete(QuestionType.nat, id);

  // ---- Written ----

  Future<SubjectiveQuestion> createSubjective(int bankId, SubjectiveInput input) => _create(bankId, input, SubjectiveQuestion.fromJson);

  Future<SubjectiveQuestion> getSubjective(int id) => _get(QuestionType.subjective, id, SubjectiveQuestion.fromJson);

  Future<SubjectiveQuestion> updateSubjective(int id, SubjectiveInput input) => _update(id, input, SubjectiveQuestion.fromJson);

  Future<void> deleteSubjective(int id) => _delete(QuestionType.subjective, id);

  // ---- Fill in the blanks ----

  Future<FillBlankQuestion> createFillBlank(int bankId, FillBlankInput input) => _create(bankId, input, FillBlankQuestion.fromJson);

  Future<FillBlankQuestion> getFillBlank(int id) => _get(QuestionType.fillBlank, id, FillBlankQuestion.fromJson);

  Future<FillBlankQuestion> updateFillBlank(int id, FillBlankInput input) => _update(id, input, FillBlankQuestion.fromJson);

  Future<void> deleteFillBlank(int id) => _delete(QuestionType.fillBlank, id);

  // ---- Match the following ----

  Future<MatchQuestion> createMatch(int bankId, MatchInput input) => _create(bankId, input, MatchQuestion.fromJson);

  Future<MatchQuestion> getMatch(int id) => _get(QuestionType.match, id, MatchQuestion.fromJson);

  Future<MatchQuestion> updateMatch(int id, MatchInput input) => _update(id, input, MatchQuestion.fromJson);

  Future<void> deleteMatch(int id) => _delete(QuestionType.match, id);

  // ---- Put in order ----

  Future<OrderingQuestion> createOrdering(int bankId, OrderingInput input) => _create(bankId, input, OrderingQuestion.fromJson);

  Future<OrderingQuestion> getOrdering(int id) => _get(QuestionType.ordering, id, OrderingQuestion.fromJson);

  Future<OrderingQuestion> updateOrdering(int id, OrderingInput input) => _update(id, input, OrderingQuestion.fromJson);

  Future<void> deleteOrdering(int id) => _delete(QuestionType.ordering, id);

  Future<T> _create<T>(int bankId, QuestionInput input, T Function(Json json) parse) =>
      postJson(_dio, '/banks/$bankId/${input.type.pathSegment}', body: input.toJson(), parse: (data) => parse(asJson(data)));

  Future<T> _get<T>(QuestionType type, int id, T Function(Json json) parse) => getJson(_dio, '/${type.pathSegment}/$id', parse: (data) => parse(asJson(data)));

  Future<T> _update<T>(int id, QuestionInput input, T Function(Json json) parse) =>
      putJson(_dio, '/${input.type.pathSegment}/$id', body: input.toJson(), parse: (data) => parse(asJson(data)));

  Future<void> _delete(QuestionType type, int id) => deleteJson(_dio, '/${type.pathSegment}/$id');

  static QuestionType _questionType(QuestionRef ref) {
    final type = ref.type.questionType;
    if (type == null) throw ArgumentError.value(ref, 'ref', 'is a group; use BanksApi.getGroup');
    return type;
  }
}
