import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/json.dart';

enum StudentFlag {
  missing('missing'),
  late('late'),
  dropping('dropping');

  const StudentFlag(this.wire);

  final String wire;

  static StudentFlag? fromWire(Object? wire) {
    for (final value in values) {
      if (value.wire == wire) return value;
    }
    return null;
  }
}

enum AuthorRole {
  teacher('teacher'),
  student('student');

  const AuthorRole(this.wire);

  final String wire;

  static AuthorRole fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => student);
}

enum PostKind {
  post('post'),
  assignment('assignment');

  const PostKind(this.wire);

  final String wire;

  static PostKind fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => post);
}

class NextDue {
  const NextDue({required this.assignmentId, required this.title, required this.dueAt});

  factory NextDue.fromJson(Json json) => NextDue(assignmentId: readInt(json['assignmentId']), title: readString(json['title']), dueAt: readDateTime(json['dueAt']));

  final int assignmentId;
  final String title;
  final DateTime dueAt;

  Json toJson() => {'assignmentId': assignmentId, 'title': title, 'dueAt': writeDateTime(dueAt)};
}

class CoTeacher {
  const CoTeacher({required this.user, this.label = ''});

  factory CoTeacher.fromJson(Json json) => CoTeacher(user: UserRef.fromJson(asJson(json['user'])), label: readString(json['label']));

  final UserRef user;
  final String label;

  Json toJson() => {'user': user.toJson(), 'label': label};
}

class ClassSummary {
  const ClassSummary({
    required this.id,
    required this.name,
    this.subject = '',
    this.tags = const [],
    this.joinCode = '',
    this.isOwner = false,
    required this.teacher,
    this.coTeachers = const [],
    this.studentCount = 0,
    this.toMarkCount = 0,
    this.nextDue,
    this.studentsPreview = const [],
    this.archived = false,
    required this.createdAt,
  });

  factory ClassSummary.fromJson(Json json) => ClassSummary(
    id: readInt(json['id']),
    name: readString(json['name']),
    subject: readString(json['subject']),
    tags: readStringList(json['tags']),
    joinCode: readString(json['joinCode']),
    isOwner: readBool(json['isOwner']),
    teacher: UserRef.fromJson(asJson(json['teacher'])),
    coTeachers: readList(json['coTeachers'], CoTeacher.fromJson),
    studentCount: readInt(json['studentCount']),
    toMarkCount: readInt(json['toMarkCount']),
    nextDue: readObjectOrNull(json['nextDue'], NextDue.fromJson),
    studentsPreview: readList(json['studentsPreview'], UserRef.fromJson),
    archived: readBool(json['archived']),
    createdAt: readDateTime(json['createdAt']),
  );

  final int id;
  final String name;
  final String subject;
  final List<String> tags;

  /// Empty for students.
  final String joinCode;
  final bool isOwner;
  final UserRef teacher;
  final List<CoTeacher> coTeachers;
  final int studentCount;

  /// Submissions handed in with at least one unmarked answer.
  final int toMarkCount;
  final NextDue? nextDue;

  /// First five students by roll number.
  final List<UserRef> studentsPreview;
  final bool archived;
  final DateTime createdAt;

  ClassSummary copyWith({
    String? name,
    String? subject,
    List<String>? tags,
    String? joinCode,
    bool? isOwner,
    UserRef? teacher,
    List<CoTeacher>? coTeachers,
    int? studentCount,
    int? toMarkCount,
    NextDue? nextDue,
    List<UserRef>? studentsPreview,
    bool? archived,
  }) => ClassSummary(
    id: id,
    name: name ?? this.name,
    subject: subject ?? this.subject,
    tags: tags ?? this.tags,
    joinCode: joinCode ?? this.joinCode,
    isOwner: isOwner ?? this.isOwner,
    teacher: teacher ?? this.teacher,
    coTeachers: coTeachers ?? this.coTeachers,
    studentCount: studentCount ?? this.studentCount,
    toMarkCount: toMarkCount ?? this.toMarkCount,
    nextDue: nextDue ?? this.nextDue,
    studentsPreview: studentsPreview ?? this.studentsPreview,
    archived: archived ?? this.archived,
    createdAt: createdAt,
  );

  Json toJson() => {
    'id': id,
    'name': name,
    'subject': subject,
    'tags': tags,
    'joinCode': joinCode,
    'isOwner': isOwner,
    'teacher': teacher.toJson(),
    'coTeachers': [for (final c in coTeachers) c.toJson()],
    'studentCount': studentCount,
    'toMarkCount': toMarkCount,
    'nextDue': nextDue?.toJson(),
    'studentsPreview': [for (final s in studentsPreview) s.toJson()],
    'archived': archived,
    'createdAt': writeDateTime(createdAt),
  };
}

/// Body of `PUT /classes/{classId}`; null fields are left unchanged.
class ClassPatch {
  const ClassPatch({this.name, this.subject, this.tags, this.archived});

  final String? name;
  final String? subject;
  final List<String>? tags;
  final bool? archived;

  Json toJson() => {'name': ?name, 'subject': ?subject, 'tags': ?tags, 'archived': ?archived};
}

/// A student row on the class Students tab. Numbers count only released or marked submissions.
class ClassStudent {
  const ClassStudent({
    required this.student,
    this.email = '',
    this.rollNo = '',
    this.average,
    this.onTimeRate,
    this.trend = const [],
    this.flags = const [],
    this.lastSeenAt,
    required this.joinedAt,
  });

  factory ClassStudent.fromJson(Json json) => ClassStudent(
    student: UserRef.fromJson(asJson(json['student'])),
    email: readString(json['email']),
    rollNo: readString(json['rollNo']),
    average: readDoubleOrNull(json['average']),
    onTimeRate: readDoubleOrNull(json['onTimeRate']),
    trend: readDoubleList(json['trend']),
    flags: [for (final flag in readStringList(json['flags'])) ?StudentFlag.fromWire(flag)],
    lastSeenAt: readDateTimeOrNull(json['lastSeenAt']),
    joinedAt: readDateTime(json['joinedAt']),
  );

  final UserRef student;
  final String email;
  final String rollNo;
  final double? average;
  final double? onTimeRate;

  /// Last (up to) four marked assignment percents, oldest first.
  final List<double> trend;

  /// Unknown flags are dropped.
  final List<StudentFlag> flags;
  final DateTime? lastSeenAt;
  final DateTime joinedAt;

  Json toJson() => {
    'student': student.toJson(),
    'email': email,
    'rollNo': rollNo,
    'average': average,
    'onTimeRate': onTimeRate,
    'trend': trend,
    'flags': [for (final f in flags) f.wire],
    'lastSeenAt': writeDateTimeOrNull(lastSeenAt),
    'joinedAt': writeDateTime(joinedAt),
  };
}

/// `{id, title, dueAt|null, points}` as used on posts and the marks grid.
class AssignmentRef {
  const AssignmentRef({required this.id, required this.title, this.dueAt, this.points = 0});

  factory AssignmentRef.fromJson(Json json) =>
      AssignmentRef(id: readInt(json['id']), title: readString(json['title']), dueAt: readDateTimeOrNull(json['dueAt']), points: readInt(json['points']));

  final int id;
  final String title;
  final DateTime? dueAt;
  final int points;

  Json toJson() => {'id': id, 'title': title, 'dueAt': writeDateTimeOrNull(dueAt), 'points': points};
}

class Comment {
  const Comment({required this.id, required this.author, required this.body, required this.createdAt});

  factory Comment.fromJson(Json json) =>
      Comment(id: readInt(json['id']), author: UserRef.fromJson(asJson(json['author'])), body: readString(json['body']), createdAt: readDateTime(json['createdAt']));

  final int id;
  final UserRef author;
  final String body;
  final DateTime createdAt;

  Json toJson() => {'id': id, 'author': author.toJson(), 'body': body, 'createdAt': writeDateTime(createdAt)};
}

class Post {
  const Post({
    required this.id,
    required this.classId,
    required this.author,
    this.authorRole = AuthorRole.teacher,
    this.kind = PostKind.post,
    this.title = '',
    this.body = '',
    this.attachmentName = '',
    this.pinned = false,
    this.assignment,
    this.comments = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  factory Post.fromJson(Json json) => Post(
    id: readInt(json['id']),
    classId: readInt(json['classId']),
    author: UserRef.fromJson(asJson(json['author'])),
    authorRole: AuthorRole.fromWire(json['authorRole']),
    kind: PostKind.fromWire(json['kind']),
    title: readString(json['title']),
    body: readString(json['body']),
    attachmentName: readString(json['attachmentName']),
    pinned: readBool(json['pinned']),
    assignment: readObjectOrNull(json['assignment'], AssignmentRef.fromJson),
    comments: readList(json['comments'], Comment.fromJson),
    createdAt: readDateTime(json['createdAt']),
    updatedAt: readDateTime(json['updatedAt']),
  );

  final int id;
  final int classId;
  final UserRef author;
  final AuthorRole authorRole;
  final PostKind kind;
  final String title;
  final String body;
  final String attachmentName;
  final bool pinned;

  /// Set when [kind] is [PostKind.assignment].
  final AssignmentRef? assignment;

  /// Oldest first.
  final List<Comment> comments;
  final DateTime createdAt;
  final DateTime updatedAt;

  Post copyWith({String? title, String? body, String? attachmentName, bool? pinned, AssignmentRef? assignment, List<Comment>? comments, DateTime? updatedAt}) => Post(
    id: id,
    classId: classId,
    author: author,
    authorRole: authorRole,
    kind: kind,
    title: title ?? this.title,
    body: body ?? this.body,
    attachmentName: attachmentName ?? this.attachmentName,
    pinned: pinned ?? this.pinned,
    assignment: assignment ?? this.assignment,
    comments: comments ?? this.comments,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  Json toJson() => {
    'id': id,
    'classId': classId,
    'author': author.toJson(),
    'authorRole': authorRole.wire,
    'kind': kind.wire,
    'title': title,
    'body': body,
    'attachmentName': attachmentName,
    'pinned': pinned,
    'assignment': assignment?.toJson(),
    'comments': [for (final c in comments) c.toJson()],
    'createdAt': writeDateTime(createdAt),
    'updatedAt': writeDateTime(updatedAt),
  };
}

class Session {
  const Session({
    required this.id,
    required this.classId,
    this.className = '',
    this.subject = '',
    required this.startsAt,
    this.durationMinutes = 0,
    this.title = '',
    this.material = '',
  });

  factory Session.fromJson(Json json) => Session(
    id: readInt(json['id']),
    classId: readInt(json['classId']),
    className: readString(json['className']),
    subject: readString(json['subject']),
    startsAt: readDateTime(json['startsAt']),
    durationMinutes: readInt(json['durationMinutes']),
    title: readString(json['title']),
    material: readString(json['material']),
  );

  final int id;
  final int classId;
  final String className;
  final String subject;
  final DateTime startsAt;
  final int durationMinutes;
  final String title;

  /// e.g. "Script", "Slides", or "".
  final String material;

  DateTime get endsAt => startsAt.add(Duration(minutes: durationMinutes));

  Json toJson() => {
    'id': id,
    'classId': classId,
    'className': className,
    'subject': subject,
    'startsAt': writeDateTime(startsAt),
    'durationMinutes': durationMinutes,
    'title': title,
    'material': material,
  };
}

class MarksCell {
  const MarksCell({required this.assignmentId, this.score, this.percent, this.status = SubmissionStatus.none});

  factory MarksCell.fromJson(Json json) => MarksCell(
    assignmentId: readInt(json['assignmentId']),
    score: readDoubleOrNull(json['score']),
    percent: readDoubleOrNull(json['percent']),
    status: SubmissionStatus.fromWire(json['status']),
  );

  final int assignmentId;
  final double? score;
  final double? percent;
  final SubmissionStatus status;

  Json toJson() => {'assignmentId': assignmentId, 'score': score, 'percent': percent, 'status': status.wire};
}

class MarksRow {
  const MarksRow({required this.student, this.rollNo = '', this.cells = const [], this.average});

  factory MarksRow.fromJson(Json json) => MarksRow(
    student: UserRef.fromJson(asJson(json['student'])),
    rollNo: readString(json['rollNo']),
    cells: readList(json['cells'], MarksCell.fromJson),
    average: readDoubleOrNull(json['average']),
  );

  final UserRef student;
  final String rollNo;

  /// One per [MarksGrid.assignments], same order.
  final List<MarksCell> cells;
  final double? average;

  Json toJson() => {
    'student': student.toJson(),
    'rollNo': rollNo,
    'cells': [for (final c in cells) c.toJson()],
    'average': average,
  };
}

class MarksGrid {
  const MarksGrid({this.assignments = const [], this.rows = const [], this.classAverage});

  factory MarksGrid.fromJson(Json json) => MarksGrid(
    assignments: readList(json['assignments'], AssignmentRef.fromJson),
    rows: readList(json['rows'], MarksRow.fromJson),
    classAverage: readDoubleOrNull(json['classAverage']),
  );

  /// Assigned assignments only, by due date ascending.
  final List<AssignmentRef> assignments;
  final List<MarksRow> rows;
  final double? classAverage;

  Json toJson() => {
    'assignments': [for (final a in assignments) a.toJson()],
    'rows': [for (final r in rows) r.toJson()],
    'classAverage': classAverage,
  };
}
