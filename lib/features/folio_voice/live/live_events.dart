import 'dart:convert';
import 'dart:typed_data';

import 'package:tarklo/api/api.dart';

/// What the live voice socket sends back (tarklo-ai-service docs/streaming.md, "Live voice").
sealed class LiveEvent {
  const LiveEvent();
}

/// Folio's voice: PCM16 at 24 kHz.
class LiveAudio extends LiveEvent {
  const LiveAudio(this.pcm);

  final Uint8List pcm;
}

/// What the teacher said ([you]) or what Folio is saying. [isFinal] closes the line.
class LiveTranscript extends LiveEvent {
  const LiveTranscript({required this.you, required this.text, required this.isFinal});

  final bool you;
  final String text;
  final bool isFinal;
}

class LiveStep extends LiveEvent {
  const LiveStep(this.text);

  final String text;
}

/// A slow tool has started (a practice set, a specialist agent): Folio goes quiet until it returns.
class LiveWorking extends LiveEvent {
  const LiveWorking(this.tool);

  final String tool;
}

class LiveCard extends LiveEvent {
  const LiveCard(this.card);

  final ChatCard card;
}

/// A change waiting for the teacher's yes.
class LiveConfirm extends LiveEvent {
  const LiveConfirm({required this.actionId, required this.readBack});

  final String actionId;
  final String readBack;
}

/// A change Folio prepared in the call; nothing is changed until the teacher approves it in the
/// chat after the call (the server saves it there as an approval card).
class LiveProposal extends LiveEvent {
  const LiveProposal({required this.actionId, required this.readBack});

  final String actionId;
  final String readBack;
}

/// The teacher spoke over Folio: stop playback now.
class LiveInterrupted extends LiveEvent {
  const LiveInterrupted();
}

/// Folio finished its turn.
class LiveTurnComplete extends LiveEvent {
  const LiveTurnComplete();
}

class LiveError extends LiveEvent {
  const LiveError({required this.code, this.message = ''});

  final String code;
  final String message;

  bool get unavailable => code == StreamError.aiUnavailable;
}

/// Maps one socket frame (bytes or a JSON text frame) to an event; unknown frames give null.
LiveEvent? liveEventFrom(Object? frame) {
  if (frame is Uint8List) return LiveAudio(frame);
  if (frame is List<int>) return LiveAudio(Uint8List.fromList(frame));
  if (frame is! String) return null;
  final Object? decoded;
  try {
    decoded = jsonDecode(frame);
  } on FormatException {
    return null;
  }
  if (decoded is! Map) return null;
  final d = Map<String, dynamic>.from(decoded);
  String text(String k) => d[k]?.toString() ?? '';
  return switch (d['type']) {
    'transcript_in' => LiveTranscript(you: true, text: text('text'), isFinal: d['final'] == true),
    'transcript_out' => LiveTranscript(you: false, text: text('text'), isFinal: d['final'] == true),
    'step' => LiveStep(text('text')),
    'working' => LiveWorking(text('tool')),
    'card' => LiveCard(ChatCard.fromJson(d)),
    'needs_confirmation' => LiveConfirm(actionId: text('actionId'), readBack: text('readBack')),
    'proposal' => LiveProposal(actionId: text('actionId'), readBack: text('readBack')),
    'interrupted' => const LiveInterrupted(),
    'turn_complete' => const LiveTurnComplete(),
    'error' => LiveError(code: text('code').isEmpty ? 'internal' : text('code'), message: text('message')),
    _ => null,
  };
}
