import 'dart:math' as math;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import 'package:tarklo/i18n/app_locale.dart';
import 'auth_bits.dart';

bool _evening(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

/// The Tarklo lockup in the right ink for the theme.
class AuthLockup extends StatelessWidget {
  const AuthLockup({super.key, this.height = 36});

  final double height;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(_evening(context) ? TkAssets.lockupEvening : TkAssets.lockup, height: height, semanticsLabel: 'Tarklo'); // i18n-ignore
}

/// The left half on desktop: an exercise-book page with the lockup, the tagline with its
/// marigold highlighter stroke, and Zuro and Pilo side by side.
class ExerciseBookPanel extends StatelessWidget {
  const ExerciseBookPanel({super.key, required this.lang, required this.play});

  final AppLocale lang;

  /// Play the entrance (first arrival only).
  final bool play;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final t = lang.strings;
    final heroStyle = lang.script(
      TkType.display(fontSize: lang == AppLocale.ta ? 40 : 56, color: tk.ink).copyWith(
        height: switch (lang) {
          AppLocale.ta => 1.25,
          AppLocale.hi || AppLocale.mr => 1.2,
          AppLocale.en => 1.05,
        },
      ),
    );
    return Rise(
      play: play,
      delay: 0,
      duration: 520,
      child: TkRuledPaper(
        marginX: 64,
        lineGap: 40,
        radius: 28,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(96, 40, 48, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AuthLockup(),
              // The tagline takes the room between the lockup and the two AIs, and scales
              // down rather than overflow on short windows or long translations.
              Expanded(
                child: LayoutBuilder(
                  builder: (context, box) => Padding(
                    padding: EdgeInsets.only(top: box.maxHeight > 420 ? 72 : 32, bottom: 24),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.topLeft,
                        child: SizedBox(
                          width: math.min(box.maxWidth, 390),
                          child: Swap(
                            id: lang,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                HighlightHeadline(pre: t.auth.hero.pre, mark: t.auth.hero.mark, post: t.auth.hero.post, style: heroStyle, draw: play),
                                const SizedBox(height: 20),
                                Text(
                                  t.auth.hero.sub,
                                  style: lang.script(TkType.sans(fontSize: 18, color: tk.inkMuted).copyWith(height: 28 / 18)),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              LayoutBuilder(
                builder: (context, c) {
                  final zuro = _AiCard(name: 'Zuro', caption: t.auth.hero.zuroCap, zuro: true, lang: lang); // i18n-ignore
                  final pilo = _AiCard(name: 'Pilo', caption: t.auth.hero.piloCap, zuro: false, lang: lang); // i18n-ignore
                  if (c.maxWidth < 440) return Column(children: [zuro, const SizedBox(height: 12), pilo]);
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: zuro),
                      const SizedBox(width: 16),
                      Expanded(child: pilo),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A headline with a marigold highlighter stroke behind [mark] (62–88% of the line box,
/// across line breaks). With [draw] the stroke draws itself in once.
class HighlightHeadline extends StatelessWidget {
  const HighlightHeadline({super.key, required this.pre, required this.mark, required this.post, required this.style, this.maxWidth = double.infinity, this.draw = false});

  final String pre, mark, post;
  final TextStyle style;
  final double maxWidth;
  final bool draw;

  @override
  Widget build(BuildContext context) {
    final span = TextSpan(style: style, text: '$pre$mark$post');
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    final color = context.tk.marigold;
    return LayoutBuilder(
      builder: (context, c) {
        final width = math.min(c.maxWidth, maxWidth);
        final painter = TextPainter(text: span, textDirection: direction, textScaler: scaler)..layout(maxWidth: width);
        final boxes = painter.getBoxesForSelection(TextSelection(baseOffset: pre.length, extentOffset: pre.length + mark.length));
        painter.dispose();
        return SizedBox(
          width: width,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: draw && !TkMotion.reduced(context) ? 0 : 1, end: 1),
            duration: TkMotion.of(context, const Duration(milliseconds: 900)),
            curve: const Interval(.45, 1, curve: TkMotion.easeOut),
            builder: (context, v, child) => CustomPaint(
              painter: _HighlightPainter(boxes: boxes, color: color, progress: v),
              child: child,
            ),
            child: RichText(text: span, textScaler: scaler, textDirection: direction),
          ),
        );
      },
    );
  }
}

class _HighlightPainter extends CustomPainter {
  _HighlightPainter({required this.boxes, required this.color, required this.progress});

  final List<TextBox> boxes;
  final Color color;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final total = boxes.fold<double>(0, (sum, b) => sum + (b.right - b.left) + 4);
    var budget = total * progress;
    final paint = Paint()..color = color;
    for (final b in boxes) {
      if (budget <= 0) break;
      final h = b.bottom - b.top;
      final w = math.min(budget, (b.right - b.left) + 4);
      canvas.drawRect(Rect.fromLTWH(b.left - 2, b.top + h * .62, w, h * .26), paint);
      budget -= w;
    }
  }

  @override
  bool shouldRepaint(covariant _HighlightPainter old) => old.progress != progress || old.color != color || old.boxes != boxes;
}

/// Zuro on its marigold block, Pilo on a cobalt-soft one. Lifts 3px on hover.
class _AiCard extends StatefulWidget {
  const _AiCard({required this.name, required this.caption, required this.zuro, required this.lang});

  final String name;
  final String caption;
  final bool zuro;
  final AppLocale lang;

  @override
  State<_AiCard> createState() => _AiCardState();
}

class _AiCardState extends State<_AiCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final evening = _evening(context);
    final zuro = widget.zuro;
    final lang = widget.lang;
    final asset = zuro ? TkMascots.zuro(ZuroMood.ready, evening: evening) : TkMascots.pilo(PiloMood.hello, evening: evening);
    Widget mascot = SvgPicture.asset(asset, width: zuro ? 68 : 76, height: zuro ? 68 : 76);
    if (zuro) {
      mascot = Container(
        width: 76,
        height: 76,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: tk.paperRaised, shape: BoxShape.circle),
        child: mascot,
      );
    }
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: TkMotion.of(context, const Duration(milliseconds: 200)),
        curve: TkMotion.easeOut,
        transform: Matrix4.translationValues(0, _hover ? -3 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: zuro ? tk.marigold : tk.cobaltSoft,
          borderRadius: BorderRadius.circular(22),
          boxShadow: _hover ? [BoxShadow(color: Tk.ink.withValues(alpha: .10), blurRadius: 24, offset: const Offset(0, 10))] : const [],
        ),
        child: Row(
          children: [
            ExcludeSemantics(
              child: Bob(phase: zuro ? 0 : .5, child: mascot),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.name, style: TkType.display(fontSize: 22, color: zuro ? tk.onMarigold : tk.ink)),
                  SwapText(
                    widget.caption,
                    style: lang.script(TkType.sans(fontSize: lang == AppLocale.ta ? 13 : 14, color: zuro ? tk.onMarigoldMuted : tk.inkMuted).copyWith(height: 20 / 14)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A gentle 3px bob (3.2 s). The phase follows the wall clock so a step change, which
/// builds a new page, doesn't restart it. No loop with reduced motion.
class Bob extends StatefulWidget {
  const Bob({super.key, required this.child, this.phase = 0});

  final Widget child;

  /// 0..1 offset into the loop.
  final double phase;

  @override
  State<Bob> createState() => _BobState();
}

class _BobState extends State<Bob> with SingleTickerProviderStateMixin {
  static const _period = 3200;
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: _period),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (TkMotion.reduced(context)) {
      _c.stop();
      _c.value = 0;
      return;
    }
    if (_c.isAnimating) return;
    final ms = DateTime.now().millisecondsSinceEpoch % _period;
    _c.value = (ms / _period + widget.phase) % 1;
    _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) {
        // ease-in-out up and back: -3px at the middle of the loop.
        final y = -3 * (1 - math.cos(_c.value * 2 * math.pi)) / 2;
        return Transform.translate(offset: Offset(0, y), child: child);
      },
      child: widget.child,
    );
  }
}
