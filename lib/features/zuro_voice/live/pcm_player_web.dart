import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

import 'pcm.dart';
import 'pcm_player.dart';

PcmPlayer createPcmPlayer() => WebPcmPlayer();

/// Web Audio: an AudioContext at 24 kHz (no resampling), each chunk an AudioBufferSourceNode
/// scheduled at the end of the previous one so there are no gaps or clicks between chunks.
class WebPcmPlayer implements PcmPlayer {
  web.AudioContext? _ctx;
  double _next = 0;
  final PcmCarry _carry = PcmCarry();
  final List<web.AudioBufferSourceNode> _sources = [];

  web.AudioContext get _context => _ctx ??= web.AudioContext(web.AudioContextOptions(sampleRate: speakerSampleRate.toDouble()));

  @override
  bool get supported => true;

  @override
  bool get playing {
    final ctx = _ctx;
    return ctx != null && _next > ctx.currentTime;
  }

  @override
  void prepare() {
    final ctx = _context;
    if (ctx.state == 'suspended') ctx.resume();
  }

  @override
  void add(Uint8List pcm16) {
    final samples = pcm16ToFloat32(pcm16, _carry);
    if (samples.isEmpty) return;
    final ctx = _context;
    if (ctx.state == 'suspended') ctx.resume();
    final buffer = ctx.createBuffer(1, samples.length, speakerSampleRate.toDouble());
    buffer.copyToChannel(samples.toJS, 0);
    final source = ctx.createBufferSource()
      ..buffer = buffer
      ..connect(ctx.destination);
    // A little lead time on the first chunk so a late second chunk doesn't leave a gap.
    final start = _next < ctx.currentTime ? ctx.currentTime + .05 : _next;
    source.start(start);
    _next = start + buffer.duration;
    _sources.add(source);
    source.onended = ((web.Event _) => _sources.remove(source)).toJS;
  }

  @override
  void stop() {
    for (final s in [..._sources]) {
      try {
        s.stop();
      } catch (_) {
        // Already ended.
      }
    }
    _sources.clear();
    _carry.byte = null;
    _next = 0;
  }

  @override
  Future<void> dispose() async {
    stop();
    final ctx = _ctx;
    _ctx = null;
    if (ctx != null) await ctx.close().toDart;
  }
}
