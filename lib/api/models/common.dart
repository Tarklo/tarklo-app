import 'package:tarklo/api/models/json.dart';

enum QuestionType {
  mcq('mcq', 'MCQ', 'circle-dot'),
  msq('msq', 'MSQ', 'square-check'),
  nat('nat', 'Numerical', 'hash'),
  subjective('subjective', 'Written', 'align-left');

  const QuestionType(this.wire, this.label, this.iconName);

  final String wire;
  final String label;

  /// Lucide icon name, e.g. "circle-dot".
  final String iconName;

  bool get isObjective => this != subjective;

  /// Unknown values fall back to [subjective], which renders without options.
  static QuestionType fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => subjective);
}

/// Stored difficulty normalised to lower case; [none] is the empty string.
enum Difficulty {
  easy('easy', 'Easy'),
  medium('medium', 'Medium'),
  hard('hard', 'Hard'),
  none('', '');

  const Difficulty(this.wire, this.label);

  final String wire;
  final String label;

  static Difficulty fromWire(Object? wire) {
    final normalised = wire?.toString().trim().toLowerCase();
    return values.firstWhere((v) => v.wire == normalised, orElse: () => none);
  }
}

/// `none` = not handed in and not yet due.
enum SubmissionStatus {
  handedIn('in'),
  late('late'),
  missing('missing'),
  none('none');

  const SubmissionStatus(this.wire);

  final String wire;

  static SubmissionStatus fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => none);
}

class QuestionRef {
  const QuestionRef({required this.type, required this.questionId});

  factory QuestionRef.fromJson(Json json) => QuestionRef(type: QuestionType.fromWire(json['type']), questionId: readInt(json['questionId']));

  final QuestionType type;
  final int questionId;

  Json toJson() => {'type': type.wire, 'questionId': questionId};

  @override
  bool operator ==(Object other) => other is QuestionRef && other.type == type && other.questionId == questionId;

  @override
  int get hashCode => Object.hash(type, questionId);

  @override
  String toString() => '${type.wire}:$questionId';
}

class UserRef {
  const UserRef({required this.id, required this.name, required this.initials});

  factory UserRef.fromJson(Json json) => UserRef(id: readString(json['id']), name: readString(json['name']), initials: readString(json['initials']));

  final String id;
  final String name;
  final String initials;

  Json toJson() => {'id': id, 'name': name, 'initials': initials};
}

class TypeMix {
  const TypeMix({this.mcq = 0, this.msq = 0, this.nat = 0, this.subjective = 0});

  factory TypeMix.fromJson(Json json) => TypeMix(mcq: readInt(json['mcq']), msq: readInt(json['msq']), nat: readInt(json['nat']), subjective: readInt(json['subjective']));

  final int mcq;
  final int msq;
  final int nat;
  final int subjective;

  int get total => mcq + msq + nat + subjective;

  int count(QuestionType type) => switch (type) {
    QuestionType.mcq => mcq,
    QuestionType.msq => msq,
    QuestionType.nat => nat,
    QuestionType.subjective => subjective,
  };

  Json toJson() => {'mcq': mcq, 'msq': msq, 'nat': nat, 'subjective': subjective};
}

class QuestionSummary {
  const QuestionSummary({
    required this.type,
    required this.id,
    required this.bankId,
    required this.bankName,
    required this.text,
    required this.points,
    required this.difficulty,
    this.tags = const [],
    this.options = const [],
    this.answerIndex,
    this.answerIndices = const [],
    this.answer,
    this.idealAnswer,
    this.criteria = const [],
    this.hasVariables = false,
    required this.updatedAt,
  });

  factory QuestionSummary.fromJson(Json json) => QuestionSummary(
    type: QuestionType.fromWire(json['type']),
    id: readInt(json['id']),
    bankId: readInt(json['bankId']),
    bankName: readString(json['bankName']),
    text: readString(json['text']),
    points: readInt(json['points']),
    difficulty: Difficulty.fromWire(json['difficulty']),
    tags: readStringList(json['tags']),
    options: readStringList(json['options']),
    answerIndex: readIntOrNull(json['answerIndex']),
    answerIndices: readIntList(json['answerIndices']),
    answer: readStringOrNull(json['answer']),
    idealAnswer: readStringOrNull(json['idealAnswer']),
    criteria: readStringList(json['criteria']),
    hasVariables: readBool(json['hasVariables']),
    updatedAt: readDateTime(json['updatedAt']),
  );

  final QuestionType type;
  final int id;
  final int bankId;
  final String bankName;
  final String text;
  final int points;
  final Difficulty difficulty;
  final List<String> tags;

  /// mcq/msq only.
  final List<String> options;

  /// mcq only.
  final int? answerIndex;

  /// msq only.
  final List<int> answerIndices;

  /// nat only, as authored (e.g. "6 V").
  final String? answer;

  /// subjective only.
  final String? idealAnswer;

  /// subjective rubric item descriptions.
  final List<String> criteria;
  final bool hasVariables;
  final DateTime updatedAt;

  QuestionRef get ref => QuestionRef(type: type, questionId: id);

  Json toJson() => {
    'type': type.wire,
    'id': id,
    'bankId': bankId,
    'bankName': bankName,
    'text': text,
    'points': points,
    'difficulty': difficulty.wire,
    'tags': tags,
    'options': options,
    'answerIndex': answerIndex,
    'answerIndices': answerIndices,
    'answer': answer,
    'idealAnswer': idealAnswer,
    'criteria': criteria,
    'hasVariables': hasVariables,
    'updatedAt': writeDateTime(updatedAt),
  };
}
