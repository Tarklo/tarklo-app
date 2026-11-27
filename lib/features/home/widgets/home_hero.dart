import 'dart:math' as math;

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../ui/ui.dart';
import '../state/home_copy.dart';
import 'home_parts.dart';

/// The exercise-book strip at the top of Today: the date over-line, the Bricolage greeting
/// with the marigold highlighter drawn in under the second line, and the day's progress ring.
class HomeHero extends StatelessWidget {
  const HomeHero({super.key, required this.today, required this.firstName, required this.part});

  final HomeToday today;
  final String firstName;
  final DayPart part;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= 960;
        final phone = c.maxWidth < 560;
        final marginX = phone ? 28.0 : 72.0;
        // The greeting scales with the room it has (about 10px of width per px of type), 32–64px.
        final room = wide ? c.maxWidth - 104 - TkSize.space6 * 2 - 360 : c.maxWidth - marginX - (phone ? 20 : 32) - 20;
        final size = (room / (phone ? 10.4 : 9.6)).clamp(phone ? 28.0 : 32.0, wide ? 64.0 : 56.0).floorToDouble();
        final greeting = _Greeting(today: today, firstName: firstName, part: part, size: size);
        final progress = _ProgressPill(tasks: today.tasks);
        return TkRuledPaper(
          marginX: marginX,
          child: wide
              ? ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 208),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(104, 24, TkSize.space6, 24),
                    child: Row(
                      children: [
                        Expanded(child: greeting),
                        const SizedBox(width: TkSize.space6),
                        progress,
                      ],
                    ),
                  ),
                )
              : Padding(
                  padding: EdgeInsets.fromLTRB(marginX + (phone ? 20 : 32), 28, 20, 24),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [greeting, const SizedBox(height: 24), progress]),
                ),
        );
      },
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.today, required this.firstName, required this.part, required this.size});

  final HomeToday today;
  final String firstName;
  final DayPart part;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final style = TkType.display(fontSize: size, color: tk.ink).copyWith(height: 1);
    final (lead, marked) = deskLine(today);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // The date over-line with the marigold dot; the words wrap rather than overflow on phones.
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: tk.marigold, shape: BoxShape.circle),
            ),
            const SizedBox(width: TkSize.space2),
            Flexible(
              child: Text(
                tkLongDate(today.date).toUpperCase(),
                style: TkType.sans(fontSize: 11, fontWeight: FontWeight.w600, color: tk.inkMuted).copyWith(letterSpacing: 1.1, height: 16 / 11),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Semantics(
          header: true,
          label: '${greetingLine(part, firstName)} $lead$marked',
          child: ExcludeSemantics(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '${greetingLine(part, firstName)}\n$lead'),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: _Highlighted(text: marked, style: style, size: size),
                  ),
                ],
              ),
              style: style,
            ),
          ),
        ),
      ],
    );
  }
}

/// Words with the marigold highlighter stroke drawn in underneath, once.
class _Highlighted extends StatelessWidget {
  const _Highlighted({required this.text, required this.style, required this.size});

  final String text;
  final TextStyle style;
  final double size;

  @override
  Widget build(BuildContext context) {
    final k = size / 64;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 0,
          right: 0,
          bottom: -12 * k,
          height: 18 * k,
          child: HomeDraw(
            delay: const Duration(milliseconds: 600),
            duration: const Duration(milliseconds: 700),
            builder: (context, t, _) => CustomPaint(painter: _SwooshPainter(t, context.tk.marigold, math.max(6, 8 * k))),
          ),
        ),
        Text(text, style: style, softWrap: false),
      ],
    );
  }
}

class _SwooshPainter extends CustomPainter {
  _SwooshPainter(this.t, this.color, this.stroke);

  final double t;
  final Color color;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0) return;
    // The wireframe's path, "M4 12C70 4 170 3 296 9" in a 300×18 box stretched to 104% of the words.
    final w = size.width * 1.04, x0 = -size.width * .02, sy = size.height / 18;
    Offset p(double x, double y) => Offset(x0 + x * w / 300, y * sy);
    final a = p(4, 12), b = p(70, 4), c = p(170, 3), d = p(296, 9);
    final path = Path()
      ..moveTo(a.dx, a.dy)
      ..cubicTo(b.dx, b.dy, c.dx, c.dy, d.dx, d.dy);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    for (final m in path.computeMetrics()) {
      canvas.drawPath(m.extractPath(0, m.length * t.clamp(0, 1)), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SwooshPainter old) => old.t != t || old.color != color || old.stroke != stroke;
}

/// "2 of 5 done today" beside a ring cut into one segment per task.
class _ProgressPill extends StatelessWidget {
  const _ProgressPill({required this.tasks});

  final HomeTasks tasks;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final (headline, line) = progressCopy(tasks);
    return Container(
      padding: const EdgeInsets.fromLTRB(TkSize.space4, TkSize.space4, 20, TkSize.space4),
      decoration: BoxDecoration(
        color: tk.paper,
        border: Border.all(color: tk.rule),
        borderRadius: BorderRadius.circular(TkSize.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: headline,
            child: ExcludeSemantics(child: TaskRing(tasks: tasks)),
          ),
          const SizedBox(width: TkSize.space4),
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 230),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ExcludeSemantics(
                    child: Text(
                      headline,
                      style: TkType.sans(fontSize: 18, fontWeight: FontWeight.w600, color: tk.ink).copyWith(height: 24 / 18),
                    ),
                  ),
                  Text(
                    line,
                    style: TkType.sans(fontSize: 14, color: tk.inkMuted).copyWith(height: 20 / 14),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The day's tasks as a ring of segments (one per task, up to 12; a plain ring beyond that).
/// Done segments draw themselves in mint-ink.
class TaskRing extends StatelessWidget {
  const TaskRing({super.key, required this.tasks, this.size = 76});

  final HomeTasks tasks;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final total = math.max(0, tasks.total);
    final done = math.min(math.max(0, tasks.done), total);
    return HomeDraw(
      delay: const Duration(milliseconds: 500),
      duration: const Duration(milliseconds: 900),
      builder: (context, t, _) => SizedBox.square(
        dimension: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: Size.square(size),
              painter: _TaskRingPainter(total: total, done: done, t: t, color: tk.mintInk, track: tk.paperSunk),
            ),
            if (total == 0) Icon(LucideIcons.check, size: 26, color: tk.mintInk) else Text('$done/$total', style: TkType.display(fontSize: 20, color: tk.ink).copyWith(height: 1)),
          ],
        ),
      ),
    );
  }
}

class _TaskRingPainter extends CustomPainter {
  _TaskRingPainter({required this.total, required this.done, required this.t, required this.color, required this.track});

  final int total, done;
  final double t;
  final Color color, track;

  static const _stroke = 10.0;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromCircle(center: size.center(Offset.zero), radius: size.width / 2 - _stroke / 2 - 2);
    Paint pen(Color c) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _stroke
      ..color = c;
    const top = -math.pi / 2, full = math.pi * 2;
    final p = t.clamp(0.0, 1.2);

    // Nothing on today, or too many tasks to cut: one continuous ring.
    if (total == 0 || total > 12) {
      canvas.drawArc(rect, 0, full, false, pen(track));
      final frac = total == 0 ? 1.0 : done / total;
      if (frac > 0) canvas.drawArc(rect, top, full * (frac * p).clamp(0, 1), false, pen(color));
      return;
    }

    // One segment per task with a 3.95px gap between them, as in the wireframe.
    final gap = total == 1 ? 0.0 : 3.95 / (rect.width / 2);
    final step = full / total;
    final seg = step - gap;
    for (var i = 0; i < total; i++) {
      final start = top + i * step;
      canvas.drawArc(rect, start, seg, false, pen(track));
      if (i < done) canvas.drawArc(rect, start, seg * p.clamp(0, 1), false, pen(color));
    }
  }

  @override
  bool shouldRepaint(covariant _TaskRingPainter old) => old.t != t || old.total != total || old.done != done || old.color != color || old.track != track;
}
