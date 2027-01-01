import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/chat_stream.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/folio.dart';
import 'package:tarklo/api/stream/sse_transport.dart';
import 'package:tarklo/repositories/api_client.dart';
import 'package:tarklo/repositories/api_exception.dart';

/// Folio chats and documents (teacher-only). Replies stream from the Folio service through the server.
class FolioApi {
  FolioApi({Dio? dio, SseTransport? sse}) : _dio = dio ?? ApiClient.instance.dio, _sse = sse ?? SseTransport.forDio(dio ?? ApiClient.instance.dio);

  final Dio _dio;
  final SseTransport _sse;

  /// Latest message first. [q] matches the title or message text.
  Future<List<ChatSummary>> listChats({String? q}) => getJson(_dio, '/folio/chats', query: {'q': q}, parse: (data) => readList(data, ChatSummary.fromJson));

  /// Title defaults to "New chat".
  Future<ChatSummary> createChat({String? title, List<ContextChip>? context}) => postJson(_dio, '/folio/chats', body: _chatBody(title, context), parse: _chatSummary);

  Future<ChatThread> getChat(int chatId) => getJson(_dio, '/folio/chats/$chatId', parse: (data) => ChatThread.fromJson(asJson(data)));

  Future<ChatSummary> updateChat(int chatId, {String? title, List<ContextChip>? context}) =>
      putJson(_dio, '/folio/chats/$chatId', body: _chatBody(title, context), parse: _chatSummary);

  Future<void> deleteChat(int chatId) => deleteJson(_dio, '/folio/chats/$chatId');

  /// The first message also titles a chat still called "New chat".
  Future<SentMessage> sendMessage(int chatId, {required String text, List<ContextChip>? context}) => postJson(
    _dio,
    '/folio/chats/$chatId/messages',
    body: {
      'text': text,
      if (context != null) 'context': [for (final c in context) c.toJson()],
    },
    parse: (data) => SentMessage.fromJson(asJson(data)),
  );

  /// Sends a message and streams Folio's reply as it is written: the saved message, tokens, steps,
  /// the card, then the saved reply (or an error). Cancelling the subscription stops the request.
  /// A server without the stream route falls back to [sendMessage].
  Stream<ChatStreamEvent<ChatMessage>> streamMessage(int chatId, {required String text, List<ContextChip>? context}) async* {
    final body = {
      'text': text,
      if (context != null) 'context': [for (final c in context) c.toJson()],
    };
    try {
      // `await for`, not `yield*`: only this way does an error status reach the catch below.
      await for (final event in typedChatStream(_sse.post('/folio/chats/$chatId/messages/stream', body), ChatMessage.fromJson)) {
        yield event;
      }
    } on SseHttpException catch (e) {
      if (!isMissingRoute(e.statusCode)) throw ApiException(e.message.isEmpty ? requestFailedMessage : e.message, statusCode: e.statusCode);
      yield* fallbackChatStream(sendMessage(chatId, text: text, context: context).then((s) => (s.message, s.reply)));
    }
  }

  /// Approves or rejects a change Folio proposed in a voice call. Approving carries it out; the
  /// answer is the card's message with its new status, and Folio's "Done" reply (null on reject).
  Future<(ChatMessage, ChatMessage?)> decideApproval(int chatId, String actionId, {required bool approve}) => postJson(
    _dio,
    '/folio/chats/$chatId/approvals/${Uri.encodeComponent(actionId)}',
    body: {'approve': approve},
    parse: (data) {
      final j = asJson(data);
      return (ChatMessage.fromJson(asJson(j['message'])), readObjectOrNull(j['reply'], ChatMessage.fromJson));
    },
  );

  /// Runs one of Folio's screen agents (`report_narrator`, `notes`) on [body] and returns its
  /// answer. A 503 means Folio can't answer right now.
  Future<Json> runAgent(String name, Json body) => postJson(_dio, '/folio/agents/$name', body: body, parse: asJson);

  Future<List<FolioDocument>> listDocuments() => getJson(_dio, '/folio/documents', parse: (data) => readList(data, FolioDocument.fromJson));

  /// Stores metadata only; file upload lands with the Folio service.
  Future<FolioDocument> createDocument({required String name, required String mimeType, required int sizeBytes, int? pages}) =>
      postJson(_dio, '/folio/documents', body: {'name': name, 'mimeType': mimeType, 'sizeBytes': sizeBytes, 'pages': ?pages}, parse: (data) => FolioDocument.fromJson(asJson(data)));

  Future<void> deleteDocument(int documentId) => deleteJson(_dio, '/folio/documents/$documentId');

  static Map<String, dynamic> _chatBody(String? title, List<ContextChip>? context) => {
    'title': ?title,
    if (context != null) 'context': [for (final c in context) c.toJson()],
  };

  static ChatSummary _chatSummary(dynamic data) => ChatSummary.fromJson(asJson(data));
}
