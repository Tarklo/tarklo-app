import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/json.dart';

enum QuestionSort {
  recent('recent'),
  points('points'),
  difficulty('difficulty');

  const QuestionSort(this.wire);

  final String wire;

  static QuestionSort fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => recent);
}

class Bank {
  const Bank({
    required this.id,
    required this.name,
    this.subject = '',
    this.grade = '',
    this.tags = const [],
    this.questionCount = 0,
    this.typeMix = const TypeMix(),
    this.totalPoints = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Bank.fromJson(Json json) => Bank(
    id: readInt(json['id']),
    name: readString(json['name']),
    subject: readString(json['subject']),
    grade: readString(json['grade']),
    tags: readStringList(json['tags']),
    questionCount: readInt(json['questionCount']),
    typeMix: TypeMix.fromJson(asJson(json['typeMix'])),
    totalPoints: readInt(json['totalPoints']),
    createdAt: readDateTime(json['createdAt']),
    updatedAt: readDateTime(json['updatedAt']),
  );

  final int id;
  final String name;
  final String subject;
  final String grade;
  final List<String> tags;
  final int questionCount;
  final TypeMix typeMix;
  final int totalPoints;
  final DateTime createdAt;
  final DateTime updatedAt;

  Bank copyWith({
    String? name,
    String? subject,
    String? grade,
    List<String>? tags,
    int? questionCount,
    TypeMix? typeMix,
    int? totalPoints,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Bank(
    id: id,
    name: name ?? this.name,
    subject: subject ?? this.subject,
    grade: grade ?? this.grade,
    tags: tags ?? this.tags,
    questionCount: questionCount ?? this.questionCount,
    typeMix: typeMix ?? this.typeMix,
    totalPoints: totalPoints ?? this.totalPoints,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  Json toJson() => {
    'id': id,
    'name': name,
    'subject': subject,
    'grade': grade,
    'tags': tags,
    'questionCount': questionCount,
    'typeMix': typeMix.toJson(),
    'totalPoints': totalPoints,
    'createdAt': writeDateTime(createdAt),
    'updatedAt': writeDateTime(updatedAt),
  };
}

/// Body of `PUT /banks/{bankId}`; null fields are left unchanged.
class BankPatch {
  const BankPatch({this.name, this.subject, this.grade, this.tags});

  final String? name;
  final String? subject;
  final String? grade;
  final List<String>? tags;

  Json toJson() => {'name': ?name, 'subject': ?subject, 'grade': ?grade, 'tags': ?tags};
}

/// A shared stimulus (passage, data, circuit) whose parts (a), (b), (c) are ordinary questions.
class QuestionGroup {
  const QuestionGroup({
    required this.id,
    required this.bankId,
    this.bankName = '',
    this.title = '',
    this.stimulus = '',
    this.difficulty = Difficulty.none,
    this.tags = const [],
    this.points = 0,
    this.children = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  factory QuestionGroup.fromJson(Json json) => QuestionGroup(
    id: readInt(json['id']),
    bankId: readInt(json['bankId']),
    bankName: readString(json['bankName']),
    title: readString(json['title']),
    stimulus: readString(json['stimulus']),
    difficulty: Difficulty.fromWire(json['difficulty']),
    tags: readStringList(json['tags']),
    points: readInt(json['points']),
    children: readList(json['children'], QuestionSummary.fromJson),
    createdAt: readDateTime(json['createdAt']),
    updatedAt: readDateTime(json['updatedAt']),
  );

  final int id;
  final int bankId;
  final String bankName;
  final String title;
  final String stimulus;
  final Difficulty difficulty;
  final List<String> tags;

  /// Sum of the children's points.
  final int points;

  /// The parts, by position.
  final List<QuestionSummary> children;
  final DateTime createdAt;
  final DateTime updatedAt;

  QuestionRef get ref => QuestionRef(type: ItemType.group, questionId: id);

  QuestionGroup copyWith({
    String? bankName,
    String? title,
    String? stimulus,
    Difficulty? difficulty,
    List<String>? tags,
    int? points,
    List<QuestionSummary>? children,
    DateTime? updatedAt,
  }) => QuestionGroup(
    id: id,
    bankId: bankId,
    bankName: bankName ?? this.bankName,
    title: title ?? this.title,
    stimulus: stimulus ?? this.stimulus,
    difficulty: difficulty ?? this.difficulty,
    tags: tags ?? this.tags,
    points: points ?? this.points,
    children: children ?? this.children,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  Json toJson() => {
    'id': id,
    'bankId': bankId,
    'bankName': bankName,
    'title': title,
    'stimulus': stimulus,
    'difficulty': difficulty.wire,
    'tags': tags,
    'points': points,
    'children': [for (final c in children) c.toJson()],
    'createdAt': writeDateTime(createdAt),
    'updatedAt': writeDateTime(updatedAt),
  };
}

/// Body of `POST /banks/{bankId}/groups`. Title or stimulus must be non-empty.
class NewGroupInput {
  const NewGroupInput({this.title = '', this.stimulus = '', this.difficulty, this.tags});

  final String title;
  final String stimulus;
  final Difficulty? difficulty;
  final List<String>? tags;

  Json toJson() => {'title': title, 'stimulus': stimulus, 'difficulty': ?difficulty?.wire, 'tags': ?tags};
}

/// Body of `PUT /groups/{id}`; null fields are left unchanged.
class GroupPatch {
  const GroupPatch({this.title, this.stimulus, this.difficulty, this.tags});

  final String? title;
  final String? stimulus;
  final Difficulty? difficulty;
  final List<String>? tags;

  Json toJson() => {'title': ?title, 'stimulus': ?stimulus, 'difficulty': ?difficulty?.wire, 'tags': ?tags};
}
