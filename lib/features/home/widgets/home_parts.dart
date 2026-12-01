import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../ui/ui.dart';

/// Draws something in once after [delay]: rings, the highlighter, week bars, the mark stamp.
/// [builder] gets the eased progress (0..1, the spring may overshoot a little). With reduced
/// motion it starts at 1.
class HomeDraw extends StatefulWidget {
  const HomeDraw({super.key, required this.builder, this.delay = Duration.zero, this.duration = const Duration(milliseconds: 700), this.curve = TkMotion.easeOut, this.child});

  final Widget Function(BuildContext context, double t, Widget? child) builder;
  final Duration delay;
  final Duration duration;
  final Curve curve;
  final Widget? child;

  @override
  State<HomeDraw> createState() => _HomeDrawState();
}

class _HomeDrawState extends State<HomeDraw> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.duration);
  late final CurvedAnimation _a = CurvedAnimation(parent: _c, curve: widget.curve);
  Timer? _timer;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (TkMotion.reduced(context)) {
      _c.value = 1;
    } else if (widget.delay == Duration.zero) {
      _c.forward();
    } else {
      _timer = Timer(widget.delay, () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _a.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(animation: _a, builder: (context, child) => widget.builder(context, _a.value, child), child: widget.child);
}

enum OnBlockButtonStyle {
  /// The block's own ink as the fill, the block colour as the text ("Start marking" on cobalt).
  invert,

  /// Outlined in the block's ink ("Later").
  outline,
}

/// A pill button that sits on a solid pen block (cobalt). [ink] is the block's `on-*` token and
/// [ground] the block colour. Hover lifts a shadow or tints, press scales to 0.96, and focus
/// shows an [ink] halo that reads on the block (the kit's cobalt ring would vanish on cobalt).
class OnBlockButton extends StatelessWidget {
  const OnBlockButton({super.key, required this.label, required this.onPressed, required this.ink, required this.ground, this.icon, this.style = OnBlockButtonStyle.invert});

  final String label;
  final VoidCallback? onPressed;
  final Color ink;
  final Color ground;
  final IconData? icon;
  final OnBlockButtonStyle style;

  @override
  Widget build(BuildContext context) {
    final invert = style == OnBlockButtonStyle.invert;
    return TkPressable(
      onTap: onPressed,
      semanticLabel: label,
      pressScale: .96,
      builder: (context, s) {
        final fg = invert ? ground : ink;
        return AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          curve: TkMotion.easeOut,
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: invert ? ink : (s.hovered ? ink.withValues(alpha: .12) : Colors.transparent),
            borderRadius: BorderRadius.circular(TkSize.radiusPill),
            border: Border.all(color: invert ? Colors.transparent : ink, width: 1.5),
            boxShadow: [
              if (s.focused) ...[BoxShadow(color: ink, spreadRadius: 5), BoxShadow(color: ground, spreadRadius: 2)],
              if (invert && s.hovered) BoxShadow(color: Colors.black.withValues(alpha: .18), blurRadius: 18, offset: const Offset(0, 6)),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 16, color: fg), const SizedBox(width: 8)],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: fg),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// A bento block's over-line and Bricolage title (26/30), in the block's pen.
class BlockTitle extends StatelessWidget {
  const BlockTitle({super.key, required this.overline, required this.title, required this.pen, this.padding = EdgeInsets.zero});

  final String overline;
  final String title;

  /// The over-line colour: the block's `-ink` token.
  final Color pen;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          TkOverline(overline, color: pen),
          const SizedBox(height: 8),
          Semantics(
            header: true,
            child: Text(
              title,
              style: TkType.display(fontSize: 26, color: context.tk.ink).copyWith(height: 30 / 26),
            ),
          ),
          const SizedBox(height: 18),
        ],
      ),
    );
  }
}

/// Opens or closes to its child's height (280ms). With reduced motion it switches at once:
/// an AnimatedSize with a zero duration asserts when its child changes during layout.
class HomeAnimatedSize extends StatelessWidget {
  const HomeAnimatedSize({super.key, required this.child, this.alignment = Alignment.topLeft});

  final Widget child;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    if (TkMotion.reduced(context)) return child;
    return AnimatedSize(duration: TkMotion.field, curve: TkMotion.easeOut, alignment: alignment, child: child);
  }
}
