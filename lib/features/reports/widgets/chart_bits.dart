// Small chart pieces shared by the Reports charts: the class pens, line keys, dashed paths,
// the sparkline and the ink tooltip.

import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

/// The pen a class's line is drawn with. Colour follows the class (its place in the
/// teacher's class list), never its rank. Three pens validated for colour-blind separation
/// (cobalt, coral-ink, mint-ink); classes 4–9 reuse them with a dash so identity never rests
/// on colour alone. Past nine, lines fall back to a quiet rule colour.
class ClassPen {
  const ClassPen(this.color, this.dash);

  final Color color;
  final List<double>? dash;

  static ClassPen of(int index, TarkloColors tk) {
    if (index < 0 || index >= 9) return ClassPen(tk.ruleStrong, null);
    final color = [tk.cobalt, tk.coralInk, tk.mintInk][index % 3];
    const dashes = <List<double>?>[
      null,
      [7, 4],
      [2, 3.5],
    ];
    return ClassPen(color, dashes[index ~/ 3]);
  }
}

/// A short stroke in a series' colour (legends and tooltip rows key lines with lines).
class LineKey extends StatelessWidget {
  const LineKey({super.key, required this.color, this.dash, this.width = 16, this.thickness = 3});

  final Color color;
  final List<double>? dash;
  final double width;
  final double thickness;

  @override
  Widget build(BuildContext context) => CustomPaint(size: Size(width, thickness + 2), painter: _KeyPainter(color, dash, thickness));
}

class _KeyPainter extends CustomPainter {
  _KeyPainter(this.color, this.dash, this.thickness);
  final Color color;
  final List<double>? dash;
  final double thickness;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    final path = Path()
      ..moveTo(thickness / 2, y)
      ..lineTo(size.width - thickness / 2, y);
    final p = Paint()
      ..color = color
      ..strokeWidth = thickness
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    canvas.drawPath(dash == null ? path : dashPath(path, dash!), p);
  }

  @override
  bool shouldRepaint(covariant _KeyPainter old) => old.color != color || old.dash != dash || old.thickness != thickness;
}

/// [source] cut into dashes following [pattern] (on, off, on, off…).
Path dashPath(Path source, List<double> pattern) {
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

/// A tiny trend line (the last few marked pieces of work), ink-muted with an end dot.
class Sparkline extends StatelessWidget {
  const Sparkline({super.key, required this.values, this.width = 80, this.height = 24});

  final List<double> values;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return CustomPaint(size: Size(width, height), painter: _SparkPainter(values, tk.inkMuted));
  }
}

class _SparkPainter extends CustomPainter {
  _SparkPainter(this.values, this.color);
  final List<double> values;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    var lo = values.reduce((a, b) => a < b ? a : b) - 2, hi = values.reduce((a, b) => a > b ? a : b) + 2;
    if (hi - lo < 8) {
      final mid = (hi + lo) / 2;
      lo = mid - 4;
      hi = mid + 4;
    }
    Offset at(int i) =>
        Offset(values.length == 1 ? size.width / 2 : 3 + i * (size.width - 6) / (values.length - 1), size.height - 3 - (values[i] - lo) / (hi - lo) * (size.height - 6));
    final path = Path()..moveTo(at(0).dx, at(0).dy);
    for (var i = 1; i < values.length; i++) {
      path.lineTo(at(i).dx, at(i).dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.75
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawCircle(at(values.length - 1), 2.5, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _SparkPainter old) => old.values != values || old.color != color;
}

/// One row of a chart tooltip: the value leads, the series name follows.
class TipRow {
  const TipRow({required this.label, required this.value, this.color, this.dash});

  final String label;
  final String value;
  final Color? color;
  final List<double>? dash;
}

/// The ink tooltip used on every chart.
class ChartTip extends StatelessWidget {
  const ChartTip({super.key, required this.title, required this.rows, this.width = 200});

  final String title;
  final List<TipRow> rows;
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
            title,
            style: TkType.sans(fontSize: 11, fontWeight: FontWeight.w500, color: tk.paper.withValues(alpha: .72)),
          ),
          const SizedBox(height: 2),
          for (final r in rows)
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Row(
                children: [
                  if (r.color != null) ...[LineKey(color: r.color!, dash: r.dash, width: 12, thickness: 2.5), const SizedBox(width: 6)],
                  Expanded(
                    child: Text(
                      r.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 12, color: tk.paper.withValues(alpha: .8)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    r.value,
                    style: TkType.mono(fontSize: 12.5, fontWeight: FontWeight.w600, color: tk.paper),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
