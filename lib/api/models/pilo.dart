import 'package:tarklo/api/models/json.dart';

enum PiloChatKind {
  text('text'),
  voice('voice');

  const PiloChatKind(this.wire);

  final String wire;

  static PiloChatKind fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => text);
}

enum PiloRole {
  student('student'),
  pilo('pilo');

  const PiloRole(this.wire);

  final String wire;

  static PiloRole fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => pilo);
}

/// A student's chat with Pilo (storage only; replies come from the Pilo service later).
class PiloChat {
  const PiloChat({
    required this.id,
    this.title = '',
    this.kind = PiloChatKind.text,
    this.assignmentId,
    this.questionId,
    this.outcome = '',
    this.preview = '',
    required this.lastMessageAt,
    required this.createdAt,
  });

  factory PiloChat.fromJson(Json json) => PiloChat(
    id: readInt(json['id']),
    title: readString(json['title']),
    kind: PiloChatKind.fromWire(json['kind']),
    assignmentId: readIntOrNull(json['assignmentId']),
    questionId: readIntOrNull(json['questionId']),
    outcome: readString(json['outcome']),
    preview: readString(json['preview']),
    lastMessageAt: readDateTime(json['lastMessageAt']),
    createdAt: readDateTime(json['createdAt']),
  );

  final int id;
  final String title;
  final PiloChatKind kind;
  final int? assignmentId;

  /// Assignment question id.
  final int? questionId;

  /// Set by the server, e.g. "Doubt sent to Ms Iyer"; "" otherwise.
  final String outcome;
  final String preview;
  final DateTime lastMessageAt;
  final DateTime createdAt;

  PiloChat copyWith({String? title, String? outcome, String? preview, DateTime? lastMessageAt}) => PiloChat(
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

class PiloMessage {
  const PiloMessage({required this.id, required this.role, this.text = '', this.hint, required this.createdAt});

  factory PiloMessage.fromJson(Json json) => PiloMessage(
    id: readInt(json['id']),
    role: PiloRole.fromWire(json['role']),
    text: readString(json['text']),
    hint: readIntOrNull(json['hint']),
    createdAt: readDateTime(json['createdAt']),
  );

  final int id;
  final PiloRole role;
  final String text;

  /// Which hint this is (1, 2, …) on a Pilo message; null otherwise.
  final int? hint;
  final DateTime createdAt;

  Json toJson() => {'id': id, 'role': role.wire, 'text': text, 'hint': hint, 'createdAt': writeDateTime(createdAt)};
}

/// `GET /pilo/chats/{id}`: messages oldest first.
class PiloThread {
  const PiloThread({required this.chat, this.messages = const []});

  factory PiloThread.fromJson(Json json) => PiloThread(chat: PiloChat.fromJson(asJson(json['chat'])), messages: readList(json['messages'], PiloMessage.fromJson));

  final PiloChat chat;
  final List<PiloMessage> messages;

  Json toJson() => {
    'chat': chat.toJson(),
    'messages': [for (final m in messages) m.toJson()],
  };
}

/// Result of sending a message. [reply] stays null until the Pilo service is connected.
class PiloSent {
  const PiloSent({required this.message, this.reply});

  factory PiloSent.fromJson(Json json) => PiloSent(message: PiloMessage.fromJson(asJson(json['message'])), reply: readObjectOrNull(json['reply'], PiloMessage.fromJson));

  final PiloMessage message;
  final PiloMessage? reply;

  Json toJson() => {'message': message.toJson(), 'reply': reply?.toJson()};
}
