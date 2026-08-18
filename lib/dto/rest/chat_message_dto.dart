import '../../models/chat_message.dart';
import 'json_helpers.dart';

class ChatMessageDto {
  ChatMessageDto._();

  static ChatMessage fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['id'],
      message: json['message'],
      data: json['data'] != null ? asJsonMap(json['data']) : null,
      agentName: json['agentName'] ?? 'user',
      createdAt: parseDateTime(json['createdAt']),
      updatedAt: parseDateTime(json['updatedAt']),
    );
  }

  static Map<String, dynamic> toJson(ChatMessage message) {
    return {
      'id': message.id,
      'message': message.message,
      'data': message.data,
      'agentName': message.agentName,
      'createdAt': message.createdAt?.toIso8601String(),
      'updatedAt': message.updatedAt?.toIso8601String(),
    };
  }
}
