import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/json.dart';

enum PaperStatus {
  draft('draft'),
  ready('ready');

  const PaperStatus(this.wire);

  final String wire;

  static PaperStatus fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => draft);
}

class PaperSummary {
  const PaperSummary({
    required this.id,
    required this.title,
    this.classLabel = '',
    this.subject = '',
    this.durationMinutes = 60,
    this.targetMarks = 40,
    this.totalMarks = 0,
    this.questionCount = 0,
    this.status = PaperStatus.draft,
    this.hasSetB = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PaperSummary.fromJson(Json json) => PaperSummary(
    id: readInt(json['id']),
    title: readString(json['title']),
    classLabel: readString(json['classLabel']),
    subject: readString(json['subject']),
    durationMinutes: readInt(json['durationMinutes']),
    targetMarks: readInt(json['targetMarks']),
    totalMarks: readInt(json['totalMarks']),
    questionCount: readInt(json['questionCount']),
    status: PaperStatus.fromWire(json['status']),
    hasSetB: readBool(json['hasSetB']),
    createdAt: readDateTime(json['createdAt']),
    updatedAt: readDateTime(json['updatedAt']),
  );

  final int id;
  final String title;
  final String classLabel;
  final String subject;
  final int durationMinutes;
  final int targetMarks;
  final int totalMarks;
  final int questionCount;
  final PaperStatus status;

  /// Set B is rendered by the client; this only records that the paper has one.
  final bool hasSetB;
  final DateTime createdAt;
  final DateTime updatedAt;

  Json toJson() => {
    'id': id,
    'title': title,
    'classLabel': classLabel,
    'subject': subject,
    'durationMinutes': durationMinutes,
    'targetMarks': targetMarks,
    'totalMarks': totalMarks,
    'questionCount': questionCount,
    'status': status.wire,
    'hasSetB': hasSetB,
    'createdAt': writeDateTime(createdAt),
    'updatedAt': writeDateTime(updatedAt),
  };
}

class PaperSection {
  const PaperSection({required this.name, this.note = '', this.marks = 0, this.items = const []});

  factory PaperSection.fromJson(Json json) =>
      PaperSection(name: readString(json['name']), note: readString(json['note']), marks: readInt(json['marks']), items: readList(json['items'], QuestionSummary.fromJson));

  final String name;
  final String note;
  final int marks;
  final List<QuestionSummary> items;

  PaperSection copyWith({String? name, String? note, int? marks, List<QuestionSummary>? items}) =>
      PaperSection(name: name ?? this.name, note: note ?? this.note, marks: marks ?? this.marks, items: items ?? this.items);

  SectionInput toInput() => SectionInput(name: name, note: note, items: [for (final item in items) item.ref]);

  Json toJson() => {
    'name': name,
    'note': note,
    'marks': marks,
    'items': [for (final item in items) item.toJson()],
  };
}

/// Marks per difficulty.
class DifficultySplit {
  const DifficultySplit({this.easy = 0, this.medium = 0, this.hard = 0});

  factory DifficultySplit.fromJson(Json json) => DifficultySplit(easy: readInt(json['easy']), medium: readInt(json['medium']), hard: readInt(json['hard']));

  final int easy;
  final int medium;
  final int hard;

  Json toJson() => {'easy': easy, 'medium': medium, 'hard': hard};
}

class PaperDetail extends PaperSummary {
  const PaperDetail({
    required super.id,
    required super.title,
    super.classLabel,
    super.subject,
    super.durationMinutes,
    super.targetMarks,
    super.totalMarks,
    super.questionCount,
    super.status,
    super.hasSetB,
    required super.createdAt,
    required super.updatedAt,
    this.instructions = '',
    this.sections = const [],
    this.difficulty = const DifficultySplit(),
    this.estimatedMinutes = 0,
  });

  factory PaperDetail.fromJson(Json json) {
    final summary = PaperSummary.fromJson(json);
    return PaperDetail(
      id: summary.id,
      title: summary.title,
      classLabel: summary.classLabel,
      subject: summary.subject,
      durationMinutes: summary.durationMinutes,
      targetMarks: summary.targetMarks,
      totalMarks: summary.totalMarks,
      questionCount: summary.questionCount,
      status: summary.status,
      hasSetB: summary.hasSetB,
      createdAt: summary.createdAt,
      updatedAt: summary.updatedAt,
      instructions: readString(json['instructions']),
      sections: readList(json['sections'], PaperSection.fromJson),
      difficulty: DifficultySplit.fromJson(asJson(json['difficulty'])),
      estimatedMinutes: readInt(json['estimatedMinutes']),
    );
  }

  final String instructions;
  final List<PaperSection> sections;

  /// Marks per difficulty.
  final DifficultySplit difficulty;

  /// round(totalMarks × 2.2).
  final int estimatedMinutes;

  PaperDetail copyWith({
    String? title,
    String? classLabel,
    String? subject,
    int? durationMinutes,
    int? targetMarks,
    int? totalMarks,
    int? questionCount,
    PaperStatus? status,
    bool? hasSetB,
    DateTime? updatedAt,
    String? instructions,
    List<PaperSection>? sections,
    DifficultySplit? difficulty,
    int? estimatedMinutes,
  }) => PaperDetail(
    id: id,
    title: title ?? this.title,
    classLabel: classLabel ?? this.classLabel,
    subject: subject ?? this.subject,
    durationMinutes: durationMinutes ?? this.durationMinutes,
    targetMarks: targetMarks ?? this.targetMarks,
    totalMarks: totalMarks ?? this.totalMarks,
    questionCount: questionCount ?? this.questionCount,
    status: status ?? this.status,
    hasSetB: hasSetB ?? this.hasSetB,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    instructions: instructions ?? this.instructions,
    sections: sections ?? this.sections,
    difficulty: difficulty ?? this.difficulty,
    estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
  );

  @override
  Json toJson() => {
    ...super.toJson(),
    'instructions': instructions,
    'sections': [for (final s in sections) s.toJson()],
    'difficulty': difficulty.toJson(),
    'estimatedMinutes': estimatedMinutes,
  };
}

class SectionInput {
  const SectionInput({required this.name, this.note, this.items = const []});

  final String name;
  final String? note;
  final List<QuestionRef> items;

  Json toJson() => {
    'name': name,
    'note': ?note,
    'items': [for (final ref in items) ref.toJson()],
  };
}

/// Body of `POST /papers`. Server defaults: 60 minutes, 40 marks, sections A/B/C when [sections] is null.
class NewPaperInput {
  const NewPaperInput({required this.title, this.classLabel, this.subject, this.durationMinutes, this.targetMarks, this.instructions, this.sections});

  final String title;
  final String? classLabel;
  final String? subject;
  final int? durationMinutes;
  final int? targetMarks;
  final String? instructions;
  final List<SectionInput>? sections;

  Json toJson() => {
    'title': title,
    'classLabel': ?classLabel,
    'subject': ?subject,
    'durationMinutes': ?durationMinutes,
    'targetMarks': ?targetMarks,
    'instructions': ?instructions,
    if (sections case final sections?) 'sections': [for (final s in sections) s.toJson()],
  };
}

/// Body of `PUT /papers/{paperId}`; null fields are left unchanged.
class PaperPatch {
  const PaperPatch({this.title, this.classLabel, this.subject, this.durationMinutes, this.targetMarks, this.instructions, this.status, this.hasSetB});

  final String? title;
  final String? classLabel;
  final String? subject;
  final int? durationMinutes;
  final int? targetMarks;
  final String? instructions;
  final PaperStatus? status;
  final bool? hasSetB;

  Json toJson() => {
    'title': ?title,
    'classLabel': ?classLabel,
    'subject': ?subject,
    'durationMinutes': ?durationMinutes,
    'targetMarks': ?targetMarks,
    'instructions': ?instructions,
    'status': ?status?.wire,
    'hasSetB': ?hasSetB,
  };
}
