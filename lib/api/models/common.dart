import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/strings.g.dart';

/// Anything a bank, paper or assignment can hold: a [QuestionType] or [ItemType.group].
///
/// Sealed, so `switch` over an [ItemType] is exhaustive with `QuestionType` cases plus
/// `ItemType.group`. Every [QuestionType] is an [ItemType], so `QuestionRef(type: QuestionType.mcq, …)`
/// still works.
sealed class ItemType {
  static const ItemType mcq = QuestionType.mcq;
  static const ItemType msq = QuestionType.msq;
  static const ItemType nat = QuestionType.nat;
  static const ItemType subjective = QuestionType.subjective;
  static const ItemType fillBlank = QuestionType.fillBlank;
  static const ItemType match = QuestionType.match;
  static const ItemType ordering = QuestionType.ordering;

  /// A question group: a shared stimulus with parts (a), (b), (c).
  static const ItemType group = GroupItemType.group;

  /// Every answerable type, then [group].
  static const List<ItemType> values = [...QuestionType.values, group];

  /// `"group"` or a question type; unknown values fall back to [QuestionType.subjective].
  static ItemType fromWire(Object? wire) => wire == GroupItemType.group.wire ? group : QuestionType.fromWire(wire);

  String get wire;
  String get label;

  /// Lucide icon name, e.g. "circle-dot".
  String get iconName;

  bool get isGroup;

  /// Marked automatically at hand-in (everything but subjective; false for a group).
  bool get isObjective;

  /// This item as an answerable type, or null for a group.
  QuestionType? get questionType;

  /// Position in [ItemType.values], for stable sorting.
  int get order;
}

enum QuestionType implements ItemType {
  mcq('mcq', 'circle-dot'),
  msq('msq', 'square-check'),
  nat('nat', 'hash'),
  subjective('subjective', 'align-left'),
  fillBlank('fill_blank', 'text-cursor-input'),
  match('match', 'git-compare-arrows'),
  ordering('ordering', 'list-ordered');

  const QuestionType(this.wire, this.iconName);

  @override
  final String wire;

  /// "MCQ", "Numerical", "Fill in the blanks"…: in the language showing now.
  @override
  String get label {
    final l = t.common.enums.questionType;
    return switch (this) {
      mcq => l.mcq,
      msq => l.msq,
      nat => l.nat,
      subjective => l.subjective,
      fillBlank => l.fillBlank,
      match => l.match,
      ordering => l.ordering,
    };
  }

  /// Lucide icon name, e.g. "circle-dot".
  @override
  final String iconName;

  @override
  bool get isObjective => this != subjective;

  @override
  bool get isGroup => false;

  @override
  QuestionType get questionType => this;

  @override
  int get order => index;

  /// The path segment of this type's endpoints: `/banks/{bankId}/fill-blank`, `/fill-blank/{id}`.
  String get pathSegment => wire.replaceAll('_', '-');

  /// Unknown values fall back to [subjective], which renders without options.
  static QuestionType fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => subjective);
}

/// The one non-question [ItemType]; use [ItemType.group].
enum GroupItemType implements ItemType {
  group('group', 'layers');

  const GroupItemType(this.wire, this.iconName);

  @override
  final String wire;

  /// "Question group", in the language showing now.
  @override
  String get label => t.common.enums.questionType.group;
  @override
  final String iconName;

  @override
  bool get isObjective => false;

  @override
  bool get isGroup => true;

  @override
  QuestionType? get questionType => null;

  @override
  int get order => QuestionType.values.length;
}

/// Stored difficulty normalised to lower case; [none] is the empty string.
enum Difficulty {
  easy('easy'),
  medium('medium'),
  hard('hard'),
  none('');

  const Difficulty(this.wire);

  final String wire;

  /// "Easy", "Medium", "Hard" (empty for [none]), in the language showing now.
  String get label => switch (this) {
    easy => t.common.enums.difficulty.easy,
    medium => t.common.enums.difficulty.medium,
    hard => t.common.enums.difficulty.hard,
    none => '',
  };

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

/// A ready-made format on an existing type; [none] is the empty string.
enum Preset {
  none(''),

  /// MCQ with exactly two options.
  trueFalse('true_false'),

  /// MCQ with the four standard options.
  assertionReason('assertion_reason'),

  /// Subjective with expected words.
  essay('essay');

  const Preset(this.wire);

  final String wire;

  /// "True or false", "Essay"… (empty for [none]), in the language showing now.
  String get label => switch (this) {
    none => '',
    trueFalse => t.common.enums.preset.trueFalse,
    assertionReason => t.common.enums.preset.assertionReason,
    essay => t.common.enums.preset.essay,
  };

  static Preset fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => none);
}

/// Whether a student uploads their working for a question.
enum WorkingMode {
  none('none'),
  optional('optional'),
  required('required');

  const WorkingMode(this.wire);

  final String wire;

  static WorkingMode fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => none);
}

/// `{policy, methodMarks}`. [methodMarks] is the part of the question's points kept for the working,
/// marked by the teacher.
class WorkingPolicy {
  const WorkingPolicy({this.policy = WorkingMode.none, this.methodMarks = 0});

  factory WorkingPolicy.fromJson(Json json) => WorkingPolicy(policy: WorkingMode.fromWire(json['policy']), methodMarks: readInt(json['methodMarks']));

  /// No working asked for.
  static const WorkingPolicy none = WorkingPolicy();

  final WorkingMode policy;
  final int methodMarks;

  bool get asksForWorking => policy != WorkingMode.none;

  WorkingPolicy copyWith({WorkingMode? policy, int? methodMarks}) => WorkingPolicy(policy: policy ?? this.policy, methodMarks: methodMarks ?? this.methodMarks);

  Json toJson() => {'policy': policy.wire, 'methodMarks': methodMarks};

  @override
  bool operator ==(Object other) => other is WorkingPolicy && other.policy == policy && other.methodMarks == methodMarks;

  @override
  int get hashCode => Object.hash(policy, methodMarks);
}

enum BlankKind {
  text('text'),
  number('number');

  const BlankKind(this.wire);

  final String wire;

  static BlankKind fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => text);
}

/// One blank of a fill-in-the-blanks question; the text holds `{{id}}` where it goes.
class Blank {
  const Blank({required this.id, this.kind = BlankKind.text, this.accepted = const [], this.caseSensitive = false, this.tolerance = 0});

  factory Blank.fromJson(Json json) => Blank(
    id: readInt(json['id']),
    kind: BlankKind.fromWire(json['kind']),
    accepted: readStringList(json['accepted']),
    caseSensitive: readBool(json['caseSensitive']),
    tolerance: readDouble(json['tolerance']),
  );

  /// 1..n, matching `{{n}}` in the text.
  final int id;
  final BlankKind kind;

  /// Any of these earns the marks.
  final List<String> accepted;
  final bool caseSensitive;

  /// number blanks: how far either side still counts.
  final double tolerance;

  Blank copyWith({int? id, BlankKind? kind, List<String>? accepted, bool? caseSensitive, double? tolerance}) => Blank(
    id: id ?? this.id,
    kind: kind ?? this.kind,
    accepted: accepted ?? this.accepted,
    caseSensitive: caseSensitive ?? this.caseSensitive,
    tolerance: tolerance ?? this.tolerance,
  );

  Json toJson() => {'id': id, 'kind': kind.wire, 'accepted': accepted, 'caseSensitive': caseSensitive, 'tolerance': tolerance};
}

/// Expected essay length.
class WordRange {
  const WordRange({required this.min, required this.max});

  factory WordRange.fromJson(Json json) => WordRange(min: readInt(json['min']), max: readInt(json['max']));

  /// Sent on update to clear the range.
  static const WordRange clear = WordRange(min: 0, max: 0);

  final int min;
  final int max;

  Json toJson() => {'min': min, 'max': max};

  @override
  bool operator ==(Object other) => other is WordRange && other.min == min && other.max == max;

  @override
  int get hashCode => Object.hash(min, max);
}

enum MatchMode {
  oneToOne('one_to_one'),

  /// A row may match several items (matrix match).
  manyToMany('many_to_many');

  const MatchMode(this.wire);

  final String wire;

  static MatchMode fromWire(Object? wire) => fromWireOrNull(wire) ?? oneToOne;

  static MatchMode? fromWireOrNull(Object? wire) {
    for (final value in values) {
      if (value.wire == wire) return value;
    }
    return null;
  }
}

/// Scoring rules. Match: [perPair], [perRow], [allOrNothing]. Ordering: [adjacentPairs], [perPosition], [allOrNothing].
enum Scoring {
  perPair('per_pair'),
  perRow('per_row'),
  adjacentPairs('adjacent_pairs'),
  perPosition('per_position'),
  allOrNothing('all_or_nothing');

  const Scoring(this.wire);

  final String wire;

  static Scoring? fromWireOrNull(Object? wire) {
    for (final value in values) {
      if (value.wire == wire) return value;
    }
    return null;
  }
}

/// A match key or answer pair: `[leftIndex, rightIndex]` on the wire.
class MatchPair {
  const MatchPair(this.left, this.right);

  /// Reads `[[0, 2], [1, 3]]`; malformed entries are skipped.
  static List<MatchPair> listFromJson(Object? value) {
    if (value is! List) return <MatchPair>[];
    return [
      for (final item in value)
        if (item is List && item.length >= 2 && readIntOrNull(item[0]) != null && readIntOrNull(item[1]) != null) MatchPair(readInt(item[0]), readInt(item[1])),
    ];
  }

  static List<List<int>> listToJson(List<MatchPair> pairs) => [for (final p in pairs) p.toJson()];

  final int left;
  final int right;

  List<int> toJson() => [left, right];

  @override
  bool operator ==(Object other) => other is MatchPair && other.left == left && other.right == right;

  @override
  int get hashCode => Object.hash(left, right);

  @override
  String toString() => '[$left, $right]';
}

/// A stored file. [url] is `/api/v1/uploads/{id}` (needs the auth header); use `UploadsApi.download`.
class Upload {
  const Upload({required this.id, this.name = '', this.mimeType = '', this.sizeBytes = 0, this.url = ''});

  factory Upload.fromJson(Json json) =>
      Upload(id: readInt(json['id']), name: readString(json['name']), mimeType: readString(json['mimeType']), sizeBytes: readInt(json['sizeBytes']), url: readString(json['url']));

  final int id;
  final String name;
  final String mimeType;
  final int sizeBytes;
  final String url;

  bool get isImage => mimeType.startsWith('image/');

  bool get isPdf => mimeType == 'application/pdf';

  Json toJson() => {'id': id, 'name': name, 'mimeType': mimeType, 'sizeBytes': sizeBytes, 'url': url};
}

/// `{id, name, subject}` as used on doubts, the student overview and progress. [subject] is "" when the
/// server sends only `{id, name}`.
class ClassRef {
  const ClassRef({required this.id, required this.name, this.subject = ''});

  factory ClassRef.fromJson(Json json) => ClassRef(id: readInt(json['id']), name: readString(json['name']), subject: readString(json['subject']));

  final int id;
  final String name;
  final String subject;

  Json toJson() => {'id': id, 'name': name, 'subject': subject};
}

/// A student's target, `{targetPercent}`.
class StudyGoal {
  const StudyGoal({required this.targetPercent});

  factory StudyGoal.fromJson(Json json) => StudyGoal(targetPercent: readInt(json['targetPercent']));

  final int targetPercent;

  Json toJson() => {'targetPercent': targetPercent};

  @override
  bool operator ==(Object other) => other is StudyGoal && other.targetPercent == targetPercent;

  @override
  int get hashCode => targetPercent.hashCode;
}

class QuestionRef {
  const QuestionRef({required this.type, required this.questionId});

  factory QuestionRef.fromJson(Json json) => QuestionRef(type: ItemType.fromWire(json['type']), questionId: readInt(json['questionId']));

  /// A question type or [ItemType.group].
  final ItemType type;
  final int questionId;

  bool get isGroup => type.isGroup;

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
  const TypeMix({this.mcq = 0, this.msq = 0, this.nat = 0, this.subjective = 0, this.fillBlank = 0, this.match = 0, this.ordering = 0, this.group = 0});

  factory TypeMix.fromJson(Json json) => TypeMix(
    mcq: readInt(json['mcq']),
    msq: readInt(json['msq']),
    nat: readInt(json['nat']),
    subjective: readInt(json['subjective']),
    fillBlank: readInt(json['fillBlank']),
    match: readInt(json['match']),
    ordering: readInt(json['ordering']),
    group: readInt(json['group']),
  );

  final int mcq;
  final int msq;
  final int nat;
  final int subjective;
  final int fillBlank;
  final int match;
  final int ordering;

  /// Question groups.
  final int group;

  /// Every count, groups included.
  int get total => mcq + msq + nat + subjective + fillBlank + match + ordering + group;

  int count(ItemType type) => switch (type) {
    QuestionType.mcq => mcq,
    QuestionType.msq => msq,
    QuestionType.nat => nat,
    QuestionType.subjective => subjective,
    QuestionType.fillBlank => fillBlank,
    QuestionType.match => match,
    QuestionType.ordering => ordering,
    GroupItemType.group => group,
  };

  Json toJson() => {'mcq': mcq, 'msq': msq, 'nat': nat, 'subjective': subjective, 'fillBlank': fillBlank, 'match': match, 'ordering': ordering, 'group': group};
}

/// A question, or a group with its [children], as listed in banks, papers and pickers.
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
    this.groupId,
    this.position = 0,
    this.preset = Preset.none,
    this.working = WorkingPolicy.none,
    this.options = const [],
    this.answerIndex,
    this.answerIndices = const [],
    this.answer,
    this.idealAnswer,
    this.criteria = const [],
    this.criteriaPoints = const [],
    this.expectedWords,
    this.blanks = const [],
    this.left = const [],
    this.right = const [],
    this.pairs = const [],
    this.matchMode,
    this.scoring,
    this.items = const [],
    this.title = '',
    this.stimulus = '',
    this.children = const [],
    this.hasVariables = false,
    required this.updatedAt,
  });

  factory QuestionSummary.fromJson(Json json) => QuestionSummary(
    type: ItemType.fromWire(json['type']),
    id: readInt(json['id']),
    bankId: readInt(json['bankId']),
    bankName: readString(json['bankName']),
    text: readString(json['text']),
    points: readInt(json['points']),
    difficulty: Difficulty.fromWire(json['difficulty']),
    tags: readStringList(json['tags']),
    groupId: readIntOrNull(json['groupId']),
    position: readInt(json['position']),
    preset: Preset.fromWire(json['preset']),
    working: WorkingPolicy.fromJson(asJson(json['working'])),
    options: readStringList(json['options']),
    answerIndex: readIntOrNull(json['answerIndex']),
    answerIndices: readIntList(json['answerIndices']),
    answer: readStringOrNull(json['answer']),
    idealAnswer: readStringOrNull(json['idealAnswer']),
    criteria: readStringList(json['criteria']),
    criteriaPoints: readDoubleList(json['criteriaPoints']),
    expectedWords: readObjectOrNull(json['expectedWords'], WordRange.fromJson),
    blanks: readList(json['blanks'], Blank.fromJson),
    left: readStringList(json['left']),
    right: readStringList(json['right']),
    pairs: MatchPair.listFromJson(json['pairs']),
    matchMode: MatchMode.fromWireOrNull(json['matchMode']),
    scoring: Scoring.fromWireOrNull(json['scoring']),
    items: readStringList(json['items']),
    title: readString(json['title']),
    stimulus: readString(json['stimulus']),
    children: readList(json['children'], QuestionSummary.fromJson),
    hasVariables: readBool(json['hasVariables']),
    updatedAt: readDateTime(json['updatedAt']),
  );

  /// A question type, or [ItemType.group].
  final ItemType type;
  final int id;
  final int bankId;
  final String bankName;
  final String text;

  /// For a group, the sum of its children's points.
  final int points;
  final Difficulty difficulty;
  final List<String> tags;

  /// The group this question is a part of, or null.
  final int? groupId;

  /// Order within its group (1..n); 0 when not in a group.
  final int position;
  final Preset preset;
  final WorkingPolicy working;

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

  /// subjective: points per criterion, same order as [criteria].
  final List<double> criteriaPoints;

  /// subjective essay preset.
  final WordRange? expectedWords;

  /// fill_blank; [text] holds `{{1}}`, `{{2}}` placeholders.
  final List<Blank> blanks;

  /// match: List I and List II.
  final List<String> left;
  final List<String> right;

  /// match key.
  final List<MatchPair> pairs;
  final MatchMode? matchMode;

  /// match or ordering.
  final Scoring? scoring;

  /// ordering, in the correct order.
  final List<String> items;

  /// group only ("" otherwise).
  final String title;
  final String stimulus;

  /// group only, by position.
  final List<QuestionSummary> children;
  final bool hasVariables;
  final DateTime updatedAt;

  QuestionRef get ref => QuestionRef(type: type, questionId: id);

  bool get isGroup => type.isGroup;

  /// The answerable type, or null for a group.
  QuestionType? get questionType => type.questionType;

  /// The group's children, or this question alone.
  List<QuestionSummary> get parts => isGroup ? children : [this];

  QuestionSummary copyWith({
    String? bankName,
    int? bankId,
    String? text,
    int? points,
    Difficulty? difficulty,
    List<String>? tags,
    int? groupId,
    int? position,
    Preset? preset,
    WorkingPolicy? working,
    List<String>? options,
    int? answerIndex,
    List<int>? answerIndices,
    String? answer,
    String? idealAnswer,
    List<String>? criteria,
    List<double>? criteriaPoints,
    WordRange? expectedWords,
    List<Blank>? blanks,
    List<String>? left,
    List<String>? right,
    List<MatchPair>? pairs,
    MatchMode? matchMode,
    Scoring? scoring,
    List<String>? items,
    String? title,
    String? stimulus,
    List<QuestionSummary>? children,
    bool? hasVariables,
    DateTime? updatedAt,
  }) => QuestionSummary(
    type: type,
    id: id,
    bankId: bankId ?? this.bankId,
    bankName: bankName ?? this.bankName,
    text: text ?? this.text,
    points: points ?? this.points,
    difficulty: difficulty ?? this.difficulty,
    tags: tags ?? this.tags,
    groupId: groupId ?? this.groupId,
    position: position ?? this.position,
    preset: preset ?? this.preset,
    working: working ?? this.working,
    options: options ?? this.options,
    answerIndex: answerIndex ?? this.answerIndex,
    answerIndices: answerIndices ?? this.answerIndices,
    answer: answer ?? this.answer,
    idealAnswer: idealAnswer ?? this.idealAnswer,
    criteria: criteria ?? this.criteria,
    criteriaPoints: criteriaPoints ?? this.criteriaPoints,
    expectedWords: expectedWords ?? this.expectedWords,
    blanks: blanks ?? this.blanks,
    left: left ?? this.left,
    right: right ?? this.right,
    pairs: pairs ?? this.pairs,
    matchMode: matchMode ?? this.matchMode,
    scoring: scoring ?? this.scoring,
    items: items ?? this.items,
    title: title ?? this.title,
    stimulus: stimulus ?? this.stimulus,
    children: children ?? this.children,
    hasVariables: hasVariables ?? this.hasVariables,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  Json toJson() => {
    'type': type.wire,
    'id': id,
    'bankId': bankId,
    'bankName': bankName,
    'text': text,
    'points': points,
    'difficulty': difficulty.wire,
    'tags': tags,
    'groupId': groupId,
    'position': position,
    'preset': preset.wire,
    'working': working.toJson(),
    'options': options,
    'answerIndex': answerIndex,
    'answerIndices': answerIndices,
    'answer': answer,
    'idealAnswer': idealAnswer,
    'criteria': criteria,
    'criteriaPoints': criteriaPoints,
    'expectedWords': expectedWords?.toJson(),
    'blanks': [for (final b in blanks) b.toJson()],
    'left': left,
    'right': right,
    'pairs': MatchPair.listToJson(pairs),
    'matchMode': matchMode?.wire,
    'scoring': scoring?.wire,
    'items': items,
    'title': title,
    'stimulus': stimulus,
    'children': [for (final c in children) c.toJson()],
    'hasVariables': hasVariables,
    'updatedAt': writeDateTime(updatedAt),
  };
}
