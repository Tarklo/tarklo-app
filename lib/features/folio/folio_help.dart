// How the other screens ask Folio for something: run one of its agents on facts the screen
// already shows (a read, a draft reply, suggested marks), or open a Folio chat and ask there (a
// practice set, which Folio builds in the background and delivers to that chat and the bell).

import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';

/// Folio's answer to a request made in a chat it opened for it.
class FolioAsk {
  const FolioAsk({required this.chatId, required this.reply});

  final int chatId;
  final String reply;
}

/// Why Folio couldn't help.
class FolioFailure implements Exception {
  const FolioFailure({required this.unavailable});

  /// No model could answer (the AI service is down or not set up), as opposed to another error.
  final bool unavailable;

  static FolioFailure from(Object e) => e is FolioFailure ? e : FolioFailure(unavailable: e is ApiException && (e.statusCode == 503 || e.statusCode == 502));
}

class FolioHelp {
  FolioHelp({TarkloApi? api}) : _api = api ?? TarkloApi.instance;

  final TarkloApi _api;

  static FolioHelp instance = FolioHelp();

  /// Runs one of Folio's screen agents. Any failure comes back as a [FolioFailure].
  Future<Json> agent(String name, Json body) async {
    try {
      return await _api.folio.runAgent(name, body);
    } catch (e) {
      throw FolioFailure.from(e);
    }
  }

  /// Opens a Folio chat with [context] attached, sends [message], and returns Folio's reply once it
  /// is written. Slow work (a practice set) carries on in the background after this returns.
  Future<FolioAsk> askInChat({required String message, required List<ContextChip> context, required String title}) async {
    final int chatId;
    try {
      chatId = (await _api.folio.createChat(title: title, context: context)).id;
    } catch (e) {
      throw FolioFailure.from(e);
    }
    final reply = StringBuffer();
    try {
      await for (final e in _api.folio.streamMessage(chatId, text: message, context: context)) {
        switch (e) {
          case StreamToken(:final text):
            reply.write(text);
          case StreamDone(:final message):
            return FolioAsk(chatId: chatId, reply: message.text.trim().isNotEmpty ? message.text.trim() : reply.toString().trim());
          case StreamError(:final code):
            throw FolioFailure(unavailable: code == StreamError.aiUnavailable);
          default:
            break;
        }
      }
    } catch (e) {
      throw FolioFailure.from(e);
    }
    return FolioAsk(chatId: chatId, reply: reply.toString().trim());
  }
}
