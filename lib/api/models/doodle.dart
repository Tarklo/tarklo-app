import 'package:tarklo/api/models/json.dart';

enum DoodleChatKind {
  text('text'),
  voice('voice');

  const DoodleChatKind(this.wire);

  final String wire;

  static DoodleChatKind fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => text);
}

enum DoodleRole {
  student('student'),
  doodle('doodle');

  const DoodleRole(this.wire);

  final String wire;

  static DoodleRole fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => doodle);
}

/// A student's chat with Doodle (storage only; replies come from the Doodle service later).
class DoodleChat {
  const DoodleChat({
    required this.id,
    this.title = '',
    this.kind = DoodleChatKind.text,
    this.assignmentId,
    this.questionId,
    this.outcome = '',
    this.preview = '',
    required this.lastMessageAt,
    required this.createdAt,
  });

  factory DoodleChat.fromJson(Json json) => DoodleChat(
    id: readInt(json['id']),
    title: readString(json['title']),
    kind: DoodleChatKind.fromWire(json['kind']),
    assignmentId: readIntOrNull(json['assignmentId']),
    questionId: readIntOrNull(json['questionId']),
    outcome: readString(json['outcome']),
    preview: readString(json['preview']),
    lastMessageAt: readDateTime(json['lastMessageAt']),
    createdAt: readDateTime(json['createdAt']),
  );

  final int id;
  final String title;
  final DoodleChatKind kind;
  final int? assignmentId;

  /// Assignment question id.
  final int? questionId;

  /// Set by the server, e.g. "Doubt sent to Ms Iyer"; "" otherwise.
  final String outcome;
  final String preview;
  final DateTime lastMessageAt;
  final DateTime createdAt;

  DoodleChat copyWith({String? title, String? outcome, String? preview, DateTime? lastMessageAt}) => DoodleChat(
    id: id,
    title: title ?? this.title,
    kind: kind,
    assignmentId: assignmentId,
    questionId: questionId,
    outcome: outcome ?? this.outcome,
    preview: preview ?? this.preview,
    lastMessageAt: lastMessageAt ?? this.lastMessageAt,
    createdAt: createdAt,
  );

  Json toJson() => {
    'id': id,
    'title': title,
    'kind': kind.wire,
    'assignmentId': assignmentId,
    'questionId': questionId,
    'outcome': outcome,
    'preview': preview,
    'lastMessageAt': writeDateTime(lastMessageAt),
    'createdAt': writeDateTime(createdAt),
  };
}

class DoodleMessage {
  const DoodleMessage({required this.id, required this.role, this.text = '', this.hint, required this.createdAt});

  factory DoodleMessage.fromJson(Json json) => DoodleMessage(
    id: readInt(json['id']),
    role: DoodleRole.fromWire(json['role']),
    text: readString(json['text']),
    hint: readIntOrNull(json['hint']),
    createdAt: readDateTime(json['createdAt']),
  );

  final int id;
  final DoodleRole role;
  final String text;

  /// Which hint this is (1, 2, …) on a Doodle message; null otherwise.
  final int? hint;
  final DateTime createdAt;

  Json toJson() => {'id': id, 'role': role.wire, 'text': text, 'hint': hint, 'createdAt': writeDateTime(createdAt)};
}

/// `GET /doodle/chats/{id}`: messages oldest first.
class DoodleThread {
  const DoodleThread({required this.chat, this.messages = const []});

  factory DoodleThread.fromJson(Json json) => DoodleThread(chat: DoodleChat.fromJson(asJson(json['chat'])), messages: readList(json['messages'], DoodleMessage.fromJson));

  final DoodleChat chat;
  final List<DoodleMessage> messages;

  Json toJson() => {
    'chat': chat.toJson(),
    'messages': [for (final m in messages) m.toJson()],
  };
}

/// Result of sending a message. [reply] stays null until the Doodle service is connected.
class DoodleSent {
  const DoodleSent({required this.message, this.reply});

  factory DoodleSent.fromJson(Json json) => DoodleSent(message: DoodleMessage.fromJson(asJson(json['message'])), reply: readObjectOrNull(json['reply'], DoodleMessage.fromJson));

  final DoodleMessage message;
  final DoodleMessage? reply;

  Json toJson() => {'message': message.toJson(), 'reply': reply?.toJson()};
}
