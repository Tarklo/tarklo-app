// Small parts the landing page sections share: the page scope (scroll + section links),
// the scroll-triggered entrance, the hover loop, hover lift, the large CTA buttons and the
// variable tag that flips when its value changes.
//
// Everything honours reduced motion through TkMotion.

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui/ui.dart';
import '../landing_content.dart';

/// What every section can reach: the page's scroll position and the section links.
class LandingScope extends InheritedWidget {
  const LandingScope({super.key, required this.scroll, required this.scrollTo, required this.signIn, required this.getStarted, required super.child});

  final ScrollController scroll;

  /// Scrolls to a section, or to the top when null.
  final void Function(LandingSection? section) scrollTo;
  final VoidCallback signIn;
  final VoidCallback getStarted;

  static LandingScope? maybeOf(BuildContext context) => context.dependOnInheritedWidgetOfExactType<LandingScope>();

  @override
  bool updateShouldNotify(LandingScope old) => old.scroll != scroll || old.scrollTo != scrollTo || old.signIn != signIn || old.getStarted != getStarted;
}

/// Adds Mukta as the fallback for Devanagari text (brand book: load it only where needed).
TextStyle withIndic(TextStyle s) {
  final mukta = GoogleFonts.mukta(fontWeight: s.fontWeight).fontFamily;
  return s.copyWith(fontFamilyFallback: [...?s.fontFamilyFallback, ?mukta]);
}

bool landingEvening(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

/// A mascot SVG in the right variant for the theme.
class LandingMascot extends StatelessWidget {
  const LandingMascot.folio(FolioMood mood, {super.key, required this.size}) : _folio = mood, _doodle = null;
  const LandingMascot.doodle(DoodleMood mood, {super.key, required this.size}) : _doodle = mood, _folio = null;

  final FolioMood? _folio;
  final DoodleMood? _doodle;
  final double size;

  @override
  Widget build(BuildContext context) {
    final evening = landingEvening(context);
    final asset = _folio != null ? TkMascots.folio(_folio, evening: evening) : TkMascots.doodle(_doodle!, evening: evening);
    return SvgPicture.asset(asset, width: size, height: size, excludeFromSemantics: true);
  }
}

/// The width the section content gets: the 1280 frame less its gutters.
double landingContentWidth(double screen) => math.min(screen, 1280) - 2 * (screen < 720 ? 16 : 40);

/// Fades in and rises 24px once the block is at least [threshold] visible, [index] × 80ms
/// after its neighbours. [onReveal] runs at that moment even with reduced motion, which
/// shows the block at once.
class LandingReveal extends StatefulWidget {
  const LandingReveal({super.key, required this.child, this.index = 0, this.threshold = .15, this.onReveal, this.animate = true, this.offset = 24});

  final Widget child;
  final int index;
  final double threshold;
  final VoidCallback? onReveal;
  final bool animate;
  final double offset;

  @override
  State<LandingReveal> createState() => _LandingRevealState();
}

class _LandingRevealState extends State<LandingReveal> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
  ScrollController? _scroll;
  bool _revealed = false;
  Timer? _delay;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    MediaQuery.sizeOf(context); // re-check after a resize
    final scroll = LandingScope.maybeOf(context)?.scroll;
    if (scroll != _scroll) {
      _scroll?.removeListener(_check);
      _scroll = scroll;
      if (!_revealed) _scroll?.addListener(_check);
    }
    if (_revealed && TkMotion.reduced(context)) _c.value = 1;
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_revealed || !mounted) return;
    if (_scroll == null) return _reveal();
    final box = context.findRenderObject() as RenderBox?;
    final viewBox = Scrollable.maybeOf(context)?.context.findRenderObject() as RenderBox?;
    if (box == null || viewBox == null || !box.attached || !box.hasSize || !viewBox.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final viewTop = viewBox.localToGlobal(Offset.zero).dy;
    final h = box.size.height, viewH = viewBox.size.height;
    final overlap = math.min(top + h, viewTop + viewH) - math.max(top, viewTop);
    final needed = h == 0 ? 0.0 : widget.threshold * math.min(h, viewH);
    if (overlap > 0 && overlap >= needed) _reveal();
  }

  void _reveal() {
    _revealed = true;
    _scroll?.removeListener(_check);
    widget.onReveal?.call();
    if (!widget.animate || TkMotion.reduced(context)) {
      _c.value = 1;
      return;
    }
    _delay = Timer(Duration(milliseconds: 80 * widget.index), () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _delay?.cancel();
    _scroll?.removeListener(_check);
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.animate) return widget.child;
    final fade = CurvedAnimation(
      parent: _c,
      curve: const Interval(0, 600 / 700, curve: TkMotion.easeOut),
    );
    final rise = CurvedAnimation(parent: _c, curve: TkMotion.easeOut);
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) => Opacity(
        opacity: fade.value,
        child: Transform.translate(offset: Offset(0, widget.offset * (1 - rise.value)), child: child),
      ),
      child: widget.child,
    );
  }
}

/// A slow hover loop: rises [amplitude] px and settles every [period]. No loop with reduced motion.
class LandingBob extends StatefulWidget {
  const LandingBob({super.key, required this.child, this.period = const Duration(milliseconds: 3200), this.amplitude = 8, this.phase = 0, this.delay = Duration.zero});

  final Widget child;
  final Duration period;
  final double amplitude;

  /// 0..1, where in the loop it starts.
  final double phase;
  final Duration delay;

  @override
  State<LandingBob> createState() => _LandingBobState();
}

class _LandingBobState extends State<LandingBob> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.period);
  Timer? _start;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _start?.cancel();
    if (TkMotion.reduced(context)) {
      _c.stop();
      _c.value = 0;
      return;
    }
    if (_c.isAnimating) return;
    _start = Timer(widget.delay, () {
      if (mounted) _c.repeat();
    });
  }

  @override
  void dispose() {
    _start?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) {
        final running = _c.isAnimating;
        final t = running ? (_c.value + widget.phase) % 1 : 0.0;
        final dy = -widget.amplitude * (1 - math.cos(2 * math.pi * t)) / 2;
        return Transform.translate(offset: Offset(0, dy), child: child);
      },
      child: widget.child,
    );
  }
}

/// Tracks the pointer for decorative hover (lifts, fans) on things that aren't controls.
class LandingHover extends StatefulWidget {
  const LandingHover({super.key, required this.builder});

  final Widget Function(BuildContext context, bool hovered) builder;

  @override
  State<LandingHover> createState() => _LandingHoverState();
}

class _LandingHoverState extends State<LandingHover> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(onEnter: (_) => setState(() => _hover = true), onExit: (_) => setState(() => _hover = false), child: widget.builder(context, _hover));
  }
}

/// A block or card that lifts [lift] px with a soft shadow on hover (How it works, bento).
class LandingLift extends StatelessWidget {
  const LandingLift({super.key, required this.builder, this.lift = 4, this.radius = 24});

  final Widget Function(BuildContext context, bool hovered) builder;
  final double lift;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return LandingHover(
      builder: (context, hovered) => AnimatedContainer(
        duration: TkMotion.of(context, const Duration(milliseconds: 220)),
        curve: TkMotion.easeOut,
        transform: Matrix4.translationValues(0, hovered ? -lift : 0, 0),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius), boxShadow: hovered ? TkShadow.float(context) : const []),
        child: builder(context, hovered),
      ),
    );
  }
}

enum LandingCtaStyle {
  /// Cobalt fill: Get started.
  primary,

  /// Raised paper with a rule-strong outline: See how it works.
  outline,

  /// On-cobalt fill with cobalt text, inside the cobalt closing card.
  onCobalt,

  /// On-cobalt outline, inside the cobalt closing card.
  ghostOnCobalt,
}

/// The landing page's buttons. [large] is the 56px hero size. A trailing arrow nudges
/// 3px on hover.
class LandingCta extends StatelessWidget {
  const LandingCta({super.key, required this.label, required this.onPressed, this.style = LandingCtaStyle.primary, this.icon, this.arrow = false, this.large = true});

  final String label;
  final VoidCallback onPressed;
  final LandingCtaStyle style;
  final IconData? icon;
  final bool arrow;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final h = large ? 56.0 : 42.0;
    return TkPressable(
      onTap: onPressed,
      semanticLabel: label,
      builder: (context, s) {
        final (Color bg, Color fg, Color border, List<BoxShadow> shadow) = switch (style) {
          LandingCtaStyle.primary => (
            s.hovered ? tk.cobaltStrong : tk.cobalt,
            tk.onCobalt,
            Colors.transparent,
            s.hovered ? [BoxShadow(color: tk.cobalt.withValues(alpha: .28), blurRadius: 20, offset: const Offset(0, 8))] : const <BoxShadow>[],
          ),
          LandingCtaStyle.outline => (s.hovered ? tk.paperSunk : tk.paperRaised, tk.ink, tk.ruleStrong, const <BoxShadow>[]),
          LandingCtaStyle.onCobalt => (
            tk.onCobalt,
            tk.cobalt,
            Colors.transparent,
            s.hovered ? [BoxShadow(color: Tk.ink.withValues(alpha: .2), blurRadius: 24, offset: const Offset(0, 10))] : const <BoxShadow>[],
          ),
          LandingCtaStyle.ghostOnCobalt => (tk.onCobalt.withValues(alpha: s.hovered ? .12 : 0), tk.onCobalt, tk.onCobalt, const <BoxShadow>[]),
        };
        return AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          curve: TkMotion.easeOut,
          height: h,
          padding: EdgeInsets.symmetric(horizontal: large ? 28 : 18),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(TkSize.radiusPill),
            border: Border.all(color: border, width: 1.5),
            boxShadow: shadow,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 18, color: fg), const SizedBox(width: 8)],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.sans(fontSize: large ? 17 : 15, fontWeight: FontWeight.w600, color: fg),
                ),
              ),
              if (arrow) ...[
                const SizedBox(width: 8),
                AnimatedContainer(
                  duration: TkMotion.of(context, const Duration(milliseconds: 180)),
                  curve: TkMotion.easeOut,
                  transform: Matrix4.translationValues(s.hovered ? 3 : 0, 0, 0),
                  child: Icon(LucideIcons.arrowRight, size: 18, color: fg),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

/// A template variable in mono, `cobalt` on `cobalt-soft` by default. When [value]
/// changes it flips: lifts 6px and dims, swaps the text at 160ms, and settles on a spring.
class VarChip extends StatefulWidget {
  const VarChip(
    this.value, {
    super.key,
    this.fontSize = 15,
    this.background,
    this.foreground,
    this.minWidth = 0,
    this.padding = const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
  });

  final String value;
  final double fontSize;
  final Color? background;
  final Color? foreground;
  final double minWidth;
  final EdgeInsetsGeometry padding;

  @override
  State<VarChip> createState() => _VarChipState();
}

class _VarChipState extends State<VarChip> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
  late String _shown = widget.value;
  Timer? _swap;

  @override
  void didUpdateWidget(covariant VarChip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value == widget.value) return;
    _swap?.cancel();
    if (TkMotion.reduced(context)) {
      _shown = widget.value;
      return;
    }
    _c.forward(from: 0);
    _swap = Timer(const Duration(milliseconds: 160), () {
      if (mounted) setState(() => _shown = widget.value);
    });
  }

  @override
  void dispose() {
    _swap?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) {
        // 0 → 40%: up 6px and down to .2 opacity; 40% → 100%: back, on the spring.
        final t = _c.value;
        final double k = t <= .4 ? TkMotion.easeOut.transform(t / .4) : 1 - TkMotion.spring.transform((t - .4) / .6);
        return Opacity(
          opacity: (1 - .8 * k).clamp(0, 1),
          child: Transform.translate(offset: Offset(0, -6 * k), child: child),
        );
      },
      child: Container(
        constraints: BoxConstraints(minWidth: widget.minWidth),
        padding: widget.padding,
        decoration: BoxDecoration(color: widget.background ?? tk.cobaltSoft, borderRadius: BorderRadius.circular(6)),
        child: Text(
          _shown,
          textAlign: TextAlign.center,
          style: TkType.mono(fontSize: widget.fontSize, color: widget.foreground ?? tk.cobalt).copyWith(height: 1.35),
        ),
      ),
    );
  }
}

/// A section's heading block: overline, Bricolage headline and an optional line under it.
class LandingSectionHead extends StatelessWidget {
  const LandingSectionHead({super.key, required this.overline, required this.title, this.lede, required this.width});

  final String overline;
  final String title;
  final String? lede;

  /// The content width, to scale the headline.
  final double width;

  static double titleSize(double width) => (width * .047).clamp(32, 56).toDouble();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TkOverline(overline, color: tk.cobalt),
          const SizedBox(height: 14),
          Semantics(
            header: true,
            child: Text(
              title,
              style: TkType.display(fontSize: titleSize(width), color: tk.ink).copyWith(height: 1.04),
            ),
          ),
          if (lede != null) ...[
            const SizedBox(height: 18),
            Text(
              lede!,
              style: TkType.sans(fontSize: width < 600 ? 17 : 19, color: tk.inkMuted).copyWith(height: 30 / 19),
            ),
          ],
        ],
      ),
    );
  }
}

/// Paints ruled exercise-book lines (and an optional margin line) over a ground.
class LandingRulePainter extends CustomPainter {
  LandingRulePainter({required this.line, required this.gap, this.start = 0, this.margin, this.marginX = 44});

  final Color line;
  final double gap;
  final double start;
  final Color? margin;
  final double marginX;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = line
      ..strokeWidth = 1;
    for (var y = start; y < size.height; y += gap) {
      if (y < 0) continue;
      canvas.drawLine(Offset(0, y + .5), Offset(size.width, y + .5), p);
    }
    if (margin != null) canvas.drawRect(Rect.fromLTWH(marginX, 0, 2, size.height), Paint()..color = margin!);
  }

  @override
  bool shouldRepaint(covariant LandingRulePainter old) => old.line != line || old.gap != gap || old.start != start || old.margin != margin || old.marginX != marginX;
}

/// A row whose children share the tallest one's height. Unlike IntrinsicHeight + Row it
/// measures children by really laying them out, so a title that wraps to two lines can't
/// leave a block shorter than its content.
class LandingEqualHeightRow extends MultiChildRenderObjectWidget {
  const LandingEqualHeightRow({super.key, required this.gap, required this.flexes, required super.children});

  final double gap;
  final List<int> flexes;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderEqualHeightRow(gap, flexes);

  @override
  void updateRenderObject(BuildContext context, covariant RenderObject renderObject) {
    (renderObject as _RenderEqualHeightRow)
      ..gap = gap
      ..flexes = flexes;
  }
}

class _RenderEqualHeightRow extends RenderBox
    with ContainerRenderObjectMixin<RenderBox, ContainerBoxParentData<RenderBox>>, RenderBoxContainerDefaultsMixin<RenderBox, ContainerBoxParentData<RenderBox>> {
  _RenderEqualHeightRow(this._gap, this._flexes);

  double _gap;
  List<int> _flexes;

  set gap(double v) {
    if (v == _gap) return;
    _gap = v;
    markNeedsLayout();
  }

  set flexes(List<int> v) {
    if (listEquals(v, _flexes)) return;
    _flexes = v;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! MultiChildLayoutParentData) child.parentData = MultiChildLayoutParentData();
  }

  List<double> _widths(double maxWidth) {
    final total = _flexes.fold<int>(0, (a, b) => a + b);
    final free = maxWidth - _gap * (_flexes.length - 1);
    return [for (final f in _flexes) free * f / total];
  }

  @override
  void performLayout() {
    final widths = _widths(constraints.maxWidth);
    var height = 0.0;
    var i = 0;
    for (var c = firstChild; c != null; c = childAfter(c), i++) {
      c.layout(BoxConstraints.tightFor(width: widths[i]), parentUsesSize: true);
      height = math.max(height, c.size.height);
    }
    var x = 0.0;
    i = 0;
    for (var c = firstChild; c != null; c = childAfter(c), i++) {
      if (c.size.height != height) c.layout(BoxConstraints.tight(Size(widths[i], height)), parentUsesSize: true);
      (c.parentData! as ContainerBoxParentData<RenderBox>).offset = Offset(x, 0);
      x += widths[i] + _gap;
    }
    size = constraints.constrain(Size(constraints.maxWidth, height));
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) => defaultHitTestChildren(result, position: position);

  @override
  void paint(PaintingContext context, Offset offset) => defaultPaint(context, offset);
}
