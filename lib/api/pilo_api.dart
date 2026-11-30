import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/chat_stream.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/pilo.dart';
import 'package:tarklo/api/stream/sse_transport.dart';
import 'package:tarklo/repositories/api_client.dart';
import 'package:tarklo/repositories/api_exception.dart';

/// Pilo chats (student-only). Replies stream from the Pilo service through the server.
class PiloApi {
  PiloApi({Dio? dio, SseTransport? sse}) : _dio = dio ?? ApiClient.instance.dio, _sse = sse ?? SseTransport.forDio(dio ?? ApiClient.instance.dio);

  final Dio _dio;
  final SseTransport _sse;

  Future<List<PiloChat>> listChats() => getJson(_dio, '/pilo/chats', parse: (data) => readList(data, PiloChat.fromJson));

  /// [questionId] is an assignment question id.
  Future<PiloChat> createChat({String? title, PiloChatKind? kind, int? assignmentId, int? questionId}) => postJson(
    _dio,
    '/pilo/chats',
    body: {'title': ?title, 'kind': ?kind?.wire, 'assignmentId': ?assignmentId, 'questionId': ?questionId},
    parse: (data) => PiloChat.fromJson(asJson(data)),
  );

  Future<PiloThread> getChat(int chatId) => getJson(_dio, '/pilo/chats/$chatId', parse: (data) => PiloThread.fromJson(asJson(data)));

  Future<PiloSent> sendMessage(int chatId, String text) => postJson(_dio, '/pilo/chats/$chatId/messages', body: {'text': text}, parse: (data) => PiloSent.fromJson(asJson(data)));

  /// Sends a message and streams Pilo's reply (see `ZuroApi.streamMessage`). Pilo's text only
  /// starts once its answer-leak check has passed. Falls back to [sendMessage] on an older server.
  Stream<ChatStreamEvent<PiloMessage>> streamMessage(int chatId, String text) async* {
    try {
      // `await for`, not `yield*`: only this way does an error status reach the catch below.
      await for (final event in typedChatStream(_sse.post('/pilo/chats/$chatId/messages/stream', {'text': text}), PiloMessage.fromJson)) {
        yield event;
      }
    } on SseHttpException catch (e) {
      if (!isMissingRoute(e.statusCode)) throw ApiException(e.message.isEmpty ? requestFailedMessage : e.message, statusCode: e.statusCode);
      yield* fallbackChatStream(sendMessage(chatId, text).then((s) => (s.message, s.reply)));
    }
  }

  Future<void> deleteChat(int chatId) => deleteJson(_dio, '/pilo/chats/$chatId');
}
