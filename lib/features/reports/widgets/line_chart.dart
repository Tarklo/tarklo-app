// A percent line chart drawn with CustomPainter: hairline grid, mono axis labels, lines that
// draw in once, emphasis that eases between selections, and a crosshair that snaps to the
// nearest x with one tooltip listing every series. Arrow keys move the crosshair too.

import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import '../report_format.dart';
import 'chart_bits.dart';

class ChartSeries {
  const ChartSeries({
    required this.id,
    required this.label,
    required this.values,
    required this.color,
    this.width = 2,
    this.dash,
    this.opacity = 1,
    this.bridgeGaps = true,
    this.points = false,
    this.endLabel,
  });

  final String id;
  final String label;
  final List<double?> values;
  final Color color;
  final double width;
  final List<double>? dash;
  final double opacity;

  /// Join across weeks with no value (true), or break the line (false).
  final bool bridgeGaps;

  /// Draw a dot on every value.
  final bool points;

  /// A direct label at the line's end (dropped when labels would collide).
  final String? endLabel;
}

/// A hollow ring on the baseline at [index] (a missing piece of work).
class ChartMarker {
  const ChartMarker(this.index, this.color);
  final int index;
  final Color color;
}

class ReportLineChart extends StatefulWidget {
  const ReportLineChart({
    super.key,
    required this.xLabels,
    required this.series,
    required this.lo,
    required this.hi,
    required this.focusSeries,
    required this.tooltipTitle,
    required this.tooltipRows,
    required this.semanticLabel,
    this.markers = const [],
    this.drawKey,
    this.height = 280,
  });

  final List<String> xLabels;

  /// Painted in order; the last is on top.
  final List<ChartSeries> series;
  final double lo, hi;

  /// The series that carries the hover dot and anchors the tooltip.
  final String focusSeries;
  final String Function(int index) tooltipTitle;
  final List<TipRow> Function(int index) tooltipRows;
  final String semanticLabel;
  final List<ChartMarker> markers;

  /// When this changes the lines draw in again (a new period, a new student).
  final Object? drawKey;
  final double height;

  @override
  State<ReportLineChart> createState() => _ReportLineChartState();
}

class _ReportLineChartState extends State<ReportLineChart> with TickerProviderStateMixin {
  late final AnimationController _draw = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  late final AnimationController _ease = AnimationController(vsync: this, duration: const Duration(milliseconds: 240), value: 1);
  final _focus = FocusNode(debugLabel: 'chart');
  Map<String, (double, double)> _from = {};
  int? _hover;
  bool _focused = false;
  bool _started = false;

  static const _padL = 40.0, _padT = 12.0, _padB = 28.0, _tipW = 200.0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_started) {
      _started = true;
      _replay();
    }
  }

  void _replay() {
    if (TkMotion.reduced(context)) {
      _draw.value = 1;
      return;
    }
    _draw.value = 0;
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _draw.forward(from: 0);
    });
  }

  @override
  void didUpdateWidget(covariant ReportLineChart old) {
    super.didUpdateWidget(old);
    if (old.drawKey != widget.drawKey) {
      _hover = null;
      _replay();
      return;
    }
    final before = {for (final s in old.series) s.id: s};
    final changed =
        old.series.length != widget.series.length ||
        widget.series.any((n) {
          final o = before[n.id];
          return o == null || o.opacity != n.opacity || o.width != n.width;
        });
    if (!changed) return;
    // Ease opacity and width from where each line is now.
    final t = Curves.easeOut.transform(_ease.value);
    _from = {for (final s in old.series) s.id: _lerped(s, t)};
    if (TkMotion.reduced(context)) {
      _ease.value = 1;
    } else {
      _ease.forward(from: 0);
    }
    if (_hover != null && _hover! >= widget.xLabels.length) _hover = null;
  }

  (double, double) _lerped(ChartSeries s, double t) {
    final f = _from[s.id];
    if (f == null) return (s.opacity, s.width);
    return (f.$1 + (s.opacity - f.$1) * t, f.$2 + (s.width - f.$2) * t);
  }

  @override
  void dispose() {
    _draw.dispose();
    _ease.dispose();
    _focus.dispose();
    super.dispose();
  }

  double _padR(double width) {
    final labels = widget.series.where((s) => s.endLabel != null && s.opacity > .5);
    if (labels.isEmpty || width < 520) return 12;
    final longest = labels.map((s) => s.endLabel!.length).reduce(math.max);
    return math.min(90, 14 + longest * 6.6);
  }

  double _x(int i, double width) {
    final n = widget.xLabels.length;
    final plot = width - _padL - _padR(width);
    return n <= 1 ? _padL + plot / 2 : _padL + i * plot / (n - 1);
  }

  double _y(double v) => _padT + (widget.hi - v) / (widget.hi - widget.lo) * (widget.height - _padT - _padB);

  int _indexAt(double dx, double width) {
    final n = widget.xLabels.length;
    if (n <= 1) return 0;
    final plot = width - _padL - _padR(width);
    return ((dx - _padL) / (plot / (n - 1))).round().clamp(0, n - 1);
  }

  void _setHover(int? i) {
    if (i != _hover) setState(() => _hover = i);
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent e) {
    if (e is! KeyDownEvent && e is! KeyRepeatEvent) return KeyEventResult.ignored;
    final n = widget.xLabels.length;
    if (n == 0) return KeyEventResult.ignored;
    final cur = _hover ?? n - 1;
    final next = switch (e.logicalKey) {
      LogicalKeyboardKey.arrowLeft => math.max(0, cur - 1),
      LogicalKeyboardKey.arrowRight => math.min(n - 1, cur + 1),
      LogicalKeyboardKey.home => 0,
      LogicalKeyboardKey.end => n - 1,
      _ => null,
    };
    if (next == null) return KeyEventResult.ignored;
    _setHover(next);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      label: widget.semanticLabel,
      child: Focus(
        focusNode: _focus,
        onKeyEvent: _onKey,
        onFocusChange: (f) => setState(() {
          _focused = f;
          if (f) {
            _hover ??= widget.xLabels.isEmpty ? null : widget.xLabels.length - 1;
          } else {
            _hover = null;
          }
        }),
        child: LayoutBuilder(
          builder: (context, c) {
            final width = c.maxWidth;
            final hover = _hover;
            Widget? tip;
            if (hover != null && hover < widget.xLabels.length) {
              final focus = widget.series.where((s) => s.id == widget.focusSeries).firstOrNull;
              final fv = focus?.values[hover];
              final x = _x(hover, width);
              final y = fv == null ? widget.height / 3 : _y(fv);
              final rows = widget.tooltipRows(hover);
              final tipH = 34.0 + rows.length * 20;
              var left = x + 14;
              if (left + _tipW > width) left = x - 14 - _tipW;
              tip = Positioned(
                left: left.clamp(0, math.max(0, width - _tipW)),
                top: (y - 36).clamp(0, math.max(0, widget.height - tipH)),
                child: IgnorePointer(
                  child: ChartTip(title: widget.tooltipTitle(hover), rows: rows, width: _tipW),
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
                onTapDown: (d) {
                  _focus.requestFocus();
                  _setHover(_indexAt(d.localPosition.dx, width));
                },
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
                            animation: Listenable.merge([_draw, _ease]),
                            builder: (context, _) {
                              final t = Curves.easeOut.transform(_ease.value);
                              return CustomPaint(
                                painter: _LinePainter(
                                  series: widget.series,
                                  styles: {for (final s in widget.series) s.id: _lerped(s, t)},
                                  markers: widget.markers,
                                  xLabels: widget.xLabels,
                                  lo: widget.lo,
                                  hi: widget.hi,
                                  progress: TkMotion.easeOut.transform(_draw.value),
                                  hover: hover,
                                  focusSeries: widget.focusSeries,
                                  padL: _padL,
                                  padR: _padR(width),
                                  padT: _padT,
                                  padB: _padB,
                                  tk: tk,
                                ),
                              );
                            },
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

class _LinePainter extends CustomPainter {
  _LinePainter({
    required this.series,
    required this.styles,
    required this.markers,
    required this.xLabels,
    required this.lo,
    required this.hi,
    required this.progress,
    required this.hover,
    required this.focusSeries,
    required this.padL,
    required this.padR,
    required this.padT,
    required this.padB,
    required this.tk,
  });

  final List<ChartSeries> series;
  final Map<String, (double, double)> styles;
  final List<ChartMarker> markers;
  final List<String> xLabels;
  final double lo, hi, progress;
  final int? hover;
  final String focusSeries;
  final double padL, padR, padT, padB;
  final TarkloColors tk;

  late Size _size;

  double _x(int i) {
    final n = xLabels.length;
    final plot = _size.width - padL - padR;
    return n <= 1 ? padL + plot / 2 : padL + i * plot / (n - 1);
  }

  double _y(double v) => padT + (hi - v.clamp(lo, hi)) / (hi - lo) * (_size.height - padT - padB);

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

  @override
  void paint(Canvas canvas, Size size) {
    _size = size;
    final axis = TkType.mono(fontSize: 11, fontWeight: FontWeight.w500, color: tk.inkMuted);
    final grid = Paint()
      ..color = tk.rule
      ..strokeWidth = 1;
    for (final v in gridValues(lo, hi)) {
      final y = _y(v).roundToDouble() + .5;
      canvas.drawLine(Offset(padL, y), Offset(size.width - padR, y), grid);
      _text(canvas, '${v.round()}%', axis, Offset(padL - 8, y), align: TextAlign.right);
    }
    final plotW = size.width - padL - padR;
    for (final i in labelIndices(xLabels.length, plotW)) {
      _text(canvas, xLabels[i], axis, Offset(_x(i), size.height - padB / 2 + 2), align: TextAlign.center, maxWidth: 80);
    }

    // Lines wipe in from the left once.
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(0, 0, padL + (plotW + 12) * progress, size.height));
    for (final s in series) {
      final (opacity, width) = styles[s.id] ?? (s.opacity, s.width);
      if (opacity <= .01) continue;
      final path = Path();
      var pen = false;
      for (var i = 0; i < s.values.length && i < xLabels.length; i++) {
        final v = s.values[i];
        if (v == null) {
          if (!s.bridgeGaps) pen = false;
          continue;
        }
        final p = Offset(_x(i), _y(v));
        if (pen) {
          path.lineTo(p.dx, p.dy);
        } else {
          path.moveTo(p.dx, p.dy);
          pen = true;
        }
      }
      final paint = Paint()
        ..color = s.color.withValues(alpha: opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(s.dash == null ? path : dashPath(path, s.dash!), paint);
      if (s.points) {
        for (var i = 0; i < s.values.length && i < xLabels.length; i++) {
          final v = s.values[i];
          if (v == null) continue;
          _dot(canvas, Offset(_x(i), _y(v)), s.color.withValues(alpha: opacity), 4.5);
        }
      }
    }
    for (final m in markers) {
      if (m.index >= xLabels.length) continue;
      final c = Offset(_x(m.index), _y(lo));
      canvas.drawCircle(c, 5, Paint()..color = tk.paperRaised);
      canvas.drawCircle(
        c,
        4.5,
        Paint()
          ..color = m.color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
    canvas.restore();

    _endLabels(canvas);

    final h = hover;
    if (h == null) return;
    final x = _x(h);
    final cross = Paint()
      ..color = tk.ink.withValues(alpha: .45)
      ..strokeWidth = 1;
    canvas.drawPath(
      dashPath(
        Path()
          ..moveTo(x, padT)
          ..lineTo(x, size.height - padB),
        const [3, 3],
      ),
      cross..style = PaintingStyle.stroke,
    );
    for (final s in series) {
      final (opacity, _) = styles[s.id] ?? (s.opacity, s.width);
      if (h >= s.values.length || s.values[h] == null || opacity < .5) continue;
      final focus = s.id == focusSeries;
      final c = Offset(x, _y(s.values[h]!));
      if (focus) {
        canvas.drawCircle(c, 6, Paint()..color = tk.paperRaised);
        canvas.drawCircle(
          c,
          5,
          Paint()
            ..color = s.color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.5,
        );
      } else {
        _dot(canvas, c, s.color, 3.5);
      }
    }
  }

  /// A filled dot with a 2px surface ring.
  void _dot(Canvas canvas, Offset c, Color color, double r) {
    canvas.drawCircle(c, r + 2, Paint()..color = tk.paperRaised);
    canvas.drawCircle(c, r, Paint()..color = color);
  }

  void _endLabels(Canvas canvas) {
    if (padR < 20 || progress < .98) return;
    final labels = <(double, String, bool)>[];
    for (final s in series) {
      final (opacity, _) = styles[s.id] ?? (s.opacity, s.width);
      if (s.endLabel == null || opacity <= .5) continue;
      for (var i = math.min(s.values.length, xLabels.length) - 1; i >= 0; i--) {
        final v = s.values[i];
        if (v == null) continue;
        labels.add((_y(v), s.endLabel!, s.id == focusSeries));
        break;
      }
    }
    labels.sort((a, b) => a.$1.compareTo(b.$1));
    for (var i = 1; i < labels.length; i++) {
      // Converging lines: leave identity to the legend and the tooltip.
      if (labels[i].$1 - labels[i - 1].$1 < 14) return;
    }
    for (final l in labels) {
      _text(
        canvas,
        l.$2,
        TkType.sans(fontSize: 11.5, fontWeight: l.$3 ? FontWeight.w600 : FontWeight.w500, color: l.$3 ? tk.ink : tk.inkMuted),
        Offset(_size.width - padR + 8, l.$1),
        maxWidth: padR - 10,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _LinePainter old) => true;
}
