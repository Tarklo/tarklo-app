import 'package:tarklo/api/models/json.dart';

enum ContextChipKind {
  classroom('class'),
  student('student'),
  assignment('assignment'),
  document('document');

  const ContextChipKind(this.wire);

  final String wire;

  static ContextChipKind fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => document);
}

class ContextChip {
  const ContextChip({required this.kind, required this.id, required this.label});

  factory ContextChip.fromJson(Json json) => ContextChip(kind: ContextChipKind.fromWire(json['kind']), id: readString(json['id']), label: readString(json['label']));

  final ContextChipKind kind;

  /// String on the wire, even for numeric ids.
  final String id;
  final String label;

  Json toJson() => {'kind': kind.wire, 'id': id, 'label': label};
}

/// The title the server gives a chat that has none yet. It is data (the Folio screens show it
/// translated), so it stays as the server writes it.
const _serverChatTitle = 'New chat'; // i18n-ignore

class ChatSummary {
  const ChatSummary({required this.id, this.title = _serverChatTitle, this.context = const [], this.preview = '', required this.lastMessageAt, required this.createdAt});

  factory ChatSummary.fromJson(Json json) => ChatSummary(
    id: readInt(json['id']),
    title: readString(json['title']),
    context: readList(json['context'], ContextChip.fromJson),
    preview: readString(json['preview']),
    lastMessageAt: readDateTime(json['lastMessageAt']),
    createdAt: readDateTime(json['createdAt']),
  );

  final int id;
  final String title;
  final List<ContextChip> context;
  final String preview;
  final DateTime lastMessageAt;
  final DateTime createdAt;

  ChatSummary copyWith({String? title, List<ContextChip>? context, String? preview, DateTime? lastMessageAt}) => ChatSummary(
    id: id,
    title: title ?? this.title,
    context: context ?? this.context,
    preview: preview ?? this.preview,
    lastMessageAt: lastMessageAt ?? this.lastMessageAt,
    createdAt: createdAt,
  );

  Json toJson() => {
    'id': id,
    'title': title,
    'context': [for (final c in context) c.toJson()],
    'preview': preview,
    'lastMessageAt': writeDateTime(lastMessageAt),
    'createdAt': writeDateTime(createdAt),
  };
}

enum ChatRole {
  teacher('teacher'),
  folio('folio');

  const ChatRole(this.wire);

  final String wire;

  static ChatRole fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => folio);
}

enum ChatCardKind {
  questions('questions'),
  students('students'),
  plan('plan'),

  /// A change Folio proposed in a voice call, waiting for the teacher's approval.
  approval('approval'),

  /// A card kind this app version doesn't know; skip rendering it.
  unknown('');

  const ChatCardKind(this.wire);

  final String wire;

  static ChatCardKind fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => unknown);
}

class ChatCard {
  const ChatCard({required this.kind, this.items = const []});

  factory ChatCard.fromJson(Json json) => ChatCard(kind: ChatCardKind.fromWire(json['kind']), items: readJsonList(json['items']));

  final ChatCardKind kind;

  /// Free-form objects; their shape depends on [kind].
  final List<Json> items;

  Json toJson() => {'kind': kind.wire, 'items': items};
}

enum ApprovalStatus {
  pending('pending'),
  approved('approved'),
  rejected('rejected');

  const ApprovalStatus(this.wire);

  final String wire;

  static ApprovalStatus fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => pending);
}

/// The one item of an approval card: what Folio would do, in a sentence, and where it stands.
class ApprovalProposal {
  const ApprovalProposal({required this.actionId, this.action = '', this.readBack = '', this.status = ApprovalStatus.pending, this.error = ''});

  factory ApprovalProposal.fromJson(Json json) => ApprovalProposal(
    actionId: readString(json['actionId']),
    action: readString(json['action']),
    readBack: readString(json['readBack']),
    status: ApprovalStatus.fromWire(json['status']),
    error: readString(json['error']),
  );

  /// The proposal in an approval card, or null for any other card.
  static ApprovalProposal? of(ChatCard? card) => card?.kind == ChatCardKind.approval && card!.items.isNotEmpty ? ApprovalProposal.fromJson(card.items.first) : null;

  final String actionId;
  final String action;
  final String readBack;
  final ApprovalStatus status;

  /// Why approving didn't work last time (the card stays pending).
  final String error;
}

class ChatMessage {
  const ChatMessage({required this.id, required this.role, this.text = '', this.steps = const [], this.card, this.sources = const [], required this.createdAt});

  factory ChatMessage.fromJson(Json json) => ChatMessage(
    id: readInt(json['id']),
    role: ChatRole.fromWire(json['role']),
    text: readString(json['text']),
    steps: readStringList(json['steps']),
    card: readObjectOrNull(json['card'], ChatCard.fromJson),
    sources: readStringList(json['sources']),
    createdAt: readDateTime(json['createdAt']),
  );

  final int id;
  final ChatRole role;
  final String text;

  /// "How Folio did it".
  final List<String> steps;
  final ChatCard? card;
  final List<String> sources;
  final DateTime createdAt;

  Json toJson() => {'id': id, 'role': role.wire, 'text': text, 'steps': steps, 'card': card?.toJson(), 'sources': sources, 'createdAt': writeDateTime(createdAt)};
}

/// `GET /folio/chats/{chatId}`: messages oldest first.
class ChatThread {
  const ChatThread({required this.chat, this.messages = const []});

  factory ChatThread.fromJson(Json json) => ChatThread(chat: ChatSummary.fromJson(asJson(json['chat'])), messages: readList(json['messages'], ChatMessage.fromJson));

  final ChatSummary chat;
  final List<ChatMessage> messages;

  Json toJson() => {
    'chat': chat.toJson(),
    'messages': [for (final m in messages) m.toJson()],
  };
}

/// Result of sending a message. [reply] stays null until the Folio service is connected.
class SentMessage {
  const SentMessage({required this.message, this.reply});

  factory SentMessage.fromJson(Json json) => SentMessage(message: ChatMessage.fromJson(asJson(json['message'])), reply: readObjectOrNull(json['reply'], ChatMessage.fromJson));

  final ChatMessage message;
  final ChatMessage? reply;

  Json toJson() => {'message': message.toJson(), 'reply': reply?.toJson()};
}

enum DocumentStatus {
  uploaded('uploaded'),
  reading('reading'),
  ready('ready'),
  failed('failed');

  const DocumentStatus(this.wire);

  final String wire;

  static DocumentStatus fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => uploaded);
}

/// The contract's `Document`, renamed to avoid clashing with other `Document` types (pdf, web).
class FolioDocument {
  const FolioDocument({
    required this.id,
    required this.name,
    this.mimeType = '',
    this.sizeBytes = 0,
    this.pages = 0,
    this.status = DocumentStatus.uploaded,
    required this.createdAt,
  });

  factory FolioDocument.fromJson(Json json) => FolioDocument(
    id: readInt(json['id']),
    name: readString(json['name']),
    mimeType: readString(json['mimeType']),
    sizeBytes: readInt(json['sizeBytes']),
    pages: readInt(json['pages']),
    status: DocumentStatus.fromWire(json['status']),
    createdAt: readDateTime(json['createdAt']),
  );

  final int id;
  final String name;
  final String mimeType;
  final int sizeBytes;
  final int pages;
  final DocumentStatus status;
  final DateTime createdAt;

  Json toJson() => {'id': id, 'name': name, 'mimeType': mimeType, 'sizeBytes': sizeBytes, 'pages': pages, 'status': status.wire, 'createdAt': writeDateTime(createdAt)};
}
