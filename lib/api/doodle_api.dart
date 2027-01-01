import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/chat_stream.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/doodle.dart';
import 'package:tarklo/api/stream/sse_transport.dart';
import 'package:tarklo/repositories/api_client.dart';
import 'package:tarklo/repositories/api_exception.dart';

/// Doodle chats (student-only). Replies stream from the Doodle service through the server.
class DoodleApi {
  DoodleApi({Dio? dio, SseTransport? sse}) : _dio = dio ?? ApiClient.instance.dio, _sse = sse ?? SseTransport.forDio(dio ?? ApiClient.instance.dio);

  final Dio _dio;
  final SseTransport _sse;

  Future<List<DoodleChat>> listChats() => getJson(_dio, '/doodle/chats', parse: (data) => readList(data, DoodleChat.fromJson));

  /// [questionId] is an assignment question id.
  Future<DoodleChat> createChat({String? title, DoodleChatKind? kind, int? assignmentId, int? questionId}) => postJson(
    _dio,
    '/doodle/chats',
    body: {'title': ?title, 'kind': ?kind?.wire, 'assignmentId': ?assignmentId, 'questionId': ?questionId},
    parse: (data) => DoodleChat.fromJson(asJson(data)),
  );

  Future<DoodleThread> getChat(int chatId) => getJson(_dio, '/doodle/chats/$chatId', parse: (data) => DoodleThread.fromJson(asJson(data)));

  Future<DoodleSent> sendMessage(int chatId, String text) => postJson(_dio, '/doodle/chats/$chatId/messages', body: {'text': text}, parse: (data) => DoodleSent.fromJson(asJson(data)));

  /// Sends a message and streams Doodle's reply (see `FolioApi.streamMessage`). Doodle's text only
  /// starts once its answer-leak check has passed. Falls back to [sendMessage] on an older server.
  Stream<ChatStreamEvent<DoodleMessage>> streamMessage(int chatId, String text) async* {
    try {
      // `await for`, not `yield*`: only this way does an error status reach the catch below.
      await for (final event in typedChatStream(_sse.post('/doodle/chats/$chatId/messages/stream', {'text': text}), DoodleMessage.fromJson)) {
        yield event;
      }
    } on SseHttpException catch (e) {
      if (!isMissingRoute(e.statusCode)) throw ApiException(e.message.isEmpty ? requestFailedMessage : e.message, statusCode: e.statusCode);
      yield* fallbackChatStream(sendMessage(chatId, text).then((s) => (s.message, s.reply)));
    }
  }

  Future<void> deleteChat(int chatId) => deleteJson(_dio, '/doodle/chats/$chatId');
}
