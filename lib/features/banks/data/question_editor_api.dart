// The per-type question endpoints (`/banks/{bankId}/{type}`, `/{type}/{id}`), which lib/api does not wrap.
// Contract: tarklo-server/api/questions/paths/{mcq,msq,nat,subjective}.yaml and schemas/*.yaml.

import 'package:dio/dio.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/repositories/api_client.dart';

/// One line of a written question's marking scheme (a rubric item on the server).
class MarkingPoint {
  const MarkingPoint({required this.description, this.points = 1});

  factory MarkingPoint.fromJson(Json json) => MarkingPoint(description: readString(json['description']), points: readInt(json['points'], 1));

  final String description;
  final int points;

  Json toJson() => {'description': description, 'points': points};
}

/// A template variable from `variableConfig`: `{R}` in the text, shown with its default value.
class QuestionVariable {
  const QuestionVariable({required this.name, this.description = '', this.value = ''});

  final String name;
  final String description;

  /// The default value as text ("12 Ω", "0.5").
  final String value;
}

/// A whole question as the per-type endpoints return and accept it. Fields that don't belong to
/// [type] are ignored when it is sent.
class QuestionDraft {
  const QuestionDraft({
    this.id,
    this.bankId,
    required this.type,
    this.text = '',
    this.points = 1,
    this.difficulty = Difficulty.medium,
    this.tags = const [],
    this.options = const [],
    this.answerIndex = 0,
    this.answerIndices = const [],
    this.answer = '',
    this.tolerance = 0,
    this.answerDataType = 'float',
    this.precision,
    this.answerFormula,
    this.idealAnswer = '',
    this.markingPoints = const [],
    this.keywords = const [],
    this.minWordCount,
    this.variableConfig = const {},
    this.optionDataType,
    this.isActive = true,
    this.updatedAt,
  });

  factory QuestionDraft.fromJson(QuestionType type, Json json) {
    final criteria = asJson(json['gradingCriteria']);
    return QuestionDraft(
      id: readIntOrNull(json['id']),
      bankId: readIntOrNull(json['bankId']),
      type: type,
      text: readString(json['question']),
      points: readInt(json['points'], 1),
      difficulty: Difficulty.fromWire(json['difficulty']),
      tags: readStringList(json['tags']),
      options: readStringList(json['options']),
      answerIndex: readInt(json['answerIndex']),
      answerIndices: readIntList(json['answerIndices']),
      answer: readString(json['answer']),
      tolerance: readDouble(json['tolerance']),
      answerDataType: readStringOrNull(json['answerDataType']) ?? 'float',
      precision: readIntOrNull(json['precision']),
      answerFormula: readStringOrNull(json['answerFormula']),
      idealAnswer: readString(json['idealAnswer']),
      markingPoints: readList(criteria['rubric_items'], MarkingPoint.fromJson),
      keywords: readStringList(criteria['keywords']),
      minWordCount: readIntOrNull(criteria['min_word_count']),
      variableConfig: asJson(json['variableConfig']),
      optionDataType: readStringOrNull(json['optionDataType']),
      isActive: readBool(json['isActive'], fallback: true),
      updatedAt: readDateTimeOrNull(json['updatedAt']),
    );
  }

  final int? id;
  final int? bankId;
  final QuestionType type;
  final String text;
  final int points;
  final Difficulty difficulty;
  final List<String> tags;

  /// mcq / msq.
  final List<String> options;

  /// mcq.
  final int answerIndex;

  /// msq.
  final List<int> answerIndices;

  /// nat, as authored ("6 V").
  final String answer;

  /// nat: how far either side of [answer] still earns the marks.
  final double tolerance;

  /// nat: "integer" or "float".
  final String answerDataType;
  final int? precision;
  final String? answerFormula;

  /// subjective.
  final String idealAnswer;
  final List<MarkingPoint> markingPoints;
  final List<String> keywords;
  final int? minWordCount;

  /// Kept as the server sent it; the editor never changes it.
  final Json variableConfig;
  final String? optionDataType;
  final bool isActive;
  final DateTime? updatedAt;

  QuestionRef? get ref => id == null ? null : QuestionRef(type: type, questionId: id!);

  /// The variables in [variableConfig], in the order the server sent them.
  List<QuestionVariable> get variables => [
    for (final entry in variableConfig.entries)
      QuestionVariable(name: entry.key, description: readString(asJson(entry.value)['description']), value: _valueText(asJson(entry.value)['defaultValue'])),
  ];

  static String _valueText(Object? value) {
    if (value == null) return '';
    if (value is double && value == value.roundToDouble()) return value.toInt().toString();
    if (value is Map) return readString(value['value'] ?? value['text'] ?? value);
    return value.toString();
  }

  QuestionDraft copyWith({
    int? id,
    bool clearId = false,
    int? bankId,
    String? text,
    int? points,
    Difficulty? difficulty,
    List<String>? tags,
    List<String>? options,
    int? answerIndex,
    List<int>? answerIndices,
    String? answer,
    double? tolerance,
    String? idealAnswer,
    List<MarkingPoint>? markingPoints,
  }) => QuestionDraft(
    id: clearId ? null : (id ?? this.id),
    bankId: bankId ?? this.bankId,
    type: type,
    text: text ?? this.text,
    points: points ?? this.points,
    difficulty: difficulty ?? this.difficulty,
    tags: tags ?? this.tags,
    options: options ?? this.options,
    answerIndex: answerIndex ?? this.answerIndex,
    answerIndices: answerIndices ?? this.answerIndices,
    answer: answer ?? this.answer,
    tolerance: tolerance ?? this.tolerance,
    answerDataType: answerDataType,
    precision: precision,
    answerFormula: answerFormula,
    idealAnswer: idealAnswer ?? this.idealAnswer,
    markingPoints: markingPoints ?? this.markingPoints,
    keywords: keywords,
    minWordCount: minWordCount,
    variableConfig: variableConfig,
    optionDataType: optionDataType,
    isActive: isActive,
    updatedAt: updatedAt,
  );

  /// The create / update body. Updates leave `variableConfig` out so the server keeps it.
  Json toBody({bool includeVariables = false}) {
    final body = <String, dynamic>{'question': text.trim(), 'points': points, 'difficulty': difficulty.wire, 'tags': tags};
    if (includeVariables && variableConfig.isNotEmpty) body['variableConfig'] = variableConfig;
    switch (type) {
      case QuestionType.mcq:
        body['options'] = options;
        body['answerIndex'] = answerIndex;
        if (optionDataType != null) body['optionDataType'] = optionDataType;
      case QuestionType.msq:
        body['options'] = options;
        body['answerIndices'] = answerIndices;
        if (optionDataType != null) body['optionDataType'] = optionDataType;
      case QuestionType.nat:
        body['answer'] = answer.trim();
        body['tolerance'] = tolerance;
        body['answerDataType'] = answerDataType;
        if (precision != null) body['precision'] = precision;
        if (answerFormula != null && answerFormula!.isNotEmpty) body['answerFormula'] = answerFormula;
      case QuestionType.subjective:
        body['idealAnswer'] = idealAnswer.trim();
        body['gradingCriteria'] = {
          'keywords': keywords,
          'rubric_items': [for (final point in markingPoints) point.toJson()],
          'min_word_count': ?minWordCount,
        };
    }
    return body;
  }

  /// The list-row shape the bank screen keeps, built from this question.
  QuestionSummary toSummary({required String bankName}) => QuestionSummary(
    type: type,
    id: id ?? 0,
    bankId: bankId ?? 0,
    bankName: bankName,
    text: text,
    points: points,
    difficulty: difficulty,
    tags: tags,
    options: type == QuestionType.mcq || type == QuestionType.msq ? options : const [],
    answerIndex: type == QuestionType.mcq ? answerIndex : null,
    answerIndices: type == QuestionType.msq ? answerIndices : const [],
    answer: type == QuestionType.nat ? answer : null,
    idealAnswer: type == QuestionType.subjective ? idealAnswer : null,
    criteria: type == QuestionType.subjective ? [for (final point in markingPoints) point.description] : const [],
    hasVariables: variableConfig.isNotEmpty,
    updatedAt: updatedAt ?? DateTime.now(),
  );
}

/// Create, read, update and delete one question through its type's endpoints. Uses the app's
/// [ApiClient] Dio, which carries the auth token.
class QuestionEditorApi {
  QuestionEditorApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  Future<QuestionDraft> getQuestion(QuestionRef ref) => getJson(_dio, '/${ref.type.wire}/${ref.questionId}', parse: (data) => QuestionDraft.fromJson(ref.type, asJson(data)));

  /// Creates [draft] in [bankId]. Its variables, if any, are copied as they are.
  Future<QuestionDraft> createQuestion(int bankId, QuestionDraft draft) =>
      postJson(_dio, '/banks/$bankId/${draft.type.wire}', body: draft.toBody(includeVariables: true), parse: (data) => QuestionDraft.fromJson(draft.type, asJson(data)));

  Future<QuestionDraft> updateQuestion(QuestionDraft draft) {
    final id = draft.id;
    if (id == null) throw ArgumentError('updateQuestion needs a saved question');
    return putJson(_dio, '/${draft.type.wire}/$id', body: draft.toBody(), parse: (data) => QuestionDraft.fromJson(draft.type, asJson(data)));
  }

  Future<void> deleteQuestion(QuestionRef ref) => deleteJson(_dio, '/${ref.type.wire}/${ref.questionId}');
}
