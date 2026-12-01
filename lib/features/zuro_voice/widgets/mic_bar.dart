import 'dart:math' as math;

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/voice_cubit.dart';

/// The big mic between two waveforms. The bars breathe; they never show made-up levels. They
/// turn mint while Zuro listens and marigold while it speaks; with reduced motion they stay still.
class MicBar extends StatelessWidget {
  const MicBar({super.key, required this.onMic, this.phase = VoicePhase.idle});

  final VoidCallback onMic;
  final VoicePhase phase;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final color = switch (phase) {
      VoicePhase.listening => tk.mintInk,
      VoicePhase.speaking => tk.marigold,
      _ => null,
    };
    return Row(
      children: [
        Expanded(child: IdleWave(mirror: true, color: color)),
        const SizedBox(width: 18),
        BigMic(onTap: onMic, phase: phase),
        const SizedBox(width: 18),
        Expanded(child: IdleWave(color: color)),
      ],
    );
  }
}

class BigMic extends StatelessWidget {
  const BigMic({super.key, required this.onTap, this.phase = VoicePhase.idle});

  final VoidCallback onTap;
  final VoicePhase phase;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final on = phase == VoicePhase.listening || phase == VoicePhase.speaking;
    final connecting = phase == VoicePhase.connecting;
    final l = context.t.zuroVoice.mic;
    return Tooltip(
      message: on ? l.tipEnd : l.tipTalk,
      waitDuration: const Duration(milliseconds: 600),
      child: TkPressable(
        onTap: connecting ? null : onTap,
        semanticLabel: on ? l.labelEnd : l.labelTalk,
        pressScale: .94,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: s.hovered ? tk.ink.withValues(alpha: .88) : tk.ink,
            shape: BoxShape.circle,
            boxShadow: s.hovered ? [BoxShadow(color: tk.ink.withValues(alpha: .22), blurRadius: 18, offset: const Offset(0, 6))] : null,
          ),
          child: connecting
              ? Padding(
                  padding: const EdgeInsets.all(24),
                  child: CircularProgressIndicator(strokeWidth: 2.5, color: tk.paper),
                )
              : Icon(on ? LucideIcons.square : LucideIcons.mic, size: on ? 24 : 28, color: tk.paper),
        ),
      ),
    );
  }
}

/// 22 rule-strong bars that rise and fall slowly at rest, tallest near the mic.
class IdleWave extends StatefulWidget {
  const IdleWave({super.key, this.mirror = false, this.bars = 22, this.color});

  /// Bars grow towards the right (the left-hand wave, beside the mic).
  final bool mirror;
  final int bars;

  /// Defaults to rule-strong (at rest).
  final Color? color;

  @override
  State<IdleWave> createState() => _IdleWaveState();
}

class _IdleWaveState extends State<IdleWave> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2600));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (TkMotion.reduced(context)) {
      _c.stop();
      _c.value = 0;
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.color ?? context.tk.ruleStrong;
    return SizedBox(
      height: 48,
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => CustomPaint(
            painter: _WavePainter(t: _c.value, bars: widget.bars, mirror: widget.mirror, color: color),
          ),
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  _WavePainter({required this.t, required this.bars, required this.mirror, required this.color});

  final double t;
  final int bars;
  final bool mirror;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const w = 4.0, gap = 3.0;
    final count = math.min(bars, ((size.width + gap) / (w + gap)).floor());
    if (count <= 0) return;
    final paint = Paint()..color = color;
    final total = count * w + (count - 1) * gap;
    final start = mirror ? size.width - total : 0.0;
    for (var i = 0; i < count; i++) {
      // Distance from the mic: 0 next to it, 1 at the far end.
      final far = mirror ? (count - 1 - i) / count : i / count;
      final wave = (math.sin(t * 2 * math.pi - far * 5) + 1) / 2;
      final h = 6 + 6 * wave * (1 - far * .6);
      final x = start + i * (w + gap);
      final r = RRect.fromRectAndRadius(Rect.fromLTWH(x, (size.height - h) / 2, w, h), const Radius.circular(2));
      canvas.drawRRect(r, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WavePainter old) => old.t != t || old.color != color || old.bars != bars || old.mirror != mirror;
}
