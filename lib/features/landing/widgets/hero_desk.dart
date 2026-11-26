import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../ui/ui.dart';
import '../landing_content.dart';
import 'landing_kit.dart';

// The canvas is the wireframe's 600 × 600 desk plus room for what hangs over its edges
// (the Zuro card on the left, the Pilo card on the right, Zuro flying in above), so the
// whole illustration can scale down as one piece on narrow screens.
const _ox = 40.0, _oy = 88.0;
const _canvas = Size(650, 688);

/// The exercise-book desk beside the hero: a marked answer sheet whose numbers change like
/// a fresh variant, Zuro flying in along a dotted path, Zuro's and Pilo's cards and the day's
/// progress ring. It is an illustration, hidden from screen readers.
class HeroDesk extends StatefulWidget {
  const HeroDesk({super.key});

  @override
  State<HeroDesk> createState() => _HeroDeskState();
}

class _HeroDeskState extends State<HeroDesk> with SingleTickerProviderStateMixin {
  // One timeline for the entrance (2.4s): Zuro flies in, the cards rise, the mark is
  // stamped and ticked. The variant numbers then change every 3.2s.
  late final AnimationController _t = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400));
  Timer? _cycle, _answers;
  int _variant = 0, _answerVariant = 0;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (TkMotion.reduced(context)) {
      _t.value = 1;
    } else {
      _t.forward();
    }
    _cycle = Timer.periodic(const Duration(milliseconds: 3200), (_) => _next());
  }

  void _next() {
    if (!mounted) return;
    final reduced = TkMotion.reduced(context);
    setState(() {
      _variant = (_variant + 1) % sheetVariants.length;
      if (reduced) _answerVariant = _variant;
    });
    if (reduced) return;
    _answers?.cancel();
    _answers = Timer(const Duration(milliseconds: 400), () {
      if (mounted) setState(() => _answerVariant = _variant);
    });
  }

  @override
  void dispose() {
    _cycle?.cancel();
    _answers?.cancel();
    _t.dispose();
    super.dispose();
  }

  Animation<double> _phase(int fromMs, int toMs, Curve curve) => CurvedAnimation(
    parent: _t,
    curve: Interval(fromMs / 2400, toMs / 2400, curve: curve),
  );

  /// A floating card rising 18px into place (keeping its tilt) on the spring.
  Widget _rise(int delayMs, Widget child) {
    final a = _phase(delayMs, delayMs + 600, TkMotion.spring);
    final o = _phase(delayMs, delayMs + 360, TkMotion.easeOut);
    return AnimatedBuilder(
      animation: _t,
      builder: (context, c) => Opacity(
        opacity: o.value.clamp(0, 1),
        child: Transform.translate(offset: Offset(0, 18 * (1 - a.value)), child: c),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final path = _flightPath();
    return ExcludeSemantics(
      child: AspectRatio(
        aspectRatio: _canvas.width / _canvas.height,
        child: FittedBox(
          child: SizedBox.fromSize(
            size: _canvas,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: _ox + 70,
                  top: _oy + 60,
                  width: 470,
                  height: 470,
                  child: Transform.rotate(
                    angle: 6 * math.pi / 180,
                    child: Opacity(opacity: .9, child: _Sheet(child: const SizedBox.expand())),
                  ),
                ),
                Positioned(
                  left: _ox + 40,
                  top: _oy + 40,
                  width: 480,
                  height: 500,
                  child: Transform.rotate(
                    angle: -3 * math.pi / 180,
                    child: _Sheet(
                      child: _MarkedAnswer(
                        variant: sheetVariants[_variant],
                        answers: sheetVariants[_answerVariant],
                        stamp: _phase(1300, 1780, TkMotion.spring),
                        stampFade: _phase(1300, 1500, TkMotion.easeOut),
                        tick: _phase(1600, 2100, TkMotion.easeOut),
                      ),
                    ),
                  ),
                ),
                Positioned.fill(child: CustomPaint(painter: _DashedPathPainter(path, tk.ruleStrong.withValues(alpha: .7)))),
                _Plane(path: path, fly: _phase(300, 2100, TkMotion.easeOut), fade: _phase(300, 660, Curves.linear)),
                Positioned(
                  right: _canvas.width - _ox - 600 + 20,
                  top: _oy - 12,
                  child: _rise(700, _ProgressPill(timeline: _t)),
                ),
                Positioned(
                  left: 0,
                  top: _oy + 330,
                  width: 300,
                  child: _rise(900, Transform.rotate(angle: -2 * math.pi / 180, child: const _ZuroCard())),
                ),
                Positioned(
                  right: 0,
                  bottom: 40,
                  width: 290,
                  child: _rise(1100, Transform.rotate(angle: 2 * math.pi / 180, child: const _PiloCard())),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// The wireframe's flight: M -60 300 C 40 150, 120 -20, 210 -40 (in desk units, shifted
  /// onto the canvas), ending a little lower so Zuro stays inside it.
  static Path _flightPath() => Path()
    ..moveTo(_ox - 40, _oy + 300)
    ..cubicTo(_ox + 60, _oy + 150, _ox + 140, _oy - 20, _ox + 230, _oy - 30);
}

/// A sheet from the exercise book: raised paper, ruled lines and a coral margin.
class _Sheet extends StatelessWidget {
  const _Sheet({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: tk.paperRaised, borderRadius: BorderRadius.circular(18), boxShadow: TkShadow.float(context)),
      child: CustomPaint(
        painter: LandingRulePainter(line: tk.cobaltSoft, gap: 32, start: 4, margin: tk.coral.withValues(alpha: .5), marginX: 44),
        child: child,
      ),
    );
  }
}

/// Q4 with the student's working in cobalt, the teacher's correction and mark in coral.
class _MarkedAnswer extends StatelessWidget {
  const _MarkedAnswer({required this.variant, required this.answers, required this.stamp, required this.stampFade, required this.tick});

  final SheetVariant variant;
  final SheetVariant answers;
  final Animation<double> stamp, stampFade, tick;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final body = TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 32 / 15);
    final ans = TkType.mono(fontSize: 16, color: tk.cobalt).copyWith(height: 2);
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(66, 26, 30, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text(
                        sheetStudent,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
                      ),
                    ),
                    Text(sheetTest, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Text.rich(
                TextSpan(
                  style: body,
                  children: [
                    TextSpan(
                      text: 'Q4. ',
                      style: body.copyWith(color: tk.inkMuted),
                    ),
                    const TextSpan(text: 'A wire has resistance '),
                    WidgetSpan(alignment: PlaceholderAlignment.middle, child: VarChip(variant.resistanceLabel, minWidth: 51)),
                    const TextSpan(text: ' and carries '),
                    WidgetSpan(alignment: PlaceholderAlignment.middle, child: VarChip(variant.currentLabel, minWidth: 51)),
                    const TextSpan(text: '. Find the voltage.'),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('V = I × R', style: ans),
                    Text('  = ${landingNum(answers.current)} × ${landingNum(answers.resistance)}', style: ans),
                    Text.rich(
                      TextSpan(
                        style: ans,
                        children: [
                          TextSpan(text: '  = ${landingNum(answers.voltage)} '),
                          TextSpan(
                            text: 'A',
                            style: ans.copyWith(color: tk.coralInk, decoration: TextDecoration.lineThrough, decorationColor: tk.coralInk, decorationThickness: 2),
                          ),
                          const TextSpan(text: ' V'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 34,
          top: 210,
          child: AnimatedBuilder(
            animation: stamp,
            builder: (context, child) => Opacity(
              opacity: stampFade.value.clamp(0, 1),
              child: Transform.rotate(
                angle: -14 * math.pi / 180,
                child: Transform.scale(scale: 1.8 - .8 * stamp.value, child: child),
              ),
            ),
            child: Container(
              width: 84,
              height: 84,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: tk.coralInk, width: 3),
              ),
              child: Text(sheetMark, style: TkType.display(fontSize: 26, color: tk.coralInk).copyWith(height: 1)),
            ),
          ),
        ),
        Positioned(
          left: 70,
          bottom: 120,
          width: 46,
          height: 32,
          child: AnimatedBuilder(
            animation: tick,
            builder: (context, _) => CustomPaint(painter: _TickPainter(tick.value, tk.coralInk)),
          ),
        ),
      ],
    );
  }
}

/// The teacher's tick, drawn in once: M4 17 l12 11 L42 4.
class _TickPainter extends CustomPainter {
  _TickPainter(this.t, this.color);
  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0) return;
    final path = Path()
      ..moveTo(4, 17)
      ..lineTo(16, 28)
      ..lineTo(42, 4);
    canvas.drawPath(
      _partial(path, t),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _TickPainter old) => old.t != t || old.color != color;
}

/// The first [t] (0..1) of [path].
Path _partial(Path path, double t) {
  final out = Path();
  for (final m in path.computeMetrics()) {
    out.addPath(m.extractPath(0, m.length * t.clamp(0, 1)), Offset.zero);
  }
  return out;
}

/// Zuro's flight path: a dotted line in rule-strong.
class _DashedPathPainter extends CustomPainter {
  _DashedPathPainter(this.path, this.color);
  final Path path;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (final m in path.computeMetrics()) {
      for (var d = 0.0; d < m.length; d += 10) {
        canvas.drawPath(m.extractPath(d, math.min(d + 2, m.length)), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedPathPainter old) => old.color != color;
}

/// Zuro, carrying a page, flies in along the path and then hovers.
class _Plane extends StatelessWidget {
  const _Plane({required this.path, required this.fly, required this.fade});

  final Path path;
  final Animation<double> fly, fade;

  static const size = 96.0;

  @override
  Widget build(BuildContext context) {
    final metric = path.computeMetrics().first;
    return AnimatedBuilder(
      animation: fly,
      builder: (context, child) {
        final p = metric.getTangentForOffset(metric.length * fly.value.clamp(0, 1))!.position;
        return Positioned(
          left: p.dx - size / 2,
          top: p.dy - size / 2,
          width: size,
          height: size,
          child: Opacity(opacity: fade.value.clamp(0, 1), child: child),
        );
      },
      child: const LandingBob(
        delay: Duration(milliseconds: 2200),
        child: LandingMascot.zuro(ZuroMood.working, size: size),
      ),
    );
  }
}

/// "2 of 5 done today" with a mint ring that draws itself in after the pill rises.
class _ProgressPill extends StatelessWidget {
  const _ProgressPill({required this.timeline});

  final Animation<double> timeline;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 16, 10),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(TkSize.radiusPill),
        border: Border.all(color: tk.rule),
        boxShadow: TkShadow.float(context),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: timeline,
            builder: (context, _) => TkProgressRing(value: timeline.value >= .5 ? deskProgress : 0, size: 38, stroke: 5),
          ),
          const SizedBox(width: 10),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                deskProgressTitle,
                style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              Text(deskProgressLine, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
            ],
          ),
        ],
      ),
    );
  }
}

/// Zuro's offer, on its solid marigold block.
class _ZuroCard extends StatelessWidget {
  const _ZuroCard();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      decoration: BoxDecoration(color: tk.marigold, borderRadius: BorderRadius.circular(20), boxShadow: TkShadow.float(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(color: tk.paperRaised, shape: BoxShape.circle),
                child: const LandingMascot.zuro(ZuroMood.ready, size: 30),
              ),
              const SizedBox(width: 8),
              TkOverline('Zuro', color: tk.onMarigoldMuted),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            deskZuroLine,
            style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: tk.onMarigold).copyWith(height: 22 / 15),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final c in deskZuroChips)
                LandingHover(
                  builder: (context, hovered) => AnimatedContainer(
                    duration: TkMotion.of(context, const Duration(milliseconds: 140)),
                    curve: TkMotion.easeOut,
                    transform: Matrix4.translationValues(0, hovered ? -2 : 0, 0),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: tk.paperRaised,
                      borderRadius: BorderRadius.circular(TkSize.radiusPill),
                      boxShadow: hovered ? TkShadow.raise(context) : const [],
                    ),
                    child: Text(
                      c,
                      style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: tk.ink),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Pilo sitting with a student, on calm paper with a cobalt-soft bubble.
class _PiloCard extends StatelessWidget {
  const _PiloCard();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tk.rule),
        boxShadow: TkShadow.float(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const LandingMascot.pilo(PiloMood.hello, size: 40),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pilo', style: TkType.display(fontSize: 18, color: tk.ink).copyWith(height: 1.1)),
                  Text(deskPiloWith, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: tk.cobaltSoft,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(4), topRight: Radius.circular(16), bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
            ),
            child: Text(deskPiloLine, style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 1.5)),
          ),
        ],
      ),
    );
  }
}

/// The marigold highlighter swoosh under "paperwork.", drawn in once: the wireframe's
/// M4 16 C80 6 180 4 296 12 on a 300 × 26 box set 6px below the word.
class SwooshPainter extends CustomPainter {
  SwooshPainter({required this.t, required this.color, required this.scale});

  final double t;
  final Color color;

  /// fontSize / 88, the wireframe's headline size.
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0) return;
    final box = Rect.fromLTWH(-.03 * size.width, size.height + 6 * scale - 26 * scale, 1.06 * size.width, 26 * scale);
    Offset p(double x, double y) => Offset(box.left + x / 300 * box.width, box.top + y / 26 * box.height);
    final a = p(4, 16), b = p(80, 6), c = p(180, 4), d = p(296, 12);
    final path = Path()
      ..moveTo(a.dx, a.dy)
      ..cubicTo(b.dx, b.dy, c.dx, c.dy, d.dx, d.dy);
    canvas.drawPath(
      _partial(path, t),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14 * scale
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant SwooshPainter old) => old.t != t || old.color != color || old.scale != scale;
}
