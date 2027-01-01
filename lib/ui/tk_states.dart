import 'dart:math' as math;

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../i18n/app_locale.dart';
import '../theme/tarklo_theme.dart';
import 'tk_buttons.dart';
import 'tk_motion.dart';

/// A quiet loading state: a small cobalt spinner and an optional line ("Loading your classes…").
class TkLoading extends StatelessWidget {
  const TkLoading({super.key, this.label, this.padding = const EdgeInsets.all(48)});

  final String? label;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: padding,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5, color: tk.actionInk)),
            if (label != null) ...[const SizedBox(height: 12), Text(label!, style: TkType.sans(fontSize: 14, color: tk.inkMuted))],
          ],
        ),
      ),
    );
  }
}

/// Says what happened and what to do next, with Try again.
class TkErrorState extends StatelessWidget {
  const TkErrorState({super.key, required this.message, this.onRetry, this.padding = const EdgeInsets.all(40)});

  final String message;
  final VoidCallback? onRetry;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: padding,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.circleAlert, size: 24, color: tk.danger),
              const SizedBox(height: 10),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TkType.sans(fontSize: 15, color: tk.ink),
              ),
              if (onRetry != null) ...[
                const SizedBox(height: 14),
                TkButton(label: context.t.common.ui.tryAgain, icon: LucideIcons.refreshCw, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: onRetry),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// An empty state: a title, a line, and the one action that fills it.
class TkEmptyState extends StatelessWidget {
  const TkEmptyState({super.key, required this.title, this.body, this.action, this.art, this.padding = const EdgeInsets.all(40)});

  final String title;
  final String? body;
  final Widget? action;

  /// An icon or mascot above the title.
  final Widget? art;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: padding,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (art != null) ...[art!, const SizedBox(height: 14)],
              Text(
                title,
                textAlign: TextAlign.center,
                style: TkType.display(fontSize: 22, color: tk.ink),
              ),
              if (body != null) ...[
                const SizedBox(height: 6),
                Text(
                  body!,
                  textAlign: TextAlign.center,
                  style: TkType.sans(fontSize: 15, color: tk.inkMuted),
                ),
              ],
              if (action != null) ...[const SizedBox(height: 16), action!],
            ],
          ),
        ),
      ),
    );
  }
}

/// A progress ring that draws itself in once (mint-ink on a paper-sunk track).
class TkProgressRing extends StatelessWidget {
  const TkProgressRing({super.key, required this.value, this.size = 76, this.stroke = 10, this.color, this.track, this.center});

  /// 0..1
  final double value;
  final double size;
  final double stroke;
  final Color? color;
  final Color? track;
  final Widget? center;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: TkMotion.reduced(context) ? value : 0, end: value.clamp(0, 1)),
      duration: TkMotion.of(context, const Duration(milliseconds: 900)),
      curve: TkMotion.easeOut,
      builder: (context, v, _) => SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(size: Size.square(size), painter: _RingPainter(v, stroke, color ?? tk.mintInk, track ?? tk.paperSunk)),
            ?center,
          ],
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.v, this.stroke, this.color, this.track);
  final double v, stroke;
  final Color color, track;

  @override
  void paint(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(stroke / 2, stroke / 2, size.width - stroke, size.height - stroke);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = track;
    canvas.drawArc(r, 0, math.pi * 2, false, base);
    if (v > 0) {
      canvas.drawArc(
        r,
        -math.pi / 2,
        math.pi * 2 * v,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..strokeCap = StrokeCap.round
          ..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => old.v != v || old.color != color || old.track != track;
}

/// A thin horizontal meter that grows in once (hand-in bars, averages).
class TkMeter extends StatelessWidget {
  const TkMeter({super.key, required this.value, this.height = 6, this.color, this.track, this.width});

  /// 0..1
  final double value;
  final double height;
  final Color? color;
  final Color? track;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(TkSize.radiusPill),
        child: ColoredBox(
          color: track ?? tk.paperSunk,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: TkMotion.reduced(context) ? value : 0, end: value.clamp(0, 1)),
            duration: TkMotion.of(context, const Duration(milliseconds: 700)),
            curve: TkMotion.spring,
            builder: (context, v, _) => FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: v.clamp(0, 1),
              child: ColoredBox(color: color ?? tk.action),
            ),
          ),
        ),
      ),
    );
  }
}

/// Formats a pct (0–100) for display: "64%" or "–" when null.
String tkPct(double? v) => v == null ? '–' : '${v.round()}%';

/// Formats marks: 2 → "2", 1.5 → "1.5".
String tkMarks(num v) => v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);
