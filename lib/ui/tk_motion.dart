// Motion primitives from the brand book's "Interaction motion" table.
//
// Every control answers the person: hover eases colour and lifts, press scales to
// 0.96–0.98, focus shows a ring. Blocks rise into place on entrance. With reduced
// motion on, everything switches instantly.

import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/tarklo_theme.dart';

extension TkClear on Color {
  /// This colour at zero opacity: the resting end of a fade. `Colors.transparent` is
  /// transparent black, so fading to it passes through a grey that looks still highlighted.
  Color get clear => withValues(alpha: 0);
}

abstract final class TkMotion {
  /// `cubic-bezier(.2,.8,.2,1)` — most things.
  static const Curve easeOut = Cubic(.2, .8, .2, 1);

  /// `cubic-bezier(.34,1.4,.64,1)` — things that move into place (pills, menus, bars).
  static const Curve spring = Cubic(.34, 1.4, .64, 1);

  static const Duration hover = Duration(milliseconds: 150);
  static const Duration press = Duration(milliseconds: 120);
  static const Duration slide = Duration(milliseconds: 330);
  static const Duration menuOpen = Duration(milliseconds: 220);
  static const Duration menuClose = Duration(milliseconds: 120);
  static const Duration field = Duration(milliseconds: 280);

  /// True when the platform asks for reduced motion.
  static bool reduced(BuildContext context) => MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  /// [d], or zero when reduced motion is on.
  static Duration of(BuildContext context, Duration d) => reduced(context) ? Duration.zero : d;
}

/// Hover, press and keyboard focus for any tappable surface.
///
/// [builder] gets the live state so callers can change colour, border or shadow.
/// The child scales to [pressScale] while pressed and shows a 3px focus ring.
class TkPressable extends StatefulWidget {
  const TkPressable({
    super.key,
    required this.builder,
    this.onTap,
    this.pressScale = .97,
    this.focusRadius = TkSize.radiusPill,
    this.cursor,
    this.semanticLabel,
    this.enabled = true,
  });

  final Widget Function(BuildContext context, TkPressState state) builder;
  final VoidCallback? onTap;
  final double pressScale;
  final double focusRadius;
  final MouseCursor? cursor;
  final String? semanticLabel;
  final bool enabled;

  @override
  State<TkPressable> createState() => _TkPressableState();
}

class TkPressState {
  const TkPressState({required this.hovered, required this.pressed, required this.focused, required this.enabled});
  final bool hovered, pressed, focused, enabled;
}

class _TkPressableState extends State<TkPressable> {
  bool _hover = false, _press = false, _focus = false;

  bool get _active => widget.enabled && widget.onTap != null;

  void _activate() {
    if (!_active) return;
    widget.onTap!();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final state = TkPressState(hovered: _hover && _active, pressed: _press && _active, focused: _focus, enabled: _active);
    final child = widget.builder(context, state);
    return Semantics(
      button: true,
      enabled: _active,
      label: widget.semanticLabel,
      child: FocusableActionDetector(
        enabled: _active,
        mouseCursor: _active ? (widget.cursor ?? SystemMouseCursors.click) : MouseCursor.defer,
        onShowHoverHighlight: (v) => setState(() => _hover = v),
        onShowFocusHighlight: (v) => setState(() => _focus = v),
        shortcuts: const {SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(), SingleActivator(LogicalKeyboardKey.space): ActivateIntent()},
        actions: {ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) => _activate())},
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: _active ? (_) => setState(() => _press = true) : null,
          onTapUp: _active ? (_) => setState(() => _press = false) : null,
          onTapCancel: _active ? () => setState(() => _press = false) : null,
          onTap: _active ? _activate : null,
          child: AnimatedScale(
            scale: state.pressed ? widget.pressScale : 1,
            duration: TkMotion.of(context, TkMotion.press),
            curve: TkMotion.easeOut,
            child: DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.focusRadius),
                border: Border.all(color: _focus ? tk.focus : Colors.transparent, width: _focus ? 3 : 0),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Fades a block in while it rises 14px. Blocks with a higher [index] start 70ms later,
/// so a page settles one block after another. Runs once.
class TkEntrance extends StatefulWidget {
  const TkEntrance({super.key, required this.child, this.index = 0, this.offset = 14});

  final Widget child;
  final int index;
  final double offset;

  @override
  State<TkEntrance> createState() => _TkEntranceState();
}

class _TkEntranceState extends State<TkEntrance> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 520));
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (TkMotion.reduced(context)) {
      _c.value = 1;
    } else {
      Future.delayed(Duration(milliseconds: 70 * widget.index), () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = CurvedAnimation(parent: _c, curve: TkMotion.easeOut);
    return AnimatedBuilder(
      animation: a,
      builder: (context, child) => Opacity(
        opacity: a.value,
        child: Transform.translate(offset: Offset(0, widget.offset * (1 - a.value)), child: child),
      ),
      child: widget.child,
    );
  }
}

/// Shakes its child once (6px) whenever [trigger] changes — for inline errors.
class TkShake extends StatefulWidget {
  const TkShake({super.key, required this.trigger, required this.child});

  final Object? trigger;
  final Widget child;

  @override
  State<TkShake> createState() => _TkShakeState();
}

class _TkShakeState extends State<TkShake> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 320));

  @override
  void didUpdateWidget(covariant TkShake oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.trigger != oldWidget.trigger && widget.trigger != null && !TkMotion.reduced(context)) {
      _c.forward(from: 0);
    }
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
        final t = _c.value;
        // Damped sine: 6px, three swings.
        final dx = t == 0 || t == 1 ? 0.0 : 6 * (1 - t) * math.sin(t * 3 * 2 * math.pi);
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
      child: widget.child,
    );
  }
}
