import 'dart:typed_data';

import 'pcm_player_stub.dart' if (dart.library.js_interop) 'pcm_player_web.dart' as platform;

/// Plays Folio's streamed voice (PCM16 mono at 24 kHz) gaplessly and can stop at once.
abstract class PcmPlayer {
  /// False where this build can't play streamed PCM yet (voice then says it works in Chrome).
  bool get supported;

  /// Call from the mic tap: browsers only start audio from a user gesture.
  void prepare();

  /// Queues a chunk right after what is already queued.
  void add(Uint8List pcm16);

  /// Still has audio playing or queued.
  bool get playing;

  /// Drops everything queued and stops now (the teacher barged in).
  void stop();

  Future<void> dispose();
}

PcmPlayer createPcmPlayer() => platform.createPcmPlayer();
