import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/strings.g.dart';

/// draft: not assigned. coming_up: due in the future (or no due date). to_mark: due passed with work to mark. done: otherwise.
enum AssignmentStatus {
  draft('draft'),
  comingUp('coming_up'),
  toMark('to_mark'),
  done('done');

  const AssignmentStatus(this.wire);

  final String wire;

  static AssignmentStatus fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => done);
}

enum AssignmentKind {
  practice('practice'),
  worksheet('worksheet'),
  test('test'),
  quiz('quiz'),

  /// Sent after a doubt.
  practiceSet('practice_set');

  const AssignmentKind(this.wire);

  final String wire;

  /// "Practice", "Worksheet", "Test"…: in the language showing now.
  String get label => switch (this) {
    practice => t.common.enums.assignmentKind.practice,
    worksheet => t.common.enums.assignmentKind.worksheet,
    test => t.common.enums.assignmentKind.test,
    quiz => t.common.enums.assignmentKind.quiz,
    practiceSet => t.common.enums.assignmentKind.practiceSet,
  };

  static AssignmentKind fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => worksheet);
}

class AssignmentSummary {
  const AssignmentSummary({
    required this.id,
    required this.classId,
    this.className = '',
    required this.title,
    this.dueAt,
    this.status = AssignmentStatus.draft,
    this.points = 0,
    this.questionCount = 0,
    this.typeMix = const TypeMix(),
    this.studentCount = 0,
    this.handedIn = 0,
    this.late = 0,
    this.missing = 0,
    this.toMark = 0,
    this.released = 0,
    required this.createdAt,
    this.assignedAt,
    this.kind = AssignmentKind.worksheet,
    this.lateUntil,
    this.fromDoubtId,
    this.estimatedMinutes = 5,
  });

  factory AssignmentSummary.fromJson(Json json) => AssignmentSummary(
    id: readInt(json['id']),
    classId: readInt(json['classId']),
    className: readString(json['className']),
    title: readString(json['title']),
    dueAt: readDateTimeOrNull(json['dueAt']),
    status: AssignmentStatus.fromWire(json['status']),
    points: readInt(json['points']),
    questionCount: readInt(json['questionCount']),
    typeMix: TypeMix.fromJson(asJson(json['typeMix'])),
    studentCount: readInt(json['studentCount']),
    handedIn: readInt(json['handedIn']),
    late: readInt(json['late']),
    missing: readInt(json['missing']),
    toMark: readInt(json['toMark']),
    released: readInt(json['released']),
    createdAt: readDateTime(json['createdAt']),
    assignedAt: readDateTimeOrNull(json['assignedAt']),
    kind: AssignmentKind.fromWire(json['kind']),
    lateUntil: readDateTimeOrNull(json['lateUntil']),
    fromDoubtId: readIntOrNull(json['fromDoubtId']),
    estimatedMinutes: readInt(json['estimatedMinutes'], 5),
  );

  final int id;
  final int classId;
  final String className;
  final String title;
  final DateTime? dueAt;
  final AssignmentStatus status;
  final int points;
  final int questionCount;
  final TypeMix typeMix;
  final int studentCount;
  final int handedIn;
  final int late;
  final int missing;

  /// Submissions with at least one unmarked answer.
  final int toMark;

  /// Submissions already released to students.
  final int released;
  final DateTime createdAt;
  final DateTime? assignedAt;
  final AssignmentKind kind;

  /// Late hand-ins are accepted until then; null = any time when late work is allowed.
  final DateTime? lateUntil;

  /// The doubt a practice set was sent after.
  final int? fromDoubtId;

  /// max(5, round(points × 1.5)).
  final int estimatedMinutes;

  AssignmentSummary copyWith({
    String? className,
    String? title,
    DateTime? dueAt,
    AssignmentStatus? status,
    int? points,
    int? questionCount,
    TypeMix? typeMix,
    int? studentCount,
    int? handedIn,
    int? late,
    int? missing,
    int? toMark,
    int? released,
    DateTime? assignedAt,
    AssignmentKind? kind,
    DateTime? lateUntil,
    int? estimatedMinutes,
  }) => AssignmentSummary(
    id: id,
    classId: classId,
    className: className ?? this.className,
    title: title ?? this.title,
    dueAt: dueAt ?? this.dueAt,
    status: status ?? this.status,
    points: points ?? this.points,
    questionCount: questionCount ?? this.questionCount,
    typeMix: typeMix ?? this.typeMix,
    studentCount: studentCount ?? this.studentCount,
    handedIn: handedIn ?? this.handedIn,
    late: late ?? this.late,
    missing: missing ?? this.missing,
    toMark: toMark ?? this.toMark,
    released: released ?? this.released,
    createdAt: createdAt,
    assignedAt: assignedAt ?? this.assignedAt,
    kind: kind ?? this.kind,
    lateUntil: lateUntil ?? this.lateUntil,
    fromDoubtId: fromDoubtId,
    estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
  );

  Json toJson() => {
    'id': id,
    'classId': classId,
    'className': className,
    'title': title,
    'dueAt': writeDateTimeOrNull(dueAt),
    'status': status.wire,
    'points': points,
    'questionCount': questionCount,
    'typeMix': typeMix.toJson(),
    'studentCount': studentCount,
    'handedIn': handedIn,
    'late': late,
    'missing': missing,
    'toMark': toMark,
    'released': released,
    'createdAt': writeDateTime(createdAt),
    'assignedAt': writeDateTimeOrNull(assignedAt),
    'kind': kind.wire,
    'lateUntil': writeDateTimeOrNull(lateUntil),
    'fromDoubtId': fromDoubtId,
    'estimatedMinutes': estimatedMinutes,
  };
}

/// One question as frozen into an assignment when it was assigned. [id] is the assignment question id.
/// A group in the source is expanded into its parts, which carry [groupId], [groupTitle], [stimulus] and [part].
class AssignmentQuestion {
  const AssignmentQuestion({
    required this.id,
    required this.position,
    required this.type,
    required this.sourceQuestionId,
    required this.bankId,
    this.bankName = '',
    required this.text,
    this.points = 0,
    this.difficulty = Difficulty.none,
    this.options = const [],
    this.answerIndex,
    this.answerIndices = const [],
    this.answer,
    this.idealAnswer,
    this.criteria = const [],
    this.criteriaPoints = const [],
    this.groupId,
    this.groupTitle = '',
    this.stimulus = '',
    this.part = '',
    this.preset = Preset.none,
    this.working = WorkingPolicy.none,
    this.expectedWords,
    this.blanks = const [],
    this.left = const [],
    this.right = const [],
    this.pairs = const [],
    this.matchMode,
    this.scoring,
    this.items = const [],
  });

  factory AssignmentQuestion.fromJson(Json json) => AssignmentQuestion(
    id: readInt(json['id']),
    position: readInt(json['position']),
    type: QuestionType.fromWire(json['type']),
    sourceQuestionId: readInt(json['sourceQuestionId']),
    bankId: readInt(json['bankId']),
    bankName: readString(json['bankName']),
    text: readString(json['text']),
    points: readInt(json['points']),
    difficulty: Difficulty.fromWire(json['difficulty']),
    options: readStringList(json['options']),
    answerIndex: readIntOrNull(json['answerIndex']),
    answerIndices: readIntList(json['answerIndices']),
    answer: readStringOrNull(json['answer']),
    idealAnswer: readStringOrNull(json['idealAnswer']),
    criteria: readStringList(json['criteria']),
    criteriaPoints: readDoubleList(json['criteriaPoints']),
    groupId: readIntOrNull(json['groupId']),
    groupTitle: readString(json['groupTitle']),
    stimulus: readString(json['stimulus']),
    part: readString(json['part']),
    preset: Preset.fromWire(json['preset']),
    working: WorkingPolicy.fromJson(asJson(json['working'])),
    expectedWords: readObjectOrNull(json['expectedWords'], WordRange.fromJson),
    blanks: readList(json['blanks'], Blank.fromJson),
    left: readStringList(json['left']),
    right: readStringList(json['right']),
    pairs: MatchPair.listFromJson(json['pairs']),
    matchMode: MatchMode.fromWireOrNull(json['matchMode']),
    scoring: Scoring.fromWireOrNull(json['scoring']),
    items: readStringList(json['items']),
  );

  final int id;
  final int position;
  final QuestionType type;
  final int sourceQuestionId;
  final int bankId;
  final String bankName;
  final String text;
  final int points;
  final Difficulty difficulty;
  final List<String> options;
  final int? answerIndex;
  final List<int> answerIndices;
  final String? answer;
  final String? idealAnswer;
  final List<String> criteria;

  /// subjective: points per criterion, same order as [criteria].
  final List<double> criteriaPoints;

  /// The source group when this is one of its parts.
  final int? groupId;
  final String groupTitle;
  final String stimulus;

  /// "a", "b", … within its group; "" otherwise.
  final String part;
  final Preset preset;
  final WorkingPolicy working;
  final WordRange? expectedWords;

  /// fill_blank.
  final List<Blank> blanks;

  /// match.
  final List<String> left;
  final List<String> right;
  final List<MatchPair> pairs;
  final MatchMode? matchMode;

  /// match or ordering.
  final Scoring? scoring;

  /// ordering, in the correct order.
  final List<String> items;

  QuestionRef get sourceRef => QuestionRef(type: type, questionId: sourceQuestionId);

  bool get inGroup => groupId != null;

  Json toJson() => {
    'id': id,
    'position': position,
    'type': type.wire,
    'sourceQuestionId': sourceQuestionId,
    'bankId': bankId,
    'bankName': bankName,
    'text': text,
    'points': points,
    'difficulty': difficulty.wire,
    'options': options,
    'answerIndex': answerIndex,
    'answerIndices': answerIndices,
    'answer': answer,
    'idealAnswer': idealAnswer,
    'criteria': criteria,
    'criteriaPoints': criteriaPoints,
    'groupId': groupId,
    'groupTitle': groupTitle,
    'stimulus': stimulus,
    'part': part,
    'preset': preset.wire,
    'working': working.toJson(),
    'expectedWords': expectedWords?.toJson(),
    'blanks': [for (final b in blanks) b.toJson()],
    'left': left,
    'right': right,
    'pairs': MatchPair.listToJson(pairs),
    'matchMode': matchMode?.wire,
    'scoring': scoring?.wire,
    'items': items,
  };
}

class AssignmentStudent {
  const AssignmentStudent({
    required this.student,
    this.rollNo = '',
    this.status = SubmissionStatus.none,
    this.submittedAt,
    this.score,
    this.percent,
    this.toMark = 0,
    this.released = false,
    this.note = '',
  });

  factory AssignmentStudent.fromJson(Json json) => AssignmentStudent(
    student: UserRef.fromJson(asJson(json['student'])),
    rollNo: readString(json['rollNo']),
    status: SubmissionStatus.fromWire(json['status']),
    submittedAt: readDateTimeOrNull(json['submittedAt']),
    score: readDoubleOrNull(json['score']),
    percent: readDoubleOrNull(json['percent']),
    toMark: readInt(json['toMark']),
    released: readBool(json['released']),
    note: readString(json['note']),
  );

  final UserRef student;
  final String rollNo;
  final SubmissionStatus status;
  final DateTime? submittedAt;
  final double? score;
  final double? percent;

  /// Unmarked answers in this student's submission.
  final int toMark;
  final bool released;

  /// The teacher's overall note on this hand-in ("" when none).
  final String note;

  Json toJson() => {
    'student': student.toJson(),
    'rollNo': rollNo,
    'status': status.wire,
    'submittedAt': writeDateTimeOrNull(submittedAt),
    'score': score,
    'percent': percent,
    'toMark': toMark,
    'released': released,
    'note': note,
  };
}

class AssignmentDetail extends AssignmentSummary {
  const AssignmentDetail({
    required super.id,
    required super.classId,
    super.className,
    required super.title,
    super.dueAt,
    super.status,
    super.points,
    super.questionCount,
    super.typeMix,
    super.studentCount,
    super.handedIn,
    super.late,
    super.missing,
    super.toMark,
    super.released,
    required super.createdAt,
    super.assignedAt,
    super.kind,
    super.lateUntil,
    super.fromDoubtId,
    super.estimatedMinutes,
    this.instructions = '',
    this.allowLate = true,
    this.shuffle = true,
    this.doodleHints = false,
    this.showAnswers = true,
    this.sourcePaperId,
    this.questions = const [],
    this.students = const [],
  });

  factory AssignmentDetail.fromJson(Json json) {
    final summary = AssignmentSummary.fromJson(json);
    return AssignmentDetail(
      id: summary.id,
      classId: summary.classId,
      className: summary.className,
      title: summary.title,
      dueAt: summary.dueAt,
      status: summary.status,
      points: summary.points,
      questionCount: summary.questionCount,
      typeMix: summary.typeMix,
      studentCount: summary.studentCount,
      handedIn: summary.handedIn,
      late: summary.late,
      missing: summary.missing,
      toMark: summary.toMark,
      released: summary.released,
      createdAt: summary.createdAt,
      assignedAt: summary.assignedAt,
      kind: summary.kind,
      lateUntil: summary.lateUntil,
      fromDoubtId: summary.fromDoubtId,
      estimatedMinutes: summary.estimatedMinutes,
      instructions: readString(json['instructions']),
      allowLate: readBool(json['allowLate'], fallback: true),
      shuffle: readBool(json['shuffle'], fallback: true),
      doodleHints: readBool(json['doodleHints']),
      showAnswers: readBool(json['showAnswers'], fallback: true),
      sourcePaperId: readIntOrNull(json['sourcePaperId']),
      questions: readList(json['questions'], AssignmentQuestion.fromJson),
      students: readList(json['students'], AssignmentStudent.fromJson),
    );
  }

  final String instructions;
  final bool allowLate;
  final bool shuffle;
  final bool doodleHints;
  final bool showAnswers;
  final int? sourcePaperId;
  final List<AssignmentQuestion> questions;
  final List<AssignmentStudent> students;

  @override
  AssignmentDetail copyWith({
    String? className,
    String? title,
    DateTime? dueAt,
    AssignmentStatus? status,
    int? points,
    int? questionCount,
    TypeMix? typeMix,
    int? studentCount,
    int? handedIn,
    int? late,
    int? missing,
    int? toMark,
    int? released,
    DateTime? assignedAt,
    AssignmentKind? kind,
    DateTime? lateUntil,
    int? estimatedMinutes,
    String? instructions,
    bool? allowLate,
    bool? shuffle,
    bool? doodleHints,
    bool? showAnswers,
    List<AssignmentQuestion>? questions,
    List<AssignmentStudent>? students,
  }) => AssignmentDetail(
    id: id,
    classId: classId,
    className: className ?? this.className,
    title: title ?? this.title,
    dueAt: dueAt ?? this.dueAt,
    status: status ?? this.status,
    points: points ?? this.points,
    questionCount: questionCount ?? this.questionCount,
    typeMix: typeMix ?? this.typeMix,
    studentCount: studentCount ?? this.studentCount,
    handedIn: handedIn ?? this.handedIn,
    late: late ?? this.late,
    missing: missing ?? this.missing,
    toMark: toMark ?? this.toMark,
    released: released ?? this.released,
    createdAt: createdAt,
    assignedAt: assignedAt ?? this.assignedAt,
    kind: kind ?? this.kind,
    lateUntil: lateUntil ?? this.lateUntil,
    fromDoubtId: fromDoubtId,
    estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
    instructions: instructions ?? this.instructions,
    allowLate: allowLate ?? this.allowLate,
    shuffle: shuffle ?? this.shuffle,
    doodleHints: doodleHints ?? this.doodleHints,
    showAnswers: showAnswers ?? this.showAnswers,
    sourcePaperId: sourcePaperId,
    questions: questions ?? this.questions,
    students: students ?? this.students,
  );

  @override
  Json toJson() => {
    ...super.toJson(),
    'instructions': instructions,
    'allowLate': allowLate,
    'shuffle': shuffle,
    'doodleHints': doodleHints,
    'showAnswers': showAnswers,
    'sourcePaperId': sourcePaperId,
    'questions': [for (final q in questions) q.toJson()],
    'students': [for (final s in students) s.toJson()],
  };
}

class AssignmentQuestionInput {
  const AssignmentQuestionInput({required this.type, required this.questionId, this.points});

  factory AssignmentQuestionInput.fromRef(QuestionRef ref, {int? points}) => AssignmentQuestionInput(type: ref.type, questionId: ref.questionId, points: points);

  /// A question type, or [ItemType.group] (expanded into its parts in position order).
  final ItemType type;
  final int questionId;

  /// Overrides the question's own points when set.
  final int? points;

  Json toJson() => {'type': type.wire, 'questionId': questionId, 'points': ?points};
}

/// Body of `POST /assignments`. Creates one copy per class.
class NewAssignmentInput {
  const NewAssignmentInput({
    required this.classIds,
    required this.title,
    this.instructions,
    this.dueAt,
    this.allowLate = true,
    this.shuffle = true,
    this.doodleHints = false,
    this.showAnswers = true,
    this.sourcePaperId,
    this.assign = false,
    required this.questions,
    this.kind,
    this.lateUntil,
    this.fromDoubtId,
  });

  final List<int> classIds;
  final String title;
  final String? instructions;

  /// Required when [assign] is true.
  final DateTime? dueAt;
  final bool allowLate;
  final bool shuffle;
  final bool doodleHints;
  final bool showAnswers;
  final int? sourcePaperId;

  /// Sends `status: "assigned"` when true, `"draft"` otherwise.
  final bool assign;
  final List<AssignmentQuestionInput> questions;

  /// Server default: worksheet.
  final AssignmentKind? kind;

  /// Late hand-ins accepted until then (null = any time when [allowLate]).
  final DateTime? lateUntil;

  /// A practice set sent after this doubt.
  final int? fromDoubtId;

  Json toJson() => {
    'classIds': classIds,
    'title': title,
    'instructions': ?instructions,
    'dueAt': ?writeDateTimeOrNull(dueAt),
    'allowLate': allowLate,
    'shuffle': shuffle,
    'doodleHints': doodleHints,
    'showAnswers': showAnswers,
    'sourcePaperId': ?sourcePaperId,
    'status': assign ? 'assigned' : 'draft',
    'questions': [for (final q in questions) q.toJson()],
    'kind': ?kind?.wire,
    'lateUntil': ?writeDateTimeOrNull(lateUntil),
    'fromDoubtId': ?fromDoubtId,
  };
}

/// Body of `PUT /assignments/{assignmentId}`; null fields are left unchanged.
class AssignmentPatch {
  const AssignmentPatch({
    this.title,
    this.instructions,
    this.dueAt,
    this.allowLate,
    this.shuffle,
    this.doodleHints,
    this.showAnswers,
    this.assign = false,
    this.kind,
    this.lateUntil,
    this.fromDoubtId,
  });

  final String? title;
  final String? instructions;
  final DateTime? dueAt;
  final bool? allowLate;
  final bool? shuffle;
  final bool? doodleHints;
  final bool? showAnswers;

  /// True moves a draft to assigned (creates the class post and notifies students).
  final bool assign;
  final AssignmentKind? kind;
  final DateTime? lateUntil;
  final int? fromDoubtId;

  Json toJson() => {
    'title': ?title,
    'instructions': ?instructions,
    'dueAt': ?writeDateTimeOrNull(dueAt),
    'allowLate': ?allowLate,
    'shuffle': ?shuffle,
    'doodleHints': ?doodleHints,
    'showAnswers': ?showAnswers,
    if (assign) 'status': 'assigned',
    'kind': ?kind?.wire,
    'lateUntil': ?writeDateTimeOrNull(lateUntil),
    'fromDoubtId': ?fromDoubtId,
  };
}

class MarkingQuestion {
  const MarkingQuestion({
    required this.questionId,
    required this.position,
    required this.type,
    required this.text,
    this.points = 0,
    this.criteria = const [],
    this.idealAnswer,
    this.pending = 0,
    this.total = 0,
    this.criteriaPoints = const [],
    this.groupId,
    this.groupTitle = '',
    this.stimulus = '',
    this.part = '',
    this.preset = Preset.none,
    this.working = WorkingPolicy.none,
    this.expectedWords,
    this.blanks = const [],
    this.left = const [],
    this.right = const [],
    this.pairs = const [],
    this.matchMode,
    this.scoring,
    this.items = const [],
  });

  factory MarkingQuestion.fromJson(Json json) => MarkingQuestion(
    questionId: readInt(json['questionId']),
    position: readInt(json['position']),
    type: QuestionType.fromWire(json['type']),
    text: readString(json['text']),
    points: readInt(json['points']),
    criteria: readStringList(json['criteria']),
    idealAnswer: readStringOrNull(json['idealAnswer']),
    pending: readInt(json['pending']),
    total: readInt(json['total']),
    criteriaPoints: readDoubleList(json['criteriaPoints']),
    groupId: readIntOrNull(json['groupId']),
    groupTitle: readString(json['groupTitle']),
    stimulus: readString(json['stimulus']),
    part: readString(json['part']),
    preset: Preset.fromWire(json['preset']),
    working: WorkingPolicy.fromJson(asJson(json['working'])),
    expectedWords: readObjectOrNull(json['expectedWords'], WordRange.fromJson),
    blanks: readList(json['blanks'], Blank.fromJson),
    left: readStringList(json['left']),
    right: readStringList(json['right']),
    pairs: MatchPair.listFromJson(json['pairs']),
    matchMode: MatchMode.fromWireOrNull(json['matchMode']),
    scoring: Scoring.fromWireOrNull(json['scoring']),
    items: readStringList(json['items']),
  );

  /// Assignment question id.
  final int questionId;
  final int position;
  final QuestionType type;
  final String text;
  final int points;
  final List<String> criteria;
  final String? idealAnswer;

  /// Unmarked answers to this question.
  final int pending;
  final int total;
  final List<double> criteriaPoints;
  final int? groupId;
  final String groupTitle;
  final String stimulus;

  /// "a", "b", … within its group; "" otherwise.
  final String part;
  final Preset preset;
  final WorkingPolicy working;
  final WordRange? expectedWords;

  final List<Blank> blanks;
  final List<String> left;
  final List<String> right;
  final List<MatchPair> pairs;
  final MatchMode? matchMode;
  final Scoring? scoring;
  final List<String> items;

  Json toJson() => {
    'questionId': questionId,
    'position': position,
    'type': type.wire,
    'text': text,
    'points': points,
    'criteria': criteria,
    'idealAnswer': idealAnswer,
    'pending': pending,
    'total': total,
    'criteriaPoints': criteriaPoints,
    'groupId': groupId,
    'groupTitle': groupTitle,
    'stimulus': stimulus,
    'part': part,
    'preset': preset.wire,
    'working': working.toJson(),
    'expectedWords': expectedWords?.toJson(),
    'blanks': [for (final b in blanks) b.toJson()],
    'left': left,
    'right': right,
    'pairs': MatchPair.listToJson(pairs),
    'matchMode': matchMode?.wire,
    'scoring': scoring?.wire,
    'items': items,
  };
}

class MarkingAnswer {
  const MarkingAnswer({
    required this.answerId,
    required this.questionId,
    required this.student,
    this.response = '',
    this.rawResponse = const {},
    this.isCorrect,
    this.score,
    this.criteriaMet = const [],
    this.feedback = '',
    this.autoMarked = false,
    this.markedAt,
    this.suggestion,
    this.autoScore,
    this.attachments = const [],
    this.workingMissing = false,
  });

  factory MarkingAnswer.fromJson(Json json) => MarkingAnswer(
    answerId: readInt(json['answerId']),
    questionId: readInt(json['questionId']),
    student: UserRef.fromJson(asJson(json['student'])),
    response: readString(json['response']),
    rawResponse: json['rawResponse'] is Map ? asJson(json['rawResponse']) : const {},
    isCorrect: readBoolOrNull(json['isCorrect']),
    score: readDoubleOrNull(json['score']),
    criteriaMet: readIntList(json['criteriaMet']),
    feedback: readString(json['feedback']),
    autoMarked: readBool(json['autoMarked']),
    markedAt: readDateTimeOrNull(json['markedAt']),
    suggestion: json['suggestion'],
    autoScore: readDoubleOrNull(json['autoScore']),
    attachments: readList(json['attachments'], Upload.fromJson),
    workingMissing: readBool(json['workingMissing']),
  );

  final int answerId;

  /// Assignment question id.
  final int questionId;
  final UserRef student;

  /// Display text: "(b) Ammeter" for mcq/msq, the value for nat, the text for subjective, "" if blank.
  final String response;

  /// The response exactly as stored, e.g. {"blanks": {"1": "ampere"}}, {"pairs": [[0, 2]]},
  /// {"order": [2, 0, 1]}; use it to draw the answer against the key. Empty when blank.
  final Json rawResponse;

  /// Objective questions only.
  final bool? isCorrect;

  /// Null until marked.
  final double? score;

  /// Indices into the question's criteria.
  final List<int> criteriaMet;
  final String feedback;
  final bool autoMarked;
  final DateTime? markedAt;

  /// Reserved for Folio; always null for now.
  final Object? suggestion;

  /// When the question keeps method marks: the automatic part of the score (points − methodMarks); the
  /// teacher's [score] is final.
  final double? autoScore;

  /// The student's working.
  final List<Upload> attachments;

  /// Working was required but none was attached.
  final bool workingMissing;

  bool get isMarked => score != null;

  MarkingAnswer copyWith({
    String? response,
    bool? isCorrect,
    double? score,
    List<int>? criteriaMet,
    String? feedback,
    bool? autoMarked,
    DateTime? markedAt,
    double? autoScore,
    List<Upload>? attachments,
    bool? workingMissing,
  }) => MarkingAnswer(
    answerId: answerId,
    questionId: questionId,
    student: student,
    response: response ?? this.response,
    rawResponse: rawResponse,
    isCorrect: isCorrect ?? this.isCorrect,
    score: score ?? this.score,
    criteriaMet: criteriaMet ?? this.criteriaMet,
    feedback: feedback ?? this.feedback,
    autoMarked: autoMarked ?? this.autoMarked,
    markedAt: markedAt ?? this.markedAt,
    suggestion: suggestion,
    autoScore: autoScore ?? this.autoScore,
    attachments: attachments ?? this.attachments,
    workingMissing: workingMissing ?? this.workingMissing,
  );

  Json toJson() => {
    'answerId': answerId,
    'questionId': questionId,
    'student': student.toJson(),
    'response': response,
    'rawResponse': rawResponse,
    'isCorrect': isCorrect,
    'score': score,
    'criteriaMet': criteriaMet,
    'feedback': feedback,
    'autoMarked': autoMarked,
    'markedAt': writeDateTimeOrNull(markedAt),
    'suggestion': suggestion,
    'autoScore': autoScore,
    'attachments': [for (final a in attachments) a.toJson()],
    'workingMissing': workingMissing,
  };
}

/// `GET /assignments/{id}/marking`: answers are unmarked first, then by roll number.
class MarkingSheet {
  const MarkingSheet({this.questions = const [], this.answers = const []});

  factory MarkingSheet.fromJson(Json json) =>
      MarkingSheet(questions: readList(json['questions'], MarkingQuestion.fromJson), answers: readList(json['answers'], MarkingAnswer.fromJson));

  final List<MarkingQuestion> questions;
  final List<MarkingAnswer> answers;

  Json toJson() => {
    'questions': [for (final q in questions) q.toJson()],
    'answers': [for (final a in answers) a.toJson()],
  };
}

/// Body of `PUT /answers/{answerId}/mark`. [score] must be between 0 and the question's points, in steps of 0.5.
class MarkInput {
  const MarkInput({required this.score, this.criteriaMet, this.feedback});

  final double score;
  final List<int>? criteriaMet;
  final String? feedback;

  Json toJson() => {'score': score, 'criteriaMet': ?criteriaMet, 'feedback': ?feedback};
}

class PastQuestion {
  const PastQuestion({
    required this.questionId,
    required this.type,
    required this.sourceQuestionId,
    required this.bankId,
    this.bankName = '',
    required this.text,
    this.points = 0,
    this.difficulty = Difficulty.none,
    this.answered = 0,
    this.correctRate,
  });

  factory PastQuestion.fromJson(Json json) => PastQuestion(
    questionId: readInt(json['questionId']),
    type: QuestionType.fromWire(json['type']),
    sourceQuestionId: readInt(json['sourceQuestionId']),
    bankId: readInt(json['bankId']),
    bankName: readString(json['bankName']),
    text: readString(json['text']),
    points: readInt(json['points']),
    difficulty: Difficulty.fromWire(json['difficulty']),
    answered: readInt(json['answered']),
    correctRate: readDoubleOrNull(json['correctRate']),
  );

  final int questionId;
  final QuestionType type;
  final int sourceQuestionId;
  final int bankId;
  final String bankName;
  final String text;
  final int points;
  final Difficulty difficulty;
  final int answered;

  /// Objective: % correct of answered. Subjective: mean score/points of marked answers.
  final double? correctRate;

  QuestionRef get sourceRef => QuestionRef(type: type, questionId: sourceQuestionId);

  Json toJson() => {
    'questionId': questionId,
    'type': type.wire,
    'sourceQuestionId': sourceQuestionId,
    'bankId': bankId,
    'bankName': bankName,
    'text': text,
    'points': points,
    'difficulty': difficulty.wire,
    'answered': answered,
    'correctRate': correctRate,
  };
}

class PastAssignment {
  const PastAssignment({required this.id, required this.title, required this.classId, this.className = '', this.dueAt, this.studentCount = 0, this.questions = const []});

  factory PastAssignment.fromJson(Json json) => PastAssignment(
    id: readInt(json['id']),
    title: readString(json['title']),
    classId: readInt(json['classId']),
    className: readString(json['className']),
    dueAt: readDateTimeOrNull(json['dueAt']),
    studentCount: readInt(json['studentCount']),
    questions: readList(json['questions'], PastQuestion.fromJson),
  );

  final int id;
  final String title;
  final int classId;
  final String className;
  final DateTime? dueAt;
  final int studentCount;
  final List<PastQuestion> questions;

  Json toJson() => {
    'id': id,
    'title': title,
    'classId': classId,
    'className': className,
    'dueAt': writeDateTimeOrNull(dueAt),
    'studentCount': studentCount,
    'questions': [for (final q in questions) q.toJson()],
  };
}

// ---- Student side (/me/assignments) ----

enum StudentAssignmentStatus {
  todo('todo'),

  /// Answers saved, not handed in, still open.
  inProgress('in_progress'),
  handedIn('handed_in'),
  late('late'),
  missing('missing'),
  marked('marked');

  const StudentAssignmentStatus(this.wire);

  final String wire;

  static StudentAssignmentStatus fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => todo);
}

/// One piece of homework as the student sees it (also the student overview's `HomeworkItem`).
class StudentAssignment {
  const StudentAssignment({
    required this.id,
    required this.classId,
    this.className = '',
    required this.title,
    this.dueAt,
    this.points = 0,
    this.questionCount = 0,
    this.status = StudentAssignmentStatus.todo,
    this.score,
    this.percent,
    this.answered = 0,
    this.kind = AssignmentKind.worksheet,
    this.estimatedMinutes = 5,
    this.lateUntil,
    this.allowLate = false,
    this.teacherName = '',
    this.classSubject = '',
    this.fromDoubtId,
    this.note = '',
  });

  factory StudentAssignment.fromJson(Json json) => StudentAssignment(
    id: readInt(json['id']),
    classId: readInt(json['classId']),
    className: readString(json['className']),
    title: readString(json['title']),
    dueAt: readDateTimeOrNull(json['dueAt']),
    points: readInt(json['points']),
    questionCount: readInt(json['questionCount']),
    status: StudentAssignmentStatus.fromWire(json['status']),
    score: readDoubleOrNull(json['score']),
    percent: readDoubleOrNull(json['percent']),
    answered: readInt(json['answered']),
    kind: AssignmentKind.fromWire(json['kind']),
    estimatedMinutes: readInt(json['estimatedMinutes'], 5),
    lateUntil: readDateTimeOrNull(json['lateUntil']),
    allowLate: readBool(json['allowLate']),
    teacherName: readString(json['teacherName']),
    classSubject: readString(json['classSubject']),
    fromDoubtId: readIntOrNull(json['fromDoubtId']),
    note: readString(json['note']),
  );

  final int id;
  final int classId;
  final String className;
  final String title;
  final DateTime? dueAt;
  final int points;
  final int questionCount;
  final StudentAssignmentStatus status;

  /// Only set once the teacher has released the marks.
  final double? score;
  final double? percent;

  /// Saved (drafted) non-empty answers.
  final int answered;
  final AssignmentKind kind;
  final int estimatedMinutes;

  /// Late hand-ins accepted until then; null = any time when late work is allowed.
  final DateTime? lateUntil;

  /// Late hand-ins are accepted (until [lateUntil] when set).
  final bool allowLate;
  final String teacherName;
  final String classSubject;

  /// Set on a practice set sent after a doubt.
  final int? fromDoubtId;

  /// The teacher's overall note; "" until released.
  final String note;

  StudentAssignment copyWith({StudentAssignmentStatus? status, double? score, double? percent, int? answered, String? note}) => StudentAssignment(
    id: id,
    classId: classId,
    className: className,
    title: title,
    dueAt: dueAt,
    points: points,
    questionCount: questionCount,
    status: status ?? this.status,
    score: score ?? this.score,
    percent: percent ?? this.percent,
    answered: answered ?? this.answered,
    kind: kind,
    estimatedMinutes: estimatedMinutes,
    lateUntil: lateUntil,
    allowLate: allowLate,
    teacherName: teacherName,
    classSubject: classSubject,
    fromDoubtId: fromDoubtId,
    note: note ?? this.note,
  );

  Json toJson() => {
    'id': id,
    'classId': classId,
    'className': className,
    'title': title,
    'dueAt': writeDateTimeOrNull(dueAt),
    'points': points,
    'questionCount': questionCount,
    'status': status.wire,
    'score': score,
    'percent': percent,
    'answered': answered,
    'kind': kind.wire,
    'estimatedMinutes': estimatedMinutes,
    'lateUntil': writeDateTimeOrNull(lateUntil),
    'allowLate': allowLate,
    'teacherName': teacherName,
    'classSubject': classSubject,
    'fromDoubtId': fromDoubtId,
    'note': note,
  };
}

/// An option, a List II item or an ordering item as shown to a student: [index] is the original index
/// (for ordering, the position in the correct order); send it back in the answer.
class StudentOption {
  const StudentOption({required this.index, required this.text});

  factory StudentOption.fromJson(Json json) => StudentOption(index: readInt(json['index']), text: readString(json['text']));

  /// Original index; send this back as the choice.
  final int index;
  final String text;

  Json toJson() => {'index': index, 'text': text};
}

/// Typed view of a stored answer `response` object.
class AnswerResponse {
  const AnswerResponse(this.json);

  final Json json;

  /// mcq.
  int? get choice => readIntOrNull(json['choice']);

  /// msq.
  List<int> get choices => readIntList(json['choices']);

  /// nat.
  String? get value => readStringOrNull(json['value']);

  /// subjective.
  String? get text => readStringOrNull(json['text']);

  /// fill_blank, by blank id.
  Map<int, String> get blanks {
    final raw = asJson(json['blanks']);
    return {
      for (final entry in raw.entries)
        if (int.tryParse(entry.key) != null && entry.value != null) int.parse(entry.key): entry.value.toString(),
    };
  }

  /// match.
  List<MatchPair> get pairs => MatchPair.listFromJson(json['pairs']);

  /// ordering: indices into the correct-order items.
  List<int> get order => readIntList(json['order']);

  /// Upload ids of the student's working.
  List<int> get attachments => readIntList(json['attachments']);

  /// Nothing answered yet (attachments alone don't count).
  bool get isEmpty =>
      choice == null &&
      choices.isEmpty &&
      (value ?? '').trim().isEmpty &&
      (text ?? '').trim().isEmpty &&
      blanks.values.every((v) => v.trim().isEmpty) &&
      pairs.isEmpty &&
      order.isEmpty;
}

/// A saved, not yet handed-in answer.
class DraftAnswer {
  const DraftAnswer({this.response = const {}, this.flagged = false});

  factory DraftAnswer.fromJson(Json json) => DraftAnswer(response: asJson(json['response']), flagged: readBool(json['flagged']));

  final Json response;

  /// Marked by the student to come back to.
  final bool flagged;

  AnswerResponse get parsed => AnswerResponse(response);

  Json toJson() => {'response': response, 'flagged': flagged};
}

class StudentQuestion {
  const StudentQuestion({
    required this.id,
    required this.position,
    required this.type,
    required this.text,
    this.points = 0,
    this.options = const [],
    this.groupId,
    this.groupTitle = '',
    this.stimulus = '',
    this.part = '',
    this.blankIds = const [],
    this.left = const [],
    this.right = const [],
    this.items = const [],
    this.matchMode,
    this.working = WorkingPolicy.none,
    this.preset = Preset.none,
    this.expectedWords,
    this.draft,
  });

  factory StudentQuestion.fromJson(Json json) => StudentQuestion(
    id: readInt(json['id']),
    position: readInt(json['position']),
    type: QuestionType.fromWire(json['type']),
    text: readString(json['text']),
    points: readInt(json['points']),
    options: readList(json['options'], StudentOption.fromJson),
    groupId: readIntOrNull(json['groupId']),
    groupTitle: readString(json['groupTitle']),
    stimulus: readString(json['stimulus']),
    part: readString(json['part']),
    blankIds: readIntList(json['blankIds']),
    left: readStringList(json['left']),
    right: readList(json['right'], StudentOption.fromJson),
    items: readList(json['items'], StudentOption.fromJson),
    matchMode: MatchMode.fromWireOrNull(json['matchMode']),
    working: WorkingPolicy.fromJson(asJson(json['working'])),
    preset: Preset.fromWire(json['preset']),
    expectedWords: readObjectOrNull(json['expectedWords'], WordRange.fromJson),
    draft: readObjectOrNull(json['draft'], DraftAnswer.fromJson),
  );

  final int id;
  final int position;
  final QuestionType type;

  /// fill_blank: holds `{{1}}`, `{{2}}` placeholders.
  final String text;
  final int points;

  /// mcq/msq; shuffled per student when the assignment shuffles.
  final List<StudentOption> options;
  final int? groupId;
  final String groupTitle;
  final String stimulus;

  /// "a", "b", … within its group; "" otherwise.
  final String part;

  /// fill_blank: the blank ids in the text.
  final List<int> blankIds;

  /// match: List I, in order.
  final List<String> left;

  /// match: List II, shuffled per student.
  final List<StudentOption> right;

  /// ordering: shuffled per student; index = position in the correct order.
  final List<StudentOption> items;

  /// match, when the server sends it (not in the contract's StudentQuestion; null otherwise).
  final MatchMode? matchMode;
  final WorkingPolicy working;
  final Preset preset;
  final WordRange? expectedWords;

  /// The saved answer, or null.
  final DraftAnswer? draft;

  bool get inGroup => groupId != null;

  StudentQuestion copyWith({DraftAnswer? draft}) => StudentQuestion(
    id: id,
    position: position,
    type: type,
    text: text,
    points: points,
    options: options,
    groupId: groupId,
    groupTitle: groupTitle,
    stimulus: stimulus,
    part: part,
    blankIds: blankIds,
    left: left,
    right: right,
    items: items,
    matchMode: matchMode,
    working: working,
    preset: preset,
    expectedWords: expectedWords,
    draft: draft ?? this.draft,
  );

  Json toJson() => {
    'id': id,
    'position': position,
    'type': type.wire,
    'text': text,
    'points': points,
    'options': [for (final o in options) o.toJson()],
    'groupId': groupId,
    'groupTitle': groupTitle,
    'stimulus': stimulus,
    'part': part,
    'blankIds': blankIds,
    'left': left,
    'right': [for (final r in right) r.toJson()],
    'items': [for (final i in items) i.toJson()],
    'matchMode': matchMode?.wire,
    'working': working.toJson(),
    'preset': preset.wire,
    'expectedWords': expectedWords?.toJson(),
    'draft': draft?.toJson(),
  };
}

/// One marking point on a released written answer.
class CriterionResult {
  const CriterionResult({required this.text, this.points = 0, this.met = false});

  factory CriterionResult.fromJson(Json json) => CriterionResult(text: readString(json['text']), points: readDouble(json['points']), met: readBool(json['met']));

  final String text;
  final double points;
  final bool met;

  Json toJson() => {'text': text, 'points': points, 'met': met};
}

class StudentAnswer {
  const StudentAnswer({
    required this.questionId,
    this.response = const {},
    this.score,
    this.isCorrect,
    this.feedback = '',
    this.criteria = const [],
    this.autoScore,
    this.attachments = const [],
  });

  factory StudentAnswer.fromJson(Json json) => StudentAnswer(
    questionId: readInt(json['questionId']),
    response: asJson(json['response']),
    score: readDoubleOrNull(json['score']),
    isCorrect: readBoolOrNull(json['isCorrect']),
    feedback: readString(json['feedback']),
    criteria: readList(json['criteria'], CriterionResult.fromJson),
    autoScore: readDoubleOrNull(json['autoScore']),
    attachments: readList(json['attachments'], Upload.fromJson),
  );

  final int questionId;

  /// Raw response: `{"choice": 1}`, `{"choices": [0, 2]}`, `{"value": "6 V"}`, `{"text": "..."}`,
  /// `{"blanks": {"1": "ampere"}}`, `{"pairs": [[0, 2]]}` or `{"order": [2, 0, 1]}`. See [parsed].
  final Json response;
  final double? score;
  final bool? isCorrect;
  final String feedback;

  /// subjective, once released.
  final List<CriterionResult> criteria;
  final double? autoScore;
  final List<Upload> attachments;

  AnswerResponse get parsed => AnswerResponse(response);

  Json toJson() => {
    'questionId': questionId,
    'response': response,
    'score': score,
    'isCorrect': isCorrect,
    'feedback': feedback,
    'criteria': [for (final c in criteria) c.toJson()],
    'autoScore': autoScore,
    'attachments': [for (final a in attachments) a.toJson()],
  };
}

class StudentSubmission {
  const StudentSubmission({this.submittedAt, this.released = false, this.answers = const [], this.note = ''});

  factory StudentSubmission.fromJson(Json json) => StudentSubmission(
    submittedAt: readDateTimeOrNull(json['submittedAt']),
    released: readBool(json['released']),
    answers: readList(json['answers'], StudentAnswer.fromJson),
    note: readString(json['note']),
  );

  final DateTime? submittedAt;
  final bool released;
  final List<StudentAnswer> answers;

  /// The teacher's overall note.
  final String note;

  Json toJson() => {
    'submittedAt': writeDateTimeOrNull(submittedAt),
    'released': released,
    'answers': [for (final a in answers) a.toJson()],
    'note': note,
  };
}

class AnswerKeyEntry {
  const AnswerKeyEntry({required this.questionId, this.answerIndex, this.answerIndices = const [], this.answer});

  factory AnswerKeyEntry.fromJson(Json json) => AnswerKeyEntry(
    questionId: readInt(json['questionId']),
    answerIndex: readIntOrNull(json['answerIndex']),
    answerIndices: readIntList(json['answerIndices']),
    answer: readStringOrNull(json['answer']),
  );

  final int questionId;
  final int? answerIndex;
  final List<int> answerIndices;
  final String? answer;

  Json toJson() => {'questionId': questionId, 'answerIndex': answerIndex, 'answerIndices': answerIndices, 'answer': answer};
}

class StudentAssignmentDetail extends StudentAssignment {
  const StudentAssignmentDetail({
    required super.id,
    required super.classId,
    super.className,
    required super.title,
    super.dueAt,
    super.points,
    super.questionCount,
    super.status,
    super.score,
    super.percent,
    super.answered,
    super.kind,
    super.estimatedMinutes,
    super.lateUntil,
    super.allowLate,
    super.teacherName,
    super.classSubject,
    super.fromDoubtId,
    super.note,
    this.instructions = '',
    this.doodleHints = false,
    this.questions = const [],
    this.submission,
    this.answerKey = const [],
  });

  factory StudentAssignmentDetail.fromJson(Json json) {
    final base = StudentAssignment.fromJson(json);
    return StudentAssignmentDetail(
      id: base.id,
      classId: base.classId,
      className: base.className,
      title: base.title,
      dueAt: base.dueAt,
      points: base.points,
      questionCount: base.questionCount,
      status: base.status,
      score: base.score,
      percent: base.percent,
      answered: base.answered,
      kind: base.kind,
      estimatedMinutes: base.estimatedMinutes,
      lateUntil: base.lateUntil,
      allowLate: base.allowLate,
      teacherName: base.teacherName,
      classSubject: base.classSubject,
      fromDoubtId: base.fromDoubtId,
      note: base.note,
      instructions: readString(json['instructions']),
      doodleHints: readBool(json['doodleHints']),
      questions: readList(json['questions'], StudentQuestion.fromJson),
      submission: readObjectOrNull(json['submission'], StudentSubmission.fromJson),
      answerKey: readList(json['answerKey'], AnswerKeyEntry.fromJson),
    );
  }

  final String instructions;
  final bool doodleHints;
  final List<StudentQuestion> questions;

  /// Null until the student hands in.
  final StudentSubmission? submission;

  /// Only filled when answers are shown and the due date has passed.
  final List<AnswerKeyEntry> answerKey;

  @override
  StudentAssignmentDetail copyWith({
    StudentAssignmentStatus? status,
    double? score,
    double? percent,
    int? answered,
    String? note,
    List<StudentQuestion>? questions,
    StudentSubmission? submission,
  }) => StudentAssignmentDetail(
    id: id,
    classId: classId,
    className: className,
    title: title,
    dueAt: dueAt,
    points: points,
    questionCount: questionCount,
    status: status ?? this.status,
    score: score ?? this.score,
    percent: percent ?? this.percent,
    answered: answered ?? this.answered,
    kind: kind,
    estimatedMinutes: estimatedMinutes,
    lateUntil: lateUntil,
    teacherName: teacherName,
    classSubject: classSubject,
    fromDoubtId: fromDoubtId,
    note: note ?? this.note,
    instructions: instructions,
    doodleHints: doodleHints,
    questions: questions ?? this.questions,
    submission: submission ?? this.submission,
    answerKey: answerKey,
  );

  @override
  Json toJson() => {
    ...super.toJson(),
    'instructions': instructions,
    'doodleHints': doodleHints,
    'questions': [for (final q in questions) q.toJson()],
    'submission': submission?.toJson(),
    'answerKey': [for (final a in answerKey) a.toJson()],
  };
}

/// One answer in `POST /me/assignments/{id}/submit`, or the body of a saved draft. [attachments] are upload
/// ids of the student's working; any type may carry them.
class AnswerInput {
  const AnswerInput({required this.questionId, required this.response});

  AnswerInput.mcq(this.questionId, int choice, {List<int>? attachments}) : response = {'choice': choice, 'attachments': ?attachments};

  AnswerInput.msq(this.questionId, List<int> choices, {List<int>? attachments}) : response = {'choices': choices, 'attachments': ?attachments};

  AnswerInput.nat(this.questionId, String value, {List<int>? attachments}) : response = {'value': value, 'attachments': ?attachments};

  AnswerInput.subjective(this.questionId, String text, {List<int>? attachments}) : response = {'text': text, 'attachments': ?attachments};

  /// [blanks] by blank id: `{"blanks": {"1": "ampere", "2": "ohm"}}`.
  AnswerInput.fillBlank(this.questionId, Map<int, String> blanks, {List<int>? attachments})
    : response = {
        'blanks': {for (final entry in blanks.entries) '${entry.key}': entry.value},
        'attachments': ?attachments,
      };

  /// `{"pairs": [[0, 2], [1, 3]]}` as (left index, right original index).
  AnswerInput.match(this.questionId, List<MatchPair> pairs, {List<int>? attachments}) : response = {'pairs': MatchPair.listToJson(pairs), 'attachments': ?attachments};

  /// [order] = the items' indices (positions in the correct order) as the student arranged them.
  AnswerInput.ordering(this.questionId, List<int> order, {List<int>? attachments}) : response = {'order': order, 'attachments': ?attachments};

  /// Working only, nothing answered yet.
  AnswerInput.attachmentsOnly(this.questionId, List<int> attachments) : response = {'attachments': attachments};

  final int questionId;
  final Json response;

  AnswerResponse get parsed => AnswerResponse(response);

  /// A copy whose response carries [attachments] (replacing any).
  AnswerInput withAttachments(List<int> attachments) => AnswerInput(questionId: questionId, response: {...response, 'attachments': attachments});

  Json toJson() => {'questionId': questionId, 'response': response};
}

/// Result of `PUT /me/assignments/{id}/answers/{questionId}`.
class SavedAnswer {
  const SavedAnswer({required this.questionId, required this.savedAt});

  factory SavedAnswer.fromJson(Json json) => SavedAnswer(questionId: readInt(json['questionId']), savedAt: readDateTime(json['savedAt']));

  final int questionId;
  final DateTime savedAt;

  Json toJson() => {'questionId': questionId, 'savedAt': writeDateTime(savedAt)};
}
