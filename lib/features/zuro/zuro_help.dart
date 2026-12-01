// How the other screens ask Zuro for something: run one of its agents on facts the screen
// already shows (a read, a draft reply, suggested marks), or open a Zuro chat and ask there (a
// practice set, which Zuro builds in the background and delivers to that chat and the bell).

import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';

/// Zuro's answer to a request made in a chat it opened for it.
class ZuroAsk {
  const ZuroAsk({required this.chatId, required this.reply});

  final int chatId;
  final String reply;
}

/// Why Zuro couldn't help.
class ZuroFailure implements Exception {
  const ZuroFailure({required this.unavailable});

  /// No model could answer (the AI service is down or not set up), as opposed to another error.
  final bool unavailable;

  static ZuroFailure from(Object e) => e is ZuroFailure ? e : ZuroFailure(unavailable: e is ApiException && (e.statusCode == 503 || e.statusCode == 502));
}

class ZuroHelp {
  ZuroHelp({TarkloApi? api}) : _api = api ?? TarkloApi.instance;

  final TarkloApi _api;

  static ZuroHelp instance = ZuroHelp();

  /// Runs one of Zuro's screen agents. Any failure comes back as a [ZuroFailure].
  Future<Json> agent(String name, Json body) async {
    try {
      return await _api.zuro.runAgent(name, body);
    } catch (e) {
      throw ZuroFailure.from(e);
    }
  }

  /// Opens a Zuro chat with [context] attached, sends [message], and returns Zuro's reply once it
  /// is written. Slow work (a practice set) carries on in the background after this returns.
  Future<ZuroAsk> askInChat({required String message, required List<ContextChip> context, required String title}) async {
    final int chatId;
    try {
      chatId = (await _api.zuro.createChat(title: title, context: context)).id;
    } catch (e) {
      throw ZuroFailure.from(e);
    }
    final reply = StringBuffer();
    try {
      await for (final e in _api.zuro.streamMessage(chatId, text: message, context: context)) {
        switch (e) {
          case StreamToken(:final text):
            reply.write(text);
          case StreamDone(:final message):
            return ZuroAsk(chatId: chatId, reply: message.text.trim().isNotEmpty ? message.text.trim() : reply.toString().trim());
          case StreamError(:final code):
            throw ZuroFailure(unavailable: code == StreamError.aiUnavailable);
          default:
            break;
        }
      }
    } catch (e) {
      throw ZuroFailure.from(e);
    }
    return ZuroAsk(chatId: chatId, reply: reply.toString().trim());
  }
}
