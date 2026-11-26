import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/zuro.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Zuro chat and document storage (teacher-only). Replies stay null until the Zuro service is connected.
class ZuroApi {
  ZuroApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  /// Latest message first. [q] matches the title or message text.
  Future<List<ChatSummary>> listChats({String? q}) => getJson(_dio, '/zuro/chats', query: {'q': q}, parse: (data) => readList(data, ChatSummary.fromJson));

  /// Title defaults to "New chat".
  Future<ChatSummary> createChat({String? title, List<ContextChip>? context}) => postJson(_dio, '/zuro/chats', body: _chatBody(title, context), parse: _chatSummary);

  Future<ChatThread> getChat(int chatId) => getJson(_dio, '/zuro/chats/$chatId', parse: (data) => ChatThread.fromJson(asJson(data)));

  Future<ChatSummary> updateChat(int chatId, {String? title, List<ContextChip>? context}) =>
      putJson(_dio, '/zuro/chats/$chatId', body: _chatBody(title, context), parse: _chatSummary);

  Future<void> deleteChat(int chatId) => deleteJson(_dio, '/zuro/chats/$chatId');

  /// The first message also titles a chat still called "New chat".
  Future<SentMessage> sendMessage(int chatId, {required String text, List<ContextChip>? context}) => postJson(
    _dio,
    '/zuro/chats/$chatId/messages',
    body: {
      'text': text,
      if (context != null) 'context': [for (final c in context) c.toJson()],
    },
    parse: (data) => SentMessage.fromJson(asJson(data)),
  );

  Future<List<ZuroDocument>> listDocuments() => getJson(_dio, '/zuro/documents', parse: (data) => readList(data, ZuroDocument.fromJson));

  /// Stores metadata only; file upload lands with the Zuro service.
  Future<ZuroDocument> createDocument({required String name, required String mimeType, required int sizeBytes, int? pages}) =>
      postJson(_dio, '/zuro/documents', body: {'name': name, 'mimeType': mimeType, 'sizeBytes': sizeBytes, 'pages': ?pages}, parse: (data) => ZuroDocument.fromJson(asJson(data)));

  Future<void> deleteDocument(int documentId) => deleteJson(_dio, '/zuro/documents/$documentId');

  static Map<String, dynamic> _chatBody(String? title, List<ContextChip>? context) => {
    'title': ?title,
    if (context != null) 'context': [for (final c in context) c.toJson()],
  };

  static ChatSummary _chatSummary(dynamic data) => ChatSummary.fromJson(asJson(data));
}
