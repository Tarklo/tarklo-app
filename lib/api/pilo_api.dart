import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/pilo.dart';
import 'package:tarklo/repositories/api_client.dart';

/// Pilo chat storage (student-only). Replies stay null until the Pilo service is connected.
class PiloApi {
  PiloApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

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

  Future<void> deleteChat(int chatId) => deleteJson(_dio, '/pilo/chats/$chatId');
}
