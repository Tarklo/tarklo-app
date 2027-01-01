// Folio (the teacher's AI) and its marks: the four-point spark, the mascot with the shared
// five-state machine, and the honest "not connected yet" line for AI-only features.
//
// Marigold belongs to the AIs only. Folio never appears on student screens.

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../i18n/app_locale.dart';
import '../theme/tarklo_theme.dart';
import 'tk_motion.dart';

/// Tarklo's own four-point spark (not Lucide's `sparkles`). Reserved for Folio and Doodle.
class TkSpark extends StatelessWidget {
  const TkSpark({super.key, this.size = 16, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size.square(size), painter: _SparkPainter(color ?? context.tk.marigold));
  }
}

class _SparkPainter extends CustomPainter {
  _SparkPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // M12 2.5l2.3 6.2 6.2 2.3-6.2 2.3L12 19.5l-2.3-6.2L3.5 11l6.2-2.3z on a 24 grid.
    final s = size.width / 24;
    final p = Path()
      ..moveTo(12 * s, 2.5 * s)
      ..lineTo(14.3 * s, 8.7 * s)
      ..lineTo(20.5 * s, 11 * s)
      ..lineTo(14.3 * s, 13.3 * s)
      ..lineTo(12 * s, 19.5 * s)
      ..lineTo(9.7 * s, 13.3 * s)
      ..lineTo(3.5 * s, 11 * s)
      ..lineTo(9.7 * s, 8.7 * s)
      ..close();
    canvas.drawPath(p, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _SparkPainter old) => old.color != color;
}

enum TkSparkStyle {
  /// Marigold spark on an on-marigold disc — inside the Folio block.
  onBlock,

  /// On-marigold spark on a marigold disc — beside Folio's lines elsewhere.
  folio,
}

/// The spark on a disc.
class TkSparkDisc extends StatelessWidget {
  const TkSparkDisc({super.key, this.size = 24, this.style = TkSparkStyle.folio});

  final double size;
  final TkSparkStyle style;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final (bg, fg) = style == TkSparkStyle.onBlock ? (tk.onMarigold, tk.marigold) : (tk.marigold, tk.onMarigold);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: TkSpark(size: size * .62, color: fg),
    );
  }
}

/// The five states both AIs share (brand book, "Mascot states and motion").
enum MascotState {
  /// Idle and free.
  ready,

  /// Needs an answer, choice or approval from the person.
  waiting,

  /// Reading and thinking, nothing visible yet.
  processing,

  /// Output is arriving.
  working,

  /// Finished. One shot: the caller returns to [ready] after about 1.6s.
  done,
}

/// Folio, acting out a [MascotState] with the static SVGs: a 220ms squash-and-blink hand-off
/// on every change, then a loop that starts from the neutral pose. Reduced motion: no loops
/// and no squash, only a 200ms cross-fade.
class FolioMascot extends StatelessWidget {
  const FolioMascot({super.key, this.state = MascotState.ready, this.size = 56, this.disc = false});

  final MascotState state;
  final double size;

  /// Sits on a folio-soft disc (avatars, and wherever it stands on a solid Folio block).
  final bool disc;

  @override
  Widget build(BuildContext context) => _Mascot(
    state: state,
    size: size,
    label: 'Folio', // i18n-ignore
    disc: disc ? context.tk.folioSoft : null,
    asset: (s, evening) => TkMascots.folio(switch (s) {
      MascotState.ready || MascotState.waiting => FolioMood.ready,
      MascotState.processing || MascotState.working => FolioMood.working,
      MascotState.done => FolioMood.done,
    }, evening: evening),
    loop: const {
      MascotState.ready: Duration(milliseconds: 2800),
      MascotState.waiting: Duration(milliseconds: 3200),
      MascotState.processing: Duration(milliseconds: 1600),
      MascotState.working: Duration(milliseconds: 360),
    },
  );
}

/// Doodle, the student's AI, with the same five states: bobs and waves when ready, tilts while
/// waiting or thinking, bounces while working (at most 6s, then it slows to the thinking pace),
/// hops once when done. Doodle stays on marigold-soft; never show `done` for a wrong answer.
class DoodleMascot extends StatelessWidget {
  const DoodleMascot({super.key, this.state = MascotState.ready, this.size = 56, this.disc = false});

  final MascotState state;
  final double size;

  /// Sits on a marigold-soft disc (chat avatars).
  final bool disc;

  @override
  Widget build(BuildContext context) => _Mascot(
    state: state,
    size: size,
    label: 'Doodle', // i18n-ignore
    disc: disc ? context.tk.marigoldSoft : null,
    workingLimit: const Duration(seconds: 6),
    asset: (s, evening) => TkMascots.doodle(switch (s) {
      MascotState.ready || MascotState.waiting => DoodleMood.hello,
      MascotState.processing || MascotState.working => DoodleMood.thinking,
      MascotState.done => DoodleMood.proud,
    }, evening: evening),
    loop: const {
      MascotState.ready: Duration(milliseconds: 2600),
      MascotState.waiting: Duration(milliseconds: 3200),
      MascotState.processing: Duration(milliseconds: 1600),
      MascotState.working: Duration(milliseconds: 500),
    },
  );
}

class _Mascot extends StatefulWidget {
  const _Mascot({required this.state, required this.size, required this.label, required this.asset, required this.loop, this.disc, this.workingLimit});

  final MascotState state;
  final double size;
  final String label;
  final String Function(MascotState state, bool evening) asset;
  final Map<MascotState, Duration> loop;
  final Color? disc;

  /// After this long in `working`, the loop slows to the `processing` pace.
  final Duration? workingLimit;

  @override
  State<_Mascot> createState() => _MascotState();
}

class _MascotState extends State<_Mascot> with TickerProviderStateMixin {
  late final AnimationController _loop = AnimationController(vsync: this);
  late final AnimationController _handoff = AnimationController(vsync: this, duration: const Duration(milliseconds: 220));
  Timer? _slowDown;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _startLoop();
  }

  @override
  void didUpdateWidget(covariant _Mascot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.state != widget.state) {
      if (!TkMotion.reduced(context)) _handoff.forward(from: 0);
      _startLoop();
    }
  }

  void _startLoop() {
    _slowDown?.cancel();
    _loop.stop();
    final d = widget.loop[widget.state];
    if (TkMotion.reduced(context) || d == null) {
      _loop.value = 0;
      return;
    }
    _loop.duration = d;
    _loop.repeat();
    final limit = widget.workingLimit;
    if (widget.state == MascotState.working && limit != null) {
      _slowDown = Timer(limit, () {
        if (!mounted) return;
        _loop.duration = widget.loop[MascotState.processing] ?? d;
        _loop.repeat();
      });
    }
  }

  @override
  void dispose() {
    _slowDown?.cancel();
    _loop.dispose();
    _handoff.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final evening = Theme.of(context).brightness == Brightness.dark;
    final asset = widget.asset(widget.state, evening);
    final size = widget.size;
    final img = AnimatedSwitcher(
      duration: TkMotion.of(context, const Duration(milliseconds: 200)),
      child: SvgPicture.asset(asset, key: ValueKey(asset), width: size, height: size, semanticsLabel: widget.label),
    );
    final animated = AnimatedBuilder(
      animation: Listenable.merge([_loop, _handoff]),
      builder: (context, child) {
        final t = _loop.value * 2 * math.pi;
        final (dx, dy, rot) = switch (widget.state) {
          MascotState.ready => (0.0, math.sin(t) * size * .04, 0.0),
          MascotState.waiting => (0.0, 0.0, math.sin(t) * .05),
          MascotState.processing => (0.0, math.sin(t) * size * .05, math.sin(t / 2) * .03),
          MascotState.working => (math.sin(t) * size * .015, math.cos(t) * size * .015, .12),
          MascotState.done => (0.0, 0.0, 0.0),
        };
        // Squash from the feet: 1.06 × 0.92 at the middle of the hand-off.
        final h = math.sin(_handoff.value * math.pi);
        return Transform.translate(
          offset: Offset(dx, dy),
          child: Transform.rotate(
            angle: rot,
            child: Transform(alignment: Alignment.bottomCenter, transform: Matrix4.diagonal3Values(1 + .06 * h, 1 - .08 * h, 1), child: child),
          ),
        );
      },
      child: img,
    );
    if (widget.disc == null) return animated;
    return Container(
      width: size + 8,
      height: size + 8,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: widget.disc, shape: BoxShape.circle),
      child: animated,
    );
  }
}

/// The inline line every AI-only action shows until the Folio service is connected.
/// Never fake Folio's output.
class FolioNotConnected extends StatelessWidget {
  const FolioNotConnected({super.key, this.message, this.compact = false});

  /// Defaults to the "isn't connected yet" line in the language showing.
  final String? message;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: EdgeInsets.all(compact ? 10 : 14),
      decoration: BoxDecoration(color: tk.folioSoft, borderRadius: BorderRadius.circular(TkSize.radiusSm)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TkSparkDisc(size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(message ?? context.t.common.ui.folioNotConnected, style: TkType.sans(fontSize: 14, color: tk.ink)),
          ),
        ],
      ),
    );
  }
}

/// The student-side counterpart: Doodle's features that need the AI service say so plainly, on
/// marigold-soft with a marigold-ink spark. Never fake Doodle's hints.
class DoodleNotConnected extends StatelessWidget {
  const DoodleNotConnected({super.key, this.message, this.compact = false});

  /// Defaults to the "isn't connected yet" line in the language showing.
  final String? message;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: EdgeInsets.all(compact ? 10 : 14),
      decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(TkSize.radiusSm)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: tk.paperRaised, shape: BoxShape.circle),
            child: TkSpark(size: 14, color: tk.marigoldInk),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(message ?? context.t.common.ui.doodleNotConnected, style: TkType.sans(fontSize: 14, color: tk.ink)),
          ),
        ],
      ),
    );
  }
}

/// "Writing…": three dots that rise in turn (still with reduced motion). For an AI reply that
/// hasn't produced its first word yet.
class TkTypingDots extends StatefulWidget {
  const TkTypingDots({super.key});

  @override
  State<TkTypingDots> createState() => _TkTypingDotsState();
}

class _TkTypingDotsState extends State<TkTypingDots> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (TkMotion.reduced(context)) {
      _c.stop();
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
    final tk = context.tk;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 3; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Builder(
              builder: (context) {
                // Each dot peaks 0.15 s after the one before (1 s loop).
                final t = (_c.value - i * .15) % 1;
                final up = t < .3 ? math.sin(t / .3 * math.pi) : 0.0;
                return Transform.translate(
                  offset: Offset(0, -3 * up),
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(color: tk.inkMuted.withValues(alpha: .3 + .7 * up), shape: BoxShape.circle),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
