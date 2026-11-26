// Per-type question shapes of the `/banks/{bankId}/{type}` and `/{type}/{id}` endpoints.
// Wire names follow tarklo-server/api/questions/schemas/*.yaml: the text is `question` there.

import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/json.dart';

enum OptionDataType {
  text('text'),
  markdown('markdown'),
  latex('latex'),
  imageUrl('image_url'),
  code('code');

  const OptionDataType(this.wire);

  final String wire;

  static OptionDataType fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => text);
}

/// nat: whether the expected answer is an integer or a float.
enum AnswerDataType {
  integer('integer'),
  float('float');

  const AnswerDataType(this.wire);

  final String wire;

  static AnswerDataType fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => float);
}

/// One line of a written question's marking scheme.
class RubricItem {
  const RubricItem({required this.description, this.points = 1});

  factory RubricItem.fromJson(Json json) => RubricItem(description: readString(json['description']), points: readInt(json['points'], 1));

  final String description;
  final int points;

  Json toJson() => {'description': description, 'points': points};
}

/// Subjective `gradingCriteria` (snake_case keys on the wire).
class GradingCriteria {
  const GradingCriteria({this.keywords = const [], this.rubricItems = const [], this.minWordCount});

  factory GradingCriteria.fromJson(Json json) => GradingCriteria(
    keywords: readStringList(json['keywords']),
    rubricItems: readList(json['rubric_items'], RubricItem.fromJson),
    minWordCount: readIntOrNull(json['min_word_count']),
  );

  final List<String> keywords;
  final List<RubricItem> rubricItems;
  final int? minWordCount;

  Json toJson() => {
    'keywords': keywords,
    'rubric_items': [for (final r in rubricItems) r.toJson()],
    'min_word_count': ?minWordCount,
  };
}

// ---- Responses ----

/// Fields every per-type question DTO shares. [text] is `question` on the wire.
abstract class BankQuestion {
  const BankQuestion({
    required this.id,
    required this.bankId,
    this.text = '',
    this.points = 0,
    this.difficulty = Difficulty.none,
    this.tags = const [],
    this.isActive = true,
    this.groupId,
    this.position = 0,
    this.preset = Preset.none,
    this.working = WorkingPolicy.none,
    this.variableConfig = const {},
    required this.createdAt,
    required this.updatedAt,
  });

  /// Reads the shared fields; subclasses add their own.
  BankQuestion.fromJson(Json json)
    : id = readInt(json['id']),
      bankId = readInt(json['bankId']),
      text = readString(json['question']),
      points = readInt(json['points']),
      difficulty = Difficulty.fromWire(json['difficulty']),
      tags = readStringList(json['tags']),
      isActive = readBool(json['isActive'], fallback: true),
      groupId = readIntOrNull(json['groupId']),
      position = readInt(json['position']),
      preset = Preset.fromWire(json['preset']),
      working = WorkingPolicy.fromJson(asJson(json['working'])),
      variableConfig = asJson(json['variableConfig']),
      createdAt = readDateTime(json['createdAt']),
      updatedAt = readDateTime(json['updatedAt']);

  /// Parses the DTO of [type].
  static BankQuestion parse(QuestionType type, Json json) => switch (type) {
    QuestionType.mcq => McqQuestion.fromJson(json),
    QuestionType.msq => MsqQuestion.fromJson(json),
    QuestionType.nat => NatQuestion.fromJson(json),
    QuestionType.subjective => SubjectiveQuestion.fromJson(json),
    QuestionType.fillBlank => FillBlankQuestion.fromJson(json),
    QuestionType.match => MatchQuestion.fromJson(json),
    QuestionType.ordering => OrderingQuestion.fromJson(json),
  };

  final int id;
  final int bankId;
  final String text;
  final int points;
  final Difficulty difficulty;
  final List<String> tags;
  final bool isActive;

  /// The group this question is a part of, or null.
  final int? groupId;

  /// Order within its group (1..n); 0 when not in a group.
  final int position;
  final Preset preset;
  final WorkingPolicy working;

  /// mcq/msq/nat/subjective only; `{}` otherwise. Kept as the server sent it.
  final Json variableConfig;
  final DateTime createdAt;
  final DateTime updatedAt;

  QuestionType get type;

  QuestionRef get ref => QuestionRef(type: type, questionId: id);

  /// The whole question as a create/update body (e.g. to copy it, or as an editor's starting point).
  QuestionInput toInput();

  Json toJson() => {
    'id': id,
    'bankId': bankId,
    'question': text,
    'points': points,
    'difficulty': difficulty.wire,
    'tags': tags,
    'isActive': isActive,
    'groupId': groupId,
    'position': position,
    'preset': preset.wire,
    'working': working.toJson(),
    if (type.index <= QuestionType.subjective.index) 'variableConfig': variableConfig,
    'createdAt': writeDateTime(createdAt),
    'updatedAt': writeDateTime(updatedAt),
  };
}

class McqQuestion extends BankQuestion {
  McqQuestion.fromJson(super.json)
    : options = readStringList(json['options']),
      answerIndex = readInt(json['answerIndex']),
      optionDataType = OptionDataType.fromWire(json['optionDataType']),
      super.fromJson();

  final List<String> options;
  final int answerIndex;
  final OptionDataType optionDataType;

  @override
  QuestionType get type => QuestionType.mcq;

  @override
  McqInput toInput() => McqInput(
    question: text,
    points: points,
    difficulty: difficulty,
    tags: tags,
    isActive: isActive,
    groupId: groupId,
    position: position,
    preset: preset,
    working: working,
    options: options,
    answerIndex: answerIndex,
    optionDataType: optionDataType,
  );

  @override
  Json toJson() => {...super.toJson(), 'options': options, 'answerIndex': answerIndex, 'optionDataType': optionDataType.wire};
}

class MsqQuestion extends BankQuestion {
  MsqQuestion.fromJson(super.json)
    : options = readStringList(json['options']),
      answerIndices = readIntList(json['answerIndices']),
      optionDataType = OptionDataType.fromWire(json['optionDataType']),
      super.fromJson();

  final List<String> options;
  final List<int> answerIndices;
  final OptionDataType optionDataType;

  @override
  QuestionType get type => QuestionType.msq;

  @override
  MsqInput toInput() => MsqInput(
    question: text,
    points: points,
    difficulty: difficulty,
    tags: tags,
    isActive: isActive,
    groupId: groupId,
    position: position,
    preset: preset,
    working: working,
    options: options,
    answerIndices: answerIndices,
    optionDataType: optionDataType,
  );

  @override
  Json toJson() => {...super.toJson(), 'options': options, 'answerIndices': answerIndices, 'optionDataType': optionDataType.wire};
}

class NatQuestion extends BankQuestion {
  NatQuestion.fromJson(super.json)
    : answer = readString(json['answer']),
      answerDataType = AnswerDataType.fromWire(json['answerDataType']),
      precision = readIntOrNull(json['precision']),
      answerFormula = readStringOrNull(json['answerFormula']),
      tolerance = readDouble(json['tolerance']),
      super.fromJson();

  /// As authored ("6 V").
  final String answer;
  final AnswerDataType answerDataType;
  final int? precision;
  final String? answerFormula;
  final double tolerance;

  @override
  QuestionType get type => QuestionType.nat;

  @override
  NatInput toInput() => NatInput(
    question: text,
    points: points,
    difficulty: difficulty,
    tags: tags,
    isActive: isActive,
    groupId: groupId,
    position: position,
    preset: preset,
    working: working,
    answer: answer,
    answerDataType: answerDataType,
    precision: precision,
    answerFormula: answerFormula,
    tolerance: tolerance,
  );

  @override
  Json toJson() => {...super.toJson(), 'answer': answer, 'answerDataType': answerDataType.wire, 'precision': precision, 'answerFormula': answerFormula, 'tolerance': tolerance};
}

class SubjectiveQuestion extends BankQuestion {
  SubjectiveQuestion.fromJson(super.json)
    : idealAnswer = readString(json['idealAnswer']),
      gradingCriteria = GradingCriteria.fromJson(asJson(json['gradingCriteria'])),
      expectedWords = readObjectOrNull(json['expectedWords'], WordRange.fromJson),
      super.fromJson();

  final String idealAnswer;
  final GradingCriteria gradingCriteria;

  /// Expected essay length, or null.
  final WordRange? expectedWords;

  @override
  QuestionType get type => QuestionType.subjective;

  @override
  SubjectiveInput toInput() => SubjectiveInput(
    question: text,
    points: points,
    difficulty: difficulty,
    tags: tags,
    isActive: isActive,
    groupId: groupId,
    position: position,
    preset: preset,
    working: working,
    idealAnswer: idealAnswer,
    gradingCriteria: gradingCriteria,
    expectedWords: expectedWords,
  );

  @override
  Json toJson() => {...super.toJson(), 'idealAnswer': idealAnswer, 'gradingCriteria': gradingCriteria.toJson(), 'expectedWords': expectedWords?.toJson()};
}

class FillBlankQuestion extends BankQuestion {
  FillBlankQuestion.fromJson(super.json) : blanks = readList(json['blanks'], Blank.fromJson), super.fromJson();

  /// One per `{{n}}` in [text], ids 1..n.
  final List<Blank> blanks;

  @override
  QuestionType get type => QuestionType.fillBlank;

  @override
  FillBlankInput toInput() => FillBlankInput(
    question: text,
    points: points,
    difficulty: difficulty,
    tags: tags,
    isActive: isActive,
    groupId: groupId,
    position: position,
    preset: preset,
    working: working,
    blanks: blanks,
  );

  @override
  Json toJson() => {
    ...super.toJson(),
    'blanks': [for (final b in blanks) b.toJson()],
  };
}

class MatchQuestion extends BankQuestion {
  MatchQuestion.fromJson(super.json)
    : left = readStringList(json['left']),
      right = readStringList(json['right']),
      pairs = MatchPair.listFromJson(json['pairs']),
      matchMode = MatchMode.fromWire(json['matchMode']),
      scoring = Scoring.fromWireOrNull(json['scoring']) ?? Scoring.perPair,
      super.fromJson();

  /// List I.
  final List<String> left;

  /// List II.
  final List<String> right;

  /// The key.
  final List<MatchPair> pairs;
  final MatchMode matchMode;

  /// [Scoring.perPair], [Scoring.perRow] or [Scoring.allOrNothing].
  final Scoring scoring;

  @override
  QuestionType get type => QuestionType.match;

  @override
  MatchInput toInput() => MatchInput(
    question: text,
    points: points,
    difficulty: difficulty,
    tags: tags,
    isActive: isActive,
    groupId: groupId,
    position: position,
    preset: preset,
    working: working,
    left: left,
    right: right,
    pairs: pairs,
    matchMode: matchMode,
    scoring: scoring,
  );

  @override
  Json toJson() => {...super.toJson(), 'left': left, 'right': right, 'pairs': MatchPair.listToJson(pairs), 'matchMode': matchMode.wire, 'scoring': scoring.wire};
}

class OrderingQuestion extends BankQuestion {
  OrderingQuestion.fromJson(super.json) : items = readStringList(json['items']), scoring = Scoring.fromWireOrNull(json['scoring']) ?? Scoring.adjacentPairs, super.fromJson();

  /// In the correct order.
  final List<String> items;

  /// [Scoring.adjacentPairs], [Scoring.perPosition] or [Scoring.allOrNothing].
  final Scoring scoring;

  @override
  QuestionType get type => QuestionType.ordering;

  @override
  OrderingInput toInput() => OrderingInput(
    question: text,
    points: points,
    difficulty: difficulty,
    tags: tags,
    isActive: isActive,
    groupId: groupId,
    position: position,
    preset: preset,
    working: working,
    items: items,
    scoring: scoring,
  );

  @override
  Json toJson() => {...super.toJson(), 'items': items, 'scoring': scoring.wire};
}

// ---- Request bodies ----

/// Create and update body shared by every type. Null fields are left out: on create the server applies
/// its defaults, on update they stay unchanged. Create needs at least [question] and [points] plus the
/// type's required fields.
abstract class QuestionInput {
  const QuestionInput({this.question, this.points, this.difficulty, this.tags, this.isActive, this.groupId, this.position, this.preset, this.working});

  /// The question text.
  final String? question;
  final int? points;
  final Difficulty? difficulty;
  final List<String>? tags;
  final bool? isActive;

  /// A group in the same bank. On update, 0 takes the question out of its group.
  final int? groupId;

  /// Order within the group; defaults to the end of the group.
  final int? position;
  final Preset? preset;
  final WorkingPolicy? working;

  QuestionType get type;

  Json toJson() => {
    'question': ?question,
    'points': ?points,
    'difficulty': ?difficulty?.wire,
    'tags': ?tags,
    'isActive': ?isActive,
    'groupId': ?groupId,
    'position': ?position,
    'preset': ?preset?.wire,
    'working': ?working?.toJson(),
  };
}

/// Create needs [options] and [answerIndex]. Preset `true_false` needs exactly two options.
class McqInput extends QuestionInput {
  const McqInput({
    super.question,
    super.points,
    super.difficulty,
    super.tags,
    super.isActive,
    super.groupId,
    super.position,
    super.preset,
    super.working,
    this.options,
    this.answerIndex,
    this.optionDataType,
    this.variableConfig,
  });

  final List<String>? options;
  final int? answerIndex;
  final OptionDataType? optionDataType;
  final Json? variableConfig;

  @override
  QuestionType get type => QuestionType.mcq;

  @override
  Json toJson() => {...super.toJson(), 'options': ?options, 'answerIndex': ?answerIndex, 'optionDataType': ?optionDataType?.wire, 'variableConfig': ?variableConfig};
}

/// Create needs [options] and [answerIndices].
class MsqInput extends QuestionInput {
  const MsqInput({
    super.question,
    super.points,
    super.difficulty,
    super.tags,
    super.isActive,
    super.groupId,
    super.position,
    super.preset,
    super.working,
    this.options,
    this.answerIndices,
    this.optionDataType,
    this.variableConfig,
  });

  final List<String>? options;
  final List<int>? answerIndices;
  final OptionDataType? optionDataType;
  final Json? variableConfig;

  @override
  QuestionType get type => QuestionType.msq;

  @override
  Json toJson() => {...super.toJson(), 'options': ?options, 'answerIndices': ?answerIndices, 'optionDataType': ?optionDataType?.wire, 'variableConfig': ?variableConfig};
}

/// Create needs [answer].
class NatInput extends QuestionInput {
  const NatInput({
    super.question,
    super.points,
    super.difficulty,
    super.tags,
    super.isActive,
    super.groupId,
    super.position,
    super.preset,
    super.working,
    this.answer,
    this.answerDataType,
    this.precision,
    this.answerFormula,
    this.tolerance,
    this.variableConfig,
  });

  final String? answer;
  final AnswerDataType? answerDataType;
  final int? precision;
  final String? answerFormula;
  final double? tolerance;
  final Json? variableConfig;

  @override
  QuestionType get type => QuestionType.nat;

  @override
  Json toJson() => {
    ...super.toJson(),
    'answer': ?answer,
    'answerDataType': ?answerDataType?.wire,
    'precision': ?precision,
    'answerFormula': ?answerFormula,
    'tolerance': ?tolerance,
    'variableConfig': ?variableConfig,
  };
}

/// Create needs [idealAnswer]. Send [WordRange.clear] as [expectedWords] to remove the range.
class SubjectiveInput extends QuestionInput {
  const SubjectiveInput({
    super.question,
    super.points,
    super.difficulty,
    super.tags,
    super.isActive,
    super.groupId,
    super.position,
    super.preset,
    super.working,
    this.idealAnswer,
    this.gradingCriteria,
    this.expectedWords,
    this.variableConfig,
  });

  final String? idealAnswer;
  final GradingCriteria? gradingCriteria;
  final WordRange? expectedWords;
  final Json? variableConfig;

  @override
  QuestionType get type => QuestionType.subjective;

  @override
  Json toJson() => {
    ...super.toJson(),
    'idealAnswer': ?idealAnswer,
    'gradingCriteria': ?gradingCriteria?.toJson(),
    'expectedWords': ?expectedWords?.toJson(),
    'variableConfig': ?variableConfig,
  };
}

/// Create needs [blanks]: one per `{{n}}` in the question, ids 1..n.
class FillBlankInput extends QuestionInput {
  const FillBlankInput({super.question, super.points, super.difficulty, super.tags, super.isActive, super.groupId, super.position, super.preset, super.working, this.blanks});

  final List<Blank>? blanks;

  @override
  QuestionType get type => QuestionType.fillBlank;

  @override
  Json toJson() => {
    ...super.toJson(),
    if (blanks != null) 'blanks': [for (final b in blanks!) b.toJson()],
  };
}

/// Create needs [left], [right] and [pairs]. In one_to_one each left and right index is used at most once.
class MatchInput extends QuestionInput {
  const MatchInput({
    super.question,
    super.points,
    super.difficulty,
    super.tags,
    super.isActive,
    super.groupId,
    super.position,
    super.preset,
    super.working,
    this.left,
    this.right,
    this.pairs,
    this.matchMode,
    this.scoring,
  });

  final List<String>? left;
  final List<String>? right;
  final List<MatchPair>? pairs;
  final MatchMode? matchMode;

  /// [Scoring.perPair], [Scoring.perRow] or [Scoring.allOrNothing].
  final Scoring? scoring;

  @override
  QuestionType get type => QuestionType.match;

  @override
  Json toJson() => {
    ...super.toJson(),
    'left': ?left,
    'right': ?right,
    if (pairs != null) 'pairs': MatchPair.listToJson(pairs!),
    'matchMode': ?matchMode?.wire,
    'scoring': ?scoring?.wire,
  };
}

/// Create needs at least two [items], in the correct order.
class OrderingInput extends QuestionInput {
  const OrderingInput({
    super.question,
    super.points,
    super.difficulty,
    super.tags,
    super.isActive,
    super.groupId,
    super.position,
    super.preset,
    super.working,
    this.items,
    this.scoring,
  });

  final List<String>? items;

  /// [Scoring.adjacentPairs], [Scoring.perPosition] or [Scoring.allOrNothing].
  final Scoring? scoring;

  @override
  QuestionType get type => QuestionType.ordering;

  @override
  Json toJson() => {...super.toJson(), 'items': ?items, 'scoring': ?scoring?.wire};
}
