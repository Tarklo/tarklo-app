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
