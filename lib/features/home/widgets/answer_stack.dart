import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../ui/ui.dart';
import 'home_parts.dart';

/// What the front sheet shows.
enum SheetFace {
  /// A real answer from the batch (or a blank sheet headed with the class when there is no sample).
  answer,

  /// Nothing left to mark: a mint tick draws itself in.
  allMarked,

  /// An empty ruled sheet.
  blank,
}

/// The stack of answer sheets in the Next-up block: two sheets behind, one in front showing a
/// real answer from the batch (the student's line in cobalt, the teacher's mark in coral when
/// there is one). [fanned] spreads them on hover.
class AnswerStack extends StatelessWidget {
  const AnswerStack({super.key, this.sample, this.className = '', this.fanned = false, this.face = SheetFace.answer});

  final NextUpSample? sample;
  final String className;
  final bool fanned;
  final SheetFace face;

  static const size = Size(236, 280);

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: fanned ? 1 : 0),
        duration: TkMotion.of(context, const Duration(milliseconds: 360)),
        curve: TkMotion.spring,
        builder: (context, f, _) {
          Widget place(double deg0, double deg1, Offset o0, Offset o1, Widget child) {
            final deg = lerpDouble(deg0, deg1, f)!;
            final o = Offset.lerp(o0, o1, f)!;
            // CSS `rotate() translate()`: the move happens in the turned frame, about the centre.
            return Transform(alignment: Alignment.center, transform: Matrix4.rotationZ(deg * math.pi / 180)..translateByDouble(o.dx, o.dy, 0, 1), child: child);
          }

          return SizedBox.fromSize(
            size: size,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned.fill(child: place(-9, -14, const Offset(-26, 8), const Offset(-44, 12), const _Sheet())),
                Positioned.fill(child: place(5, 9, const Offset(14, 4), const Offset(26, 2), const _Sheet())),
                Positioned.fill(
                  child: place(
                    -1.5,
                    -.5,
                    Offset.zero,
                    const Offset(0, -6),
                    _Sheet(
                      child: switch (face) {
                        SheetFace.answer => _Answer(sample: sample, className: className),
                        SheetFace.allMarked => const _AllMarked(),
                        SheetFace.blank => null,
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// A ruled sheet with a coral margin, floating on the block.
class _Sheet extends StatelessWidget {
  const _Sheet({this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      decoration: BoxDecoration(color: tk.paperRaised, borderRadius: BorderRadius.circular(TkSize.radiusMd), boxShadow: TkShadow.float(context)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(TkSize.radiusMd),
        child: CustomPaint(
          painter: _SheetRules(line: tk.cobaltSoft, margin: tk.coral.withValues(alpha: .6)),
          child: SizedBox.expand(child: child),
        ),
      ),
    );
  }
}

class _SheetRules extends CustomPainter {
  _SheetRules({required this.line, required this.margin});

  final Color line, margin;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = line
      ..strokeWidth = 1;
    for (var y = 25.5; y < size.height; y += 28) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
    canvas.drawRect(Rect.fromLTWH(30, 0, 1.5, size.height), Paint()..color = margin);
  }

  @override
  bool shouldRepaint(covariant _SheetRules old) => old.line != line || old.margin != margin;
}

class _Answer extends StatelessWidget {
  const _Answer({required this.sample, required this.className});

  final NextUpSample? sample;
  final String className;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = sample;
    final score = s?.score;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(42, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Expanded(
                    child: Text(
                      s?.studentName.trim().isNotEmpty == true ? s!.studentName.trim() : className,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.ink).copyWith(height: 20 / 13),
                    ),
                  ),
                  if (s != null && s.position > 0)
                    Text(
                      'Q${s.position}',
                      style: TkType.sans(fontSize: 10, fontWeight: FontWeight.w600, color: tk.inkMuted).copyWith(letterSpacing: 1, height: 16 / 10),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              if (s != null && s.response.trim().isNotEmpty)
                Text(
                  s.response.trim(),
                  maxLines: 6,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.mono(fontSize: 15, color: tk.cobalt).copyWith(height: 28 / 15),
                ),
            ],
          ),
        ),
        if (s != null && score != null) ...[
          Positioned(
            right: 14,
            top: 150,
            child: HomeDraw(
              delay: const Duration(milliseconds: 1000),
              duration: const Duration(milliseconds: 420),
              curve: TkMotion.spring,
              builder: (context, t, child) => Opacity(
                opacity: t.clamp(0, 1),
                child: Transform.rotate(
                  angle: -12 * math.pi / 180,
                  child: Transform.scale(scale: lerpDouble(1.6, 1, t), child: child),
                ),
              ),
              child: Container(
                width: 62,
                height: 62,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: tk.coralInk, width: 2.5),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Text('${tkMarks(score)}/${s.points}', style: TkType.display(fontSize: 20, color: tk.coralInk).copyWith(height: 1)),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 46,
            bottom: 52,
            child: CustomPaint(size: const Size(34, 24), painter: _TickPainter(tk.coralInk, 1, stroke: 3)),
          ),
        ],
      ],
    );
  }
}

/// Nothing waiting: a clean sheet with a mint tick drawn in.
class _AllMarked extends StatelessWidget {
  const _AllMarked();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Center(
      child: HomeDraw(
        delay: const Duration(milliseconds: 700),
        duration: const Duration(milliseconds: 600),
        builder: (context, t, _) => CustomPaint(size: const Size(84, 60), painter: _TickPainter(tk.mintInk, t, stroke: 7)),
      ),
    );
  }
}

/// The wireframe's tick, "M3 13l9 8L31 3" on a 34×24 box, drawn up to [t].
class _TickPainter extends CustomPainter {
  _TickPainter(this.color, this.t, {required this.stroke});

  final Color color;
  final double t;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0) return;
    final sx = size.width / 34, sy = size.height / 24;
    final path = Path()
      ..moveTo(3 * sx, 13 * sy)
      ..lineTo(12 * sx, 21 * sy)
      ..lineTo(31 * sx, 3 * sy);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final m in path.computeMetrics()) {
      canvas.drawPath(m.extractPath(0, m.length * t.clamp(0, 1)), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _TickPainter old) => old.t != t || old.color != color || old.stroke != stroke;
}
