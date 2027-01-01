// Folio (the teacher's AI) and its marks: the four-point spark, the mascot with the shared
// five-state machine, and the honest "not connected yet" line for AI-only features.
//
// Marigold belongs to the AIs only. Folio never appears on student screens.

import 'dart:math' as math;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../i18n/app_locale.dart';
import '../theme/tarklo_theme.dart';
import 'tk_motion.dart';
import 'tk_rig.dart';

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

/// Folio, acting out a [MascotState] on its animated rig ([TkRig]). Reduced motion: no loops and
/// no squash, only a 200ms cross-fade.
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
    who: 'folio',
    label: 'Folio', // i18n-ignore
    disc: disc ? context.tk.folioSoft : null,
    asset: (s, evening) => TkMascots.folio(switch (s) {
      MascotState.ready || MascotState.waiting => FolioMood.ready,
      MascotState.processing || MascotState.working => FolioMood.working,
      MascotState.done => FolioMood.done,
    }, evening: evening),
  );
}

/// Doodle, the student's AI, with the same five states. Its `working` loops run at full pace for
/// at most 6s, then at half. Never show `done` for a wrong answer.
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
    who: 'doodle',
    label: 'Doodle', // i18n-ignore
    disc: disc ? context.tk.marigoldSoft : null,
    workingLimit: const Duration(seconds: 6),
    asset: (s, evening) => TkMascots.doodle(switch (s) {
      MascotState.ready || MascotState.waiting => DoodleMood.hello,
      MascotState.processing || MascotState.working => DoodleMood.thinking,
      MascotState.done => DoodleMood.proud,
    }, evening: evening),
  );
}

class _Mascot extends StatelessWidget {
  const _Mascot({required this.who, required this.state, required this.size, required this.label, required this.asset, this.disc, this.workingLimit});

  final String who;
  final MascotState state;
  final double size;
  final String label;

  /// The still mood, shown until the rig has loaded.
  final String Function(MascotState state, bool evening) asset;
  final Color? disc;
  final Duration? workingLimit;

  @override
  Widget build(BuildContext context) {
    final evening = Theme.of(context).brightness == Brightness.dark;
    final mascot = Semantics(
      image: true,
      label: label,
      child: TkRig(
        who: who,
        state: state.name,
        size: size,
        evening: evening,
        workingLimit: workingLimit,
        still: SvgPicture.asset(asset(state, evening), width: size, height: size, excludeFromSemantics: true),
      ),
    );
    if (disc == null) return mascot;
    return Container(
      width: size + 8,
      height: size + 8,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: disc, shape: BoxShape.circle),
      child: mascot,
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
