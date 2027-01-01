import 'package:tarklo/api/models/classes.dart';
import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/doodle.dart';
import 'package:tarklo/i18n/strings.g.dart';

enum DoubtKind {
  doubt('doubt'),

  /// "Ask for more time".
  extension('extension'),

  /// "Ask about this mark".
  markQuery('mark_query');

  const DoubtKind(this.wire);

  final String wire;

  /// "Doubt", "More time", "Mark query": in the language showing now.
  String get label => switch (this) {
    doubt => t.common.enums.doubtKind.doubt,
    extension => t.common.enums.doubtKind.moreTime,
    markQuery => t.common.enums.doubtKind.markQuery,
  };

  static DoubtKind fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => doubt);
}

enum DoubtStatus {
  open('open'),
  answered('answered'),
  inClass('in_class'),
  solved('solved'),
  withdrawn('withdrawn');

  const DoubtStatus(this.wire);

  final String wire;

  /// Still on the student's open list (open, answered or in class).
  bool get isOpen => this == open || this == answered || this == inClass;

  static DoubtStatus fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => open);
}

/// Where in an assignment a doubt was asked. [questionId] is the assignment question id.
class DoubtWhere {
  const DoubtWhere({required this.assignmentId, this.assignmentTitle = '', required this.questionId, this.position = 0, this.questionText = ''});

  factory DoubtWhere.fromJson(Json json) => DoubtWhere(
    assignmentId: readInt(json['assignmentId']),
    assignmentTitle: readString(json['assignmentTitle']),
    questionId: readInt(json['questionId']),
    position: readInt(json['position']),
    questionText: readString(json['questionText']),
  );

  final int assignmentId;
  final String assignmentTitle;
  final int questionId;
  final int position;
  final String questionText;

  Json toJson() => {'assignmentId': assignmentId, 'assignmentTitle': assignmentTitle, 'questionId': questionId, 'position': position, 'questionText': questionText};
}

class Doubt {
  const Doubt({
    required this.id,
    this.kind = DoubtKind.doubt,
    this.status = DoubtStatus.open,
    required this.student,
    required this.classInfo,
    this.where,
    this.text = '',
    this.language = '',
    this.textEnglish,
    this.doodleNote = const [],
    this.shareChat = false,
    this.doodleChatId,
    this.messages = 0,
    required this.createdAt,
    required this.lastMessageAt,
    this.answeredAt,
  });

  factory Doubt.fromJson(Json json) => Doubt(
    id: readInt(json['id']),
    kind: DoubtKind.fromWire(json['kind']),
    status: DoubtStatus.fromWire(json['status']),
    student: UserRef.fromJson(asJson(json['student'])),
    classInfo: ClassRef.fromJson(asJson(json['class'])),
    where: readObjectOrNull(json['where'], DoubtWhere.fromJson),
    text: readString(json['text']),
    language: readString(json['language']),
    textEnglish: readStringOrNull(json['textEnglish']),
    doodleNote: readStringList(json['doodleNote']),
    shareChat: readBool(json['shareChat']),
    doodleChatId: readIntOrNull(json['doodleChatId']),
    messages: readInt(json['messages']),
    createdAt: readDateTime(json['createdAt']),
    lastMessageAt: readDateTime(json['lastMessageAt']),
    answeredAt: readDateTimeOrNull(json['answeredAt']),
  );

  final int id;
  final DoubtKind kind;
  final DoubtStatus status;
  final UserRef student;

  /// The `class` field on the wire.
  final ClassRef classInfo;

  /// Null when not asked from an assignment question.
  final DoubtWhere? where;
  final String text;
  final String language;

  /// Reserved for translation; null for now.
  final String? textEnglish;

  /// What Doodle tried (written by the Doodle service; empty until then).
  final List<String> doodleNote;

  /// The student shares their Doodle chat with the teachers.
  final bool shareChat;
  final int? doodleChatId;

  /// Messages in the thread.
  final int messages;
  final DateTime createdAt;
  final DateTime lastMessageAt;
  final DateTime? answeredAt;

  Json toJson() => {
    'id': id,
    'kind': kind.wire,
    'status': status.wire,
    'student': student.toJson(),
    'class': classInfo.toJson(),
    'where': where?.toJson(),
    'text': text,
    'language': language,
    'textEnglish': textEnglish,
    'doodleNote': doodleNote,
    'shareChat': shareChat,
    'doodleChatId': doodleChatId,
    'messages': messages,
    'createdAt': writeDateTime(createdAt),
    'lastMessageAt': writeDateTime(lastMessageAt),
    'answeredAt': writeDateTimeOrNull(answeredAt),
  };
}

class DoubtMessage {
  const DoubtMessage({required this.id, required this.author, this.role = AuthorRole.student, this.text = '', required this.createdAt});

  factory DoubtMessage.fromJson(Json json) => DoubtMessage(
    id: readInt(json['id']),
    author: UserRef.fromJson(asJson(json['author'])),
    role: AuthorRole.fromWire(json['role']),
    text: readString(json['text']),
    createdAt: readDateTime(json['createdAt']),
  );

  final int id;
  final UserRef author;
  final AuthorRole role;
  final String text;
  final DateTime createdAt;

  Json toJson() => {'id': id, 'author': author.toJson(), 'role': role.wire, 'text': text, 'createdAt': writeDateTime(createdAt)};
}

/// A doubt with its thread and, for the student or when shared, the Doodle chat.
class DoubtDetail extends Doubt {
  const DoubtDetail({
    required super.id,
    super.kind,
    super.status,
    required super.student,
    required super.classInfo,
    super.where,
    super.text,
    super.language,
    super.textEnglish,
    super.doodleNote,
    super.shareChat,
    super.doodleChatId,
    super.messages,
    required super.createdAt,
    required super.lastMessageAt,
    super.answeredAt,
    this.thread = const [],
    this.chat = const [],
  });

  factory DoubtDetail.fromJson(Json json) {
    final base = Doubt.fromJson(json);
    return DoubtDetail(
      id: base.id,
      kind: base.kind,
      status: base.status,
      student: base.student,
      classInfo: base.classInfo,
      where: base.where,
      text: base.text,
      language: base.language,
      textEnglish: base.textEnglish,
      doodleNote: base.doodleNote,
      shareChat: base.shareChat,
      doodleChatId: base.doodleChatId,
      messages: base.messages,
      createdAt: base.createdAt,
      lastMessageAt: base.lastMessageAt,
      answeredAt: base.answeredAt,
      thread: readList(json['thread'], DoubtMessage.fromJson),
      chat: readList(json['chat'], DoodleMessage.fromJson),
    );
  }

  /// Oldest first.
  final List<DoubtMessage> thread;

  /// The linked Doodle chat; empty unless shared (teachers) or for the student.
  final List<DoodleMessage> chat;

  @override
  Json toJson() => {
    ...super.toJson(),
    'thread': [for (final m in thread) m.toJson()],
    'chat': [for (final m in chat) m.toJson()],
  };
}

/// Open doubts grouped by (class, assignment question); doubts not from an assignment group by class.
class DoubtGroup {
  const DoubtGroup({required this.key, required this.classInfo, this.where, this.count = 0, this.students = const [], this.doubtIds = const []});

  factory DoubtGroup.fromJson(Json json) => DoubtGroup(
    key: readString(json['key']),
    classInfo: ClassRef.fromJson(asJson(json['class'])),
    where: readObjectOrNull(json['where'], DoubtWhere.fromJson),
    count: readInt(json['count']),
    students: readList(json['students'], UserRef.fromJson),
    doubtIds: readIntList(json['doubtIds']),
  );

  final String key;

  /// The `class` field on the wire (`{id, name}`).
  final ClassRef classInfo;

  /// Null for the "Not in an assignment" group.
  final DoubtWhere? where;
  final int count;
  final List<UserRef> students;
  final List<int> doubtIds;

  Json toJson() => {
    'key': key,
    'class': {'id': classInfo.id, 'name': classInfo.name},
    'where': where?.toJson(),
    'count': count,
    'students': [for (final s in students) s.toJson()],
    'doubtIds': doubtIds,
  };
}

class DoubtStats {
  const DoubtStats({this.open = 0, this.answeredThisWeek = 0, this.medianReplyMinutes, this.settledByDoodle});

  factory DoubtStats.fromJson(Json json) => DoubtStats(
    open: readInt(json['open']),
    answeredThisWeek: readInt(json['answeredThisWeek']),
    medianReplyMinutes: readIntOrNull(json['medianReplyMinutes']),
    settledByDoodle: json['settledByDoodle'],
  );

  final int open;
  final int answeredThisWeek;
  final int? medianReplyMinutes;

  /// Reserved for the Doodle service; always null for now.
  final Object? settledByDoodle;

  Json toJson() => {'open': open, 'answeredThisWeek': answeredThisWeek, 'medianReplyMinutes': medianReplyMinutes, 'settledByDoodle': settledByDoodle};
}

/// Body of `POST /doubts` (student, member of [classId]). [questionId] is an assignment question id in [assignmentId].
class NewDoubtInput {
  const NewDoubtInput({required this.classId, required this.text, this.kind, this.assignmentId, this.questionId, this.language, this.doodleNote, this.doodleChatId, this.shareChat});

  final int classId;
  final String text;
  final DoubtKind? kind;
  final int? assignmentId;
  final int? questionId;
  final String? language;
  final List<String>? doodleNote;
  final int? doodleChatId;
  final bool? shareChat;

  Json toJson() => {
    'classId': classId,
    'kind': ?kind?.wire,
    'assignmentId': ?assignmentId,
    'questionId': ?questionId,
    'text': text,
    'language': ?language,
    'doodleNote': ?doodleNote,
    'doodleChatId': ?doodleChatId,
    'shareChat': ?shareChat,
  };
}
