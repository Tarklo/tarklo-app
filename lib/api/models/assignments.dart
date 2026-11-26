import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/json.dart';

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
  };
}

/// One question as frozen into an assignment when it was assigned. [id] is the assignment question id.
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

  QuestionRef get sourceRef => QuestionRef(type: type, questionId: sourceQuestionId);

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

  Json toJson() => {
    'student': student.toJson(),
    'rollNo': rollNo,
    'status': status.wire,
    'submittedAt': writeDateTimeOrNull(submittedAt),
    'score': score,
    'percent': percent,
    'toMark': toMark,
    'released': released,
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
    this.instructions = '',
    this.allowLate = true,
    this.shuffle = true,
    this.piloHints = false,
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
      instructions: readString(json['instructions']),
      allowLate: readBool(json['allowLate'], fallback: true),
      shuffle: readBool(json['shuffle'], fallback: true),
      piloHints: readBool(json['piloHints']),
      showAnswers: readBool(json['showAnswers'], fallback: true),
      sourcePaperId: readIntOrNull(json['sourcePaperId']),
      questions: readList(json['questions'], AssignmentQuestion.fromJson),
      students: readList(json['students'], AssignmentStudent.fromJson),
    );
  }

  final String instructions;
  final bool allowLate;
  final bool shuffle;
  final bool piloHints;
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
    String? instructions,
    bool? allowLate,
    bool? shuffle,
    bool? piloHints,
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
    instructions: instructions ?? this.instructions,
    allowLate: allowLate ?? this.allowLate,
    shuffle: shuffle ?? this.shuffle,
    piloHints: piloHints ?? this.piloHints,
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
    'piloHints': piloHints,
    'showAnswers': showAnswers,
    'sourcePaperId': sourcePaperId,
    'questions': [for (final q in questions) q.toJson()],
    'students': [for (final s in students) s.toJson()],
  };
}

class AssignmentQuestionInput {
  const AssignmentQuestionInput({required this.type, required this.questionId, this.points});

  factory AssignmentQuestionInput.fromRef(QuestionRef ref, {int? points}) => AssignmentQuestionInput(type: ref.type, questionId: ref.questionId, points: points);

  final QuestionType type;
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
    this.piloHints = false,
    this.showAnswers = true,
    this.sourcePaperId,
    this.assign = false,
    required this.questions,
  });

  final List<int> classIds;
  final String title;
  final String? instructions;

  /// Required when [assign] is true.
  final DateTime? dueAt;
  final bool allowLate;
  final bool shuffle;
  final bool piloHints;
  final bool showAnswers;
  final int? sourcePaperId;

  /// Sends `status: "assigned"` when true, `"draft"` otherwise.
  final bool assign;
  final List<AssignmentQuestionInput> questions;

  Json toJson() => {
    'classIds': classIds,
    'title': title,
    'instructions': ?instructions,
    'dueAt': ?writeDateTimeOrNull(dueAt),
    'allowLate': allowLate,
    'shuffle': shuffle,
    'piloHints': piloHints,
    'showAnswers': showAnswers,
    'sourcePaperId': ?sourcePaperId,
    'status': assign ? 'assigned' : 'draft',
    'questions': [for (final q in questions) q.toJson()],
  };
}

/// Body of `PUT /assignments/{assignmentId}`; null fields are left unchanged.
class AssignmentPatch {
  const AssignmentPatch({this.title, this.instructions, this.dueAt, this.allowLate, this.shuffle, this.piloHints, this.showAnswers, this.assign = false});

  final String? title;
  final String? instructions;
  final DateTime? dueAt;
  final bool? allowLate;
  final bool? shuffle;
  final bool? piloHints;
  final bool? showAnswers;

  /// True moves a draft to assigned (creates the class post and notifies students).
  final bool assign;

  Json toJson() => {
    'title': ?title,
    'instructions': ?instructions,
    'dueAt': ?writeDateTimeOrNull(dueAt),
    'allowLate': ?allowLate,
    'shuffle': ?shuffle,
    'piloHints': ?piloHints,
    'showAnswers': ?showAnswers,
    if (assign) 'status': 'assigned',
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
  };
}

class MarkingAnswer {
  const MarkingAnswer({
    required this.answerId,
    required this.questionId,
    required this.student,
    this.response = '',
    this.isCorrect,
    this.score,
    this.criteriaMet = const [],
    this.feedback = '',
    this.autoMarked = false,
    this.markedAt,
    this.suggestion,
  });

  factory MarkingAnswer.fromJson(Json json) => MarkingAnswer(
    answerId: readInt(json['answerId']),
    questionId: readInt(json['questionId']),
    student: UserRef.fromJson(asJson(json['student'])),
    response: readString(json['response']),
    isCorrect: readBoolOrNull(json['isCorrect']),
    score: readDoubleOrNull(json['score']),
    criteriaMet: readIntList(json['criteriaMet']),
    feedback: readString(json['feedback']),
    autoMarked: readBool(json['autoMarked']),
    markedAt: readDateTimeOrNull(json['markedAt']),
    suggestion: json['suggestion'],
  );

  final int answerId;

  /// Assignment question id.
  final int questionId;
  final UserRef student;

  /// Display text: "(b) Ammeter" for mcq/msq, the value for nat, the text for subjective, "" if blank.
  final String response;

  /// Objective questions only.
  final bool? isCorrect;

  /// Null until marked.
  final double? score;

  /// Indices into the question's criteria.
  final List<int> criteriaMet;
  final String feedback;
  final bool autoMarked;
  final DateTime? markedAt;

  /// Reserved for Zuro; always null for now.
  final Object? suggestion;

  bool get isMarked => score != null;

  MarkingAnswer copyWith({String? response, bool? isCorrect, double? score, List<int>? criteriaMet, String? feedback, bool? autoMarked, DateTime? markedAt}) => MarkingAnswer(
    answerId: answerId,
    questionId: questionId,
    student: student,
    response: response ?? this.response,
    isCorrect: isCorrect ?? this.isCorrect,
    score: score ?? this.score,
    criteriaMet: criteriaMet ?? this.criteriaMet,
    feedback: feedback ?? this.feedback,
    autoMarked: autoMarked ?? this.autoMarked,
    markedAt: markedAt ?? this.markedAt,
    suggestion: suggestion,
  );

  Json toJson() => {
    'answerId': answerId,
    'questionId': questionId,
    'student': student.toJson(),
    'response': response,
    'isCorrect': isCorrect,
    'score': score,
    'criteriaMet': criteriaMet,
    'feedback': feedback,
    'autoMarked': autoMarked,
    'markedAt': writeDateTimeOrNull(markedAt),
    'suggestion': suggestion,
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
  handedIn('handed_in'),
  late('late'),
  missing('missing'),
  marked('marked');

  const StudentAssignmentStatus(this.wire);

  final String wire;

  static StudentAssignmentStatus fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => todo);
}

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
  };
}

class StudentOption {
  const StudentOption({required this.index, required this.text});

  factory StudentOption.fromJson(Json json) => StudentOption(index: readInt(json['index']), text: readString(json['text']));

  /// Original option index; send this back as the choice.
  final int index;
  final String text;

  Json toJson() => {'index': index, 'text': text};
}

class StudentQuestion {
  const StudentQuestion({required this.id, required this.position, required this.type, required this.text, this.points = 0, this.options = const []});

  factory StudentQuestion.fromJson(Json json) => StudentQuestion(
    id: readInt(json['id']),
    position: readInt(json['position']),
    type: QuestionType.fromWire(json['type']),
    text: readString(json['text']),
    points: readInt(json['points']),
    options: readList(json['options'], StudentOption.fromJson),
  );

  final int id;
  final int position;
  final QuestionType type;
  final String text;
  final int points;

  /// Shuffled per student when the assignment shuffles.
  final List<StudentOption> options;

  Json toJson() => {
    'id': id,
    'position': position,
    'type': type.wire,
    'text': text,
    'points': points,
    'options': [for (final o in options) o.toJson()],
  };
}

class StudentAnswer {
  const StudentAnswer({required this.questionId, this.response = const {}, this.score, this.isCorrect, this.feedback = ''});

  factory StudentAnswer.fromJson(Json json) => StudentAnswer(
    questionId: readInt(json['questionId']),
    response: asJson(json['response']),
    score: readDoubleOrNull(json['score']),
    isCorrect: readBoolOrNull(json['isCorrect']),
    feedback: readString(json['feedback']),
  );

  final int questionId;

  /// Raw response: `{"choice": 1}`, `{"choices": [0, 2]}`, `{"value": "6 V"}` or `{"text": "..."}`.
  final Json response;
  final double? score;
  final bool? isCorrect;
  final String feedback;

  Json toJson() => {'questionId': questionId, 'response': response, 'score': score, 'isCorrect': isCorrect, 'feedback': feedback};
}

class StudentSubmission {
  const StudentSubmission({this.submittedAt, this.released = false, this.answers = const []});

  factory StudentSubmission.fromJson(Json json) =>
      StudentSubmission(submittedAt: readDateTimeOrNull(json['submittedAt']), released: readBool(json['released']), answers: readList(json['answers'], StudentAnswer.fromJson));

  final DateTime? submittedAt;
  final bool released;
  final List<StudentAnswer> answers;

  Json toJson() => {
    'submittedAt': writeDateTimeOrNull(submittedAt),
    'released': released,
    'answers': [for (final a in answers) a.toJson()],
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
    this.instructions = '',
    this.piloHints = false,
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
      instructions: readString(json['instructions']),
      piloHints: readBool(json['piloHints']),
      questions: readList(json['questions'], StudentQuestion.fromJson),
      submission: readObjectOrNull(json['submission'], StudentSubmission.fromJson),
      answerKey: readList(json['answerKey'], AnswerKeyEntry.fromJson),
    );
  }

  final String instructions;
  final bool piloHints;
  final List<StudentQuestion> questions;

  /// Null until the student hands in.
  final StudentSubmission? submission;

  /// Only filled when answers are shown and the due date has passed.
  final List<AnswerKeyEntry> answerKey;

  @override
  Json toJson() => {
    ...super.toJson(),
    'instructions': instructions,
    'piloHints': piloHints,
    'questions': [for (final q in questions) q.toJson()],
    'submission': submission?.toJson(),
    'answerKey': [for (final a in answerKey) a.toJson()],
  };
}

/// One answer in `POST /me/assignments/{id}/submit`.
class AnswerInput {
  const AnswerInput({required this.questionId, required this.response});

  AnswerInput.mcq(this.questionId, int choice) : response = {'choice': choice};

  AnswerInput.msq(this.questionId, List<int> choices) : response = {'choices': choices};

  AnswerInput.nat(this.questionId, String value) : response = {'value': value};

  AnswerInput.subjective(this.questionId, String text) : response = {'text': text};

  final int questionId;
  final Json response;

  Json toJson() => {'questionId': questionId, 'response': response};
}
