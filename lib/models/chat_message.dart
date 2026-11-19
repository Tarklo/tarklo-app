class ChatMessage {
  String id;
  String message;
  Map<String, dynamic>? data;
  String agentName;
  DateTime? createdAt;
  DateTime? updatedAt;

  ChatMessage({
    required this.id,
    required this.message,
    this.data,
    required this.agentName,
    this.createdAt,
    this.updatedAt,
  });
}
