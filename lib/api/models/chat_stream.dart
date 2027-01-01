import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/folio.dart';
import 'package:tarklo/api/stream/sse.dart';

/// One event of a streamed Folio or Doodle reply (docs/streaming.md in tarklo-ai-service).
/// [M] is the saved message type: [ChatMessage] for Folio, `DoodleMessage` for Doodle.
sealed class ChatStreamEvent<M> {
  const ChatStreamEvent();
}

/// The user's message as the server saved it. Comes first.
class StreamMessage<M> extends ChatStreamEvent<M> {
  const StreamMessage(this.message);

  final M message;
}

/// The next chunk of the reply text.
class StreamToken<M> extends ChatStreamEvent<M> {
  const StreamToken(this.text);

  final String text;
}

/// One thing the agent did ("Searched the Physics bank").
class StreamStep<M> extends ChatStreamEvent<M> {
  const StreamStep(this.text);

  final String text;
}

/// The result card.
class StreamCard<M> extends ChatStreamEvent<M> {
  const StreamCard(this.card);

  final ChatCard card;
}

/// A change waiting for the teacher's yes. Confirming means sending "yes" as the next message.
class StreamNeedsConfirmation<M> extends ChatStreamEvent<M> {
  const StreamNeedsConfirmation({required this.actionId, required this.readBack});

  final String actionId;
  final String readBack;
}

/// Doodle suggests the student sends this to their teacher.
class StreamEscalation<M> extends ChatStreamEvent<M> {
  const StreamEscalation(this.summary);

  final String summary;
}

/// The reply is complete; [message] is the saved reply.
class StreamDone<M> extends ChatStreamEvent<M> {
  const StreamDone(this.message);

  final M message;
}

/// The reply failed. [code] is `ai_unavailable` (the AI can't answer: show the not-connected
/// notice) or `internal`. Nothing follows it.
class StreamError<M> extends ChatStreamEvent<M> {
  const StreamError({required this.code, this.message = ''});

  static const aiUnavailable = 'ai_unavailable';

  final String code;
  final String message;

  bool get unavailable => code == aiUnavailable;
}

/// Maps a raw event to a typed one; unknown event names give null (newer servers may add some).
ChatStreamEvent<M>? chatStreamEvent<M>(SseEvent e, M Function(Json json) parse) {
  final d = e.json;
  return switch (e.event) {
    'message' => StreamMessage<M>(parse(d)),
    'token' => StreamToken<M>(readString(d['text'])),
    'step' => StreamStep<M>(readString(d['text'])),
    'card' => StreamCard<M>(ChatCard.fromJson(d)),
    'needs_confirmation' => StreamNeedsConfirmation<M>(actionId: readString(d['actionId']), readBack: readString(d['readBack'])),
    'escalation' => StreamEscalation<M>(readString(d['summary'])),
    'done' => StreamDone<M>(parse(d)),
    'error' => StreamError<M>(code: readString(d['code']).isEmpty ? 'internal' : readString(d['code']), message: readString(d['message'])),
    _ => null,
  };
}

/// Typed events from raw ones.
Stream<ChatStreamEvent<M>> typedChatStream<M>(Stream<SseEvent> raw, M Function(Json json) parse) async* {
  await for (final e in raw) {
    final typed = chatStreamEvent(e, parse);
    if (typed != null) yield typed;
  }
}

/// For a server without the stream route: the stored message, then the stored reply or, as
/// the JSON endpoint answers `reply: null` until the AI is connected, `ai_unavailable`.
Stream<ChatStreamEvent<M>> fallbackChatStream<M>(Future<(M, M?)> send) async* {
  final (message, reply) = await send;
  yield StreamMessage<M>(message);
  if (reply == null) {
    yield StreamError<M>(code: StreamError.aiUnavailable);
  } else {
    yield StreamDone<M>(reply);
  }
}

/// Status codes that mean "this server has no stream route": fall back to the JSON endpoint.
bool isMissingRoute(int status) => status == 404 || status == 405 || status == 501;
