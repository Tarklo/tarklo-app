// The student's recent marks: one cobalt line (2.5px, 10px ring markers) over a recessive
// 0–100 grid, a dashed ink-muted line at their own average, and a crosshair that snaps to the
// nearest piece of work with an ink tooltip. Arrow keys move it too. The line wipes in once,
// and again when the subject changes. One series, so the title names it and no legend is drawn.

import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../progress_logic.dart';

class MarksChart extends StatefulWidget {
  const MarksChart({super.key, required this.marks, required this.ownAverage, this.drawKey, this.height = 240});

  /// Oldest first.
  final List<ProgressMark> marks;
  final double? ownAverage;

  /// When this changes the line draws in again.
  final Object? drawKey;
  final double height;

  @override
  State<MarksChart> createState() => _MarksChartState();
}

class _MarksChartState extends State<MarksChart> with SingleTickerProviderStateMixin {
  late final AnimationController _draw = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
  final _focus = FocusNode(debugLabel: 'marks chart');
  int? _hover;
  bool _focused = false;
  bool _started = false;

  static const _padL = 36.0, _padR = 12.0, _padT = 14.0, _padB = 30.0, _tipW = 190.0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _replay();
  }

  @override
  void didUpdateWidget(covariant MarksChart old) {
    super.didUpdateWidget(old);
    if (old.drawKey != widget.drawKey) {
      _hover = null;
      _replay();
    }
  }

  void _replay() {
    if (TkMotion.reduced(context)) {
      _draw.value = 1;
    } else {
      _draw.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _draw.dispose();
    _focus.dispose();
    super.dispose();
  }

  int get _n => widget.marks.length;

  double _x(int i, double width) {
    final plot = width - _padL - _padR;
    return _n <= 1 ? _padL + plot / 2 : _padL + i * plot / (_n - 1);
  }

  double _y(double v) => _padT + (100 - v.clamp(0, 100)) / 100 * (widget.height - _padT - _padB);

  int _indexAt(double dx, double width) {
    if (_n <= 1) return 0;
    final plot = width - _padL - _padR;
    return ((dx - _padL) / (plot / (_n - 1))).round().clamp(0, _n - 1);
  }

  void _setHover(int? i) {
    if (i != _hover) setState(() => _hover = i);
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if ((e is! KeyDownEvent && e is! KeyRepeatEvent) || _n == 0) return KeyEventResult.ignored;
    final cur = _hover ?? _n - 1;
    final next = switch (e.logicalKey) {
      LogicalKeyboardKey.arrowLeft => math.max(0, cur - 1),
      LogicalKeyboardKey.arrowRight => math.min(_n - 1, cur + 1),
      LogicalKeyboardKey.home => 0,
      LogicalKeyboardKey.end => _n - 1,
      _ => null,
    };
    if (next == null) return KeyEventResult.ignored;
    _setHover(next);
    return KeyEventResult.handled;
  }

  String get _summary {
    final f = context.t.student.progress.marks;
    final parts = [for (final m in widget.marks) '${m.title} ${tkPct(m.percent)}'];
    final avg = widget.ownAverage == null ? '' : f.summaryAverage(pct: tkPct(widget.ownAverage));
    return f.summary(n: _n, parts: parts.join(', ')) + avg;
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      label: _summary,
      child: Focus(
        focusNode: _focus,
        onKeyEvent: _onKey,
        onFocusChange: (f) => setState(() {
          _focused = f;
          _hover = f ? (_hover ?? (_n == 0 ? null : _n - 1)) : null;
        }),
        child: LayoutBuilder(
          builder: (context, c) {
            final width = c.maxWidth;
            final hover = _hover;
            Widget? tip;
            if (hover != null && hover < _n) {
              final m = widget.marks[hover];
              final x = _x(hover, width);
              final y = m.percent == null ? widget.height / 3 : _y(m.percent!);
              var left = x + 14;
              if (left + _tipW > width) left = x - 14 - _tipW;
              tip = Positioned(
                left: left.clamp(0, math.max(0, width - _tipW)),
                top: (y - 30).clamp(0, math.max(0, widget.height - 64)),
                child: IgnorePointer(
                  child: _Tip(mark: m, width: _tipW),
                ),
              );
            }
            return MouseRegion(
              onHover: (e) => _setHover(_indexAt(e.localPosition.dx, width)),
              onExit: (_) {
                if (!_focused) _setHover(null);
              },
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (d) => _setHover(_indexAt(d.localPosition.dx, width)),
                onHorizontalDragUpdate: (d) => _setHover(_indexAt(d.localPosition.dx, width)),
                child: DecoratedBox(
                  position: DecorationPosition.foreground,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(TkSize.radiusSm),
                    border: Border.all(color: _focused ? tk.focus : Colors.transparent, width: _focused ? 2 : 0),
                  ),
                  child: SizedBox(
                    height: widget.height,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned.fill(
                          child: AnimatedBuilder(
                            animation: _draw,
                            builder: (context, _) => CustomPaint(
                              painter: _MarksPainter(
                                marks: widget.marks,
                                average: widget.ownAverage,
                                averageLabel: widget.ownAverage == null ? null : context.t.student.progress.marks.myAverage(pct: tkPct(widget.ownAverage)),
                                progress: TkMotion.easeOut.transform(_draw.value),
                                hover: hover,
                                padL: _padL,
                                padR: _padR,
                                padT: _padT,
                                padB: _padB,
                                tk: tk,
                              ),
                            ),
                          ),
                        ),
                        ?tip,
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Tip extends StatelessWidget {
  const _Tip({required this.mark, required this.width});

  final ProgressMark mark;
  final double width;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      width: width,
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
      decoration: BoxDecoration(color: tk.ink, borderRadius: BorderRadius.circular(TkSize.radiusMd), boxShadow: TkShadow.float(context)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            mark.dueAt == null ? context.t.student.progress.marks.tipFallback : tkDate(mark.dueAt!.toLocal()),
            style: TkType.sans(fontSize: 11, fontWeight: FontWeight.w500, color: tk.paper.withValues(alpha: .72)),
          ),
          const SizedBox(height: 3),
          Row(
            children: [
              Expanded(
                child: Text(
                  mark.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.sans(fontSize: 12.5, color: tk.paper),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                tkPct(mark.percent),
                style: TkType.mono(fontSize: 13, fontWeight: FontWeight.w600, color: tk.paper),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MarksPainter extends CustomPainter {
  _MarksPainter({
    required this.marks,
    required this.average,
    required this.averageLabel,
    required this.progress,
    required this.hover,
    required this.padL,
    required this.padR,
    required this.padT,
    required this.padB,
    required this.tk,
  });

  final List<ProgressMark> marks;
  final double? average;

  /// "my average 72%", drawn on the dashed line.
  final String? averageLabel;
  final double progress;
  final int? hover;
  final double padL, padR, padT, padB;
  final TarkloColors tk;

  late Size _size;

  double _x(int i) {
    final plot = _size.width - padL - padR;
    return marks.length <= 1 ? padL + plot / 2 : padL + i * plot / (marks.length - 1);
  }

  double _y(double v) => padT + (100 - v.clamp(0, 100)) / 100 * (_size.height - padT - padB);

  void _text(Canvas canvas, String s, TextStyle style, Offset at, {TextAlign align = TextAlign.left, double? maxWidth}) {
    final tp = TextPainter(
      text: TextSpan(text: s, style: style),
      textDirection: TextDirection.ltr,
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: maxWidth ?? double.infinity);
    final dx = switch (align) {
      TextAlign.right => at.dx - tp.width,
      TextAlign.center => at.dx - tp.width / 2,
      _ => at.dx,
    };
    tp.paint(canvas, Offset(dx.clamp(0, math.max(0, _size.width - tp.width)), at.dy - tp.height / 2));
  }

  Path _dashed(Path source, List<double> pattern) {
    final out = Path();
    for (final ui.PathMetric m in source.computeMetrics()) {
      var d = 0.0, i = 0;
      while (d < m.length) {
        final len = pattern[i % pattern.length];
        if (i.isEven) out.addPath(m.extractPath(d, (d + len).clamp(0, m.length)), Offset.zero);
        d += len;
        i++;
      }
    }
    return out;
  }

  @override
  void paint(Canvas canvas, Size size) {
    _size = size;
    final axis = TkType.mono(fontSize: 11, color: tk.inkMuted);
    final grid = Paint()
      ..color = tk.rule
      ..strokeWidth = 1;
    for (final v in const [0, 25, 50, 75, 100]) {
      final y = _y(v.toDouble()).roundToDouble() + .5;
      canvas.drawLine(Offset(padL, y), Offset(size.width - padR, y), grid);
      _text(canvas, '$v', axis, Offset(padL - 8, y), align: TextAlign.right);
    }

    // X labels: every piece when there's room, else every other one (always the last).
    final plot = size.width - padL - padR;
    final every = marks.length <= 1 ? 1 : math.max(1, (84 / (plot / (marks.length - 1))).ceil());
    for (var i = 0; i < marks.length; i++) {
      if (i % every != 0 && i != marks.length - 1) continue;
      if (i != marks.length - 1 && marks.length - 1 - i < every) continue;
      _text(canvas, shortTitle(marks[i].title), TkType.sans(fontSize: 11, color: tk.inkMuted), Offset(_x(i), size.height - padB / 2 + 2), align: TextAlign.center, maxWidth: 84);
    }

    final avg = average;
    if (avg != null) {
      final y = _y(avg);
      canvas.drawPath(
        _dashed(
          Path()
            ..moveTo(padL, y)
            ..lineTo(size.width - padR, y),
          const [4, 4],
        ),
        Paint()
          ..color = tk.inkMuted
          ..strokeWidth = 1.25
          ..style = PaintingStyle.stroke,
      );
      final above = y - 9 > padT + 4;
      _text(canvas, averageLabel ?? '', TkType.sans(fontSize: 11, color: tk.inkMuted), Offset(size.width - padR, above ? y - 9 : y + 9), align: TextAlign.right);
    }

    // The line wipes in from the left once.
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(0, 0, padL + (plot + padR) * progress, size.height));
    final path = Path();
    var pen = false;
    for (var i = 0; i < marks.length; i++) {
      final v = marks[i].percent;
      if (v == null) continue;
      final p = Offset(_x(i), _y(v));
      if (pen) {
        path.lineTo(p.dx, p.dy);
      } else {
        path.moveTo(p.dx, p.dy);
        pen = true;
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = tk.cobalt
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    for (var i = 0; i < marks.length; i++) {
      final v = marks[i].percent;
      if (v == null) continue;
      final c = Offset(_x(i), _y(v));
      final r = i == hover ? 7.0 : 5.0;
      canvas.drawCircle(c, r + 1, Paint()..color = tk.paperRaised);
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..color = tk.cobalt
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
    }
    canvas.restore();

    final h = hover;
    if (h == null || h >= marks.length) return;
    final x = _x(h);
    canvas.drawPath(
      _dashed(
        Path()
          ..moveTo(x, padT)
          ..lineTo(x, size.height - padB),
        const [3, 3],
      ),
      Paint()
        ..color = tk.ink.withValues(alpha: .4)
        ..strokeWidth = 1
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _MarksPainter old) =>
      old.marks != marks || old.average != average || old.averageLabel != averageLabel || old.progress != progress || old.hover != hover || old.tk != tk;
}
