import 'dart:typed_data';

import 'pcm_player.dart';

PcmPlayer createPcmPlayer() => UnsupportedPcmPlayer();

/// Android and desktop: no streamed-PCM player yet, so voice says it works in Chrome for now.
class UnsupportedPcmPlayer implements PcmPlayer {
  @override
  bool get supported => false;

  @override
  bool get playing => false;

  @override
  void prepare() {}

  @override
  void add(Uint8List pcm16) {}

  @override
  void stop() {}

  @override
  Future<void> dispose() async {}
}
