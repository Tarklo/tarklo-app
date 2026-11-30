// Small pieces of the sign-in and reset-password screens, each carrying the motion from
// the brand book's "Interaction motion" table.

import 'dart:async';

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

export 'auth_notes.dart';

/// Changing text: the old one fades up 3px and out (110 ms), the new one fades in from
/// 3px below (200 ms). [id] decides when the content changed.
class Swap extends StatelessWidget {
  const Swap({super.key, required this.id, required this.child, this.alignment = Alignment.centerLeft});

  final Object id;
  final Widget child;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    final key = ValueKey(id);
    return AnimatedSwitcher(
      duration: TkMotion.of(context, const Duration(milliseconds: 310)),
      reverseDuration: TkMotion.of(context, const Duration(milliseconds: 110)),
      switchInCurve: const Interval(.35, 1, curve: TkMotion.easeOut),
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (current, previous) => Stack(alignment: alignment, children: [...previous, ?current]),
      transitionBuilder: (child, animation) {
        final incoming = child.key == key;
        return AnimatedBuilder(
          animation: animation,
          builder: (context, c) => Opacity(
            opacity: animation.value.clamp(0, 1),
            child: Transform.translate(offset: Offset(0, (incoming ? 3 : -3) * (1 - animation.value)), child: c),
          ),
          child: child,
        );
      },
      child: KeyedSubtree(key: key, child: child),
    );
  }
}

/// A duration for [AnimatedSize]. Reduced motion gets 1 ms rather than zero: a zero-length
/// AnimatedSize finishes inside its own layout and trips Flutter's layout assertion.
Duration sizeDuration(BuildContext context, Duration d) => TkMotion.reduced(context) ? const Duration(milliseconds: 1) : d;

/// [Swap] for a line of text.
class SwapText extends StatelessWidget {
  const SwapText(this.text, {super.key, required this.style, this.textAlign, this.maxLines});

  final String text;
  final TextStyle style;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final center = textAlign == TextAlign.center;
    return Swap(
      id: text,
      alignment: center ? Alignment.center : AlignmentDirectional.centerStart,
      child: SizedBox(
        width: center ? double.infinity : null,
        child: Text(text, style: style, textAlign: textAlign, maxLines: maxLines),
      ),
    );
  }
}

/// The Sign in / Create account switch: the tab pill slides and the fields below open or
/// close on this same duration and curve, so the two read as one movement.
const Duration kModeSwitchDuration = Duration(milliseconds: 380);
const Curve kModeSwitchCurve = Curves.easeInOutCubic;

/// A field appearing or leaving: the height opens from 0 (280 ms), then the content fades
/// in. While closed it takes no focus and says nothing to screen readers.
class Collapse extends StatefulWidget {
  const Collapse({super.key, required this.open, required this.child});

  final bool open;
  final Widget child;

  @override
  State<Collapse> createState() => _CollapseState();
}

class _CollapseState extends State<Collapse> with SingleTickerProviderStateMixin {
  // The card is centred, so this height change moves everything around it. TkMotion.easeOut
  // gets most of the way in the first ~50ms and read as a snap; ease in and out reads as a slide.
  static const _duration = kModeSwitchDuration;

  late final AnimationController _c = AnimationController(vsync: this, duration: _duration, value: widget.open ? 1 : 0);

  @override
  void didUpdateWidget(covariant Collapse old) {
    super.didUpdateWidget(old);
    if (old.open == widget.open) return;
    _c.duration = TkMotion.of(context, _duration);
    widget.open ? _c.forward() : _c.reverse();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = CurvedAnimation(parent: _c, curve: kModeSwitchCurve);
    final fade = CurvedAnimation(
      parent: _c,
      curve: const Interval(.35, 1, curve: Curves.easeOut),
      reverseCurve: const Interval(0, .6),
    );
    return ExcludeFocus(
      excluding: !widget.open,
      child: ExcludeSemantics(
        excluding: !widget.open,
        child: IgnorePointer(
          ignoring: !widget.open,
          child: SizeTransition(
            sizeFactor: size,
            alignment: Alignment.topCenter,
            child: FadeTransition(opacity: fade, child: widget.child),
          ),
        ),
      ),
    );
  }
}

/// Two equal tabs on a sunk track; the raised pill slides to the chosen one on a spring.
class ModeTabs extends StatelessWidget {
  const ModeTabs({super.key, required this.labels, required this.selected, required this.onChanged, this.script});

  final (String, String) labels;

  /// 0 or 1.
  final int selected;
  final ValueChanged<int> onChanged;
  final TextStyle Function(TextStyle)? script;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    Widget tab(int i, String label) {
      final on = i == selected;
      return Expanded(
        child: Semantics(
          selected: on,
          child: TkPressable(
            onTap: on ? () {} : () => onChanged(i),
            semanticLabel: label,
            pressScale: .98,
            builder: (context, s) {
              final style = TkType.sans(fontSize: 15, fontWeight: on ? FontWeight.w600 : FontWeight.w500, color: on || s.hovered ? tk.ink : tk.inkMuted);
              return SizedBox(
                height: 40,
                child: Center(
                  child: SwapText(label, style: script?.call(style) ?? style, textAlign: TextAlign.center, maxLines: 1),
                ),
              );
            },
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: tk.paperSunk,
        borderRadius: BorderRadius.circular(TkSize.radiusPill),
        border: Border.all(color: tk.rule),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedAlign(
              alignment: selected == 0 ? Alignment.centerLeft : Alignment.centerRight,
              duration: TkMotion.of(context, kModeSwitchDuration),
              curve: kModeSwitchCurve,
              child: FractionallySizedBox(
                widthFactor: .5,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: tk.paperRaised,
                    borderRadius: BorderRadius.circular(TkSize.radiusPill),
                    boxShadow: [BoxShadow(color: tk.ink.withValues(alpha: .14), blurRadius: 3, offset: const Offset(0, 1))],
                  ),
                ),
              ),
            ),
          ),
          Row(children: [tab(0, labels.$1), tab(1, labels.$2)]),
        ],
      ),
    );
  }
}

/// An error under a field or a button: danger text with circle-alert. It opens with a
/// height animation and shakes once each time [tick] changes.
/// A calm, honest line in a sunk well (e.g. "Phone sign-in isn't available yet."). Shakes
/// when [tick] changes so a repeated press still answers.
/// "Waiting for you to open the link" with a cobalt dot whose halo pulses (1.6 s).
/// The 64px icon tile at the top of a step that waits on an email; pops in on a spring.
/// A full-width 52px pill: the kit's [TkButton], at the height the sign-in card uses.
class BigButton extends StatelessWidget {
  const BigButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = TkButtonVariant.primary,
    this.icon,
    this.busy = false,
    this.busyLabel,
    this.success = false,
    this.successLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final TkButtonVariant variant;
  final IconData? icon;
  final bool busy;
  final String? busyLabel;
  final bool success;
  final String? successLabel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      width: double.infinity,
      child: AnimatedSwitcher(
        duration: TkMotion.of(context, const Duration(milliseconds: 200)),
        child: TkButton(
          key: ValueKey(label),
          label: label,
          onPressed: onPressed,
          variant: variant,
          icon: icon,
          busy: busy,
          busyLabel: busyLabel,
          success: success,
          successLabel: successLabel,
          expand: true,
        ),
      ),
    );
  }
}

/// "—— or ——".
class OrRule extends StatelessWidget {
  const OrRule({super.key, required this.label});

  final Widget label;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final line = Expanded(child: Container(height: 1, color: tk.rule));
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          line,
          Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: label),
          line,
        ],
      ),
    );
  }
}

/// A resend link that counts down ("Resend in 0:27", disabled) and then becomes a link.
/// The wireframe's text link: cobalt, underlined, the underline thickening on hover.
/// The show / hide password toggle: the eye and the crossed eye cross-fade and turn.
class PeekButton extends StatelessWidget {
  const PeekButton({super.key, required this.shown, required this.onPressed, required this.label});

  final bool shown;
  final VoidCallback onPressed;
  final String label;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final fade = TkMotion.of(context, const Duration(milliseconds: 160));
    final turn = TkMotion.of(context, const Duration(milliseconds: 260));
    Widget icon(IconData data, bool visible, double angle, Color color) => AnimatedOpacity(
      opacity: visible ? 1 : 0,
      duration: fade,
      curve: TkMotion.easeOut,
      child: AnimatedRotation(
        turns: visible ? 0 : angle,
        duration: turn,
        curve: TkMotion.spring,
        child: AnimatedScale(
          scale: visible ? 1 : .6,
          duration: turn,
          curve: TkMotion.spring,
          child: Icon(data, size: 18, color: color),
        ),
      ),
    );
    return Tooltip(
      message: label,
      waitDuration: const Duration(milliseconds: 600),
      child: Semantics(
        toggled: shown,
        child: TkPressable(
          onTap: onPressed,
          semanticLabel: label,
          pressScale: .92,
          focusRadius: 10,
          builder: (context, s) {
            final color = s.hovered ? tk.ink : tk.inkMuted;
            return AnimatedContainer(
              duration: TkMotion.of(context, TkMotion.hover),
              width: 36,
              height: 36,
              margin: const EdgeInsets.only(left: 4),
              decoration: BoxDecoration(color: s.hovered ? tk.paperSunk : Colors.transparent, borderRadius: BorderRadius.circular(10)),
              child: Stack(alignment: Alignment.center, children: [icon(LucideIcons.eye, !shown, 25 / 360, color), icon(LucideIcons.eyeOff, shown, -25 / 360, color)]),
            );
          },
        ),
      ),
    );
  }
}

/// The wireframe's entrance: content rises 10px and fades in, one piece after another
/// (50 ms apart). [play] false shows it settled (steps reached after the first).
class Rise extends StatefulWidget {
  const Rise({super.key, required this.play, required this.child, this.index = 0, this.duration = 420, this.delay = 120});

  final bool play;
  final int index;
  final int duration;
  final int delay;
  final Widget child;

  @override
  State<Rise> createState() => _RiseState();
}

class _RiseState extends State<Rise> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: widget.duration),
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (!widget.play || TkMotion.reduced(context)) {
      _c.value = 1;
      return;
    }
    Future.delayed(Duration(milliseconds: widget.delay + 50 * widget.index), () {
      if (mounted) _c.forward();
    });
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
        child: Transform.translate(offset: Offset(0, 10 * (1 - a.value)), child: child),
      ),
      child: widget.child,
    );
  }
}

/// A field label above a [TkTextField], set by the screen so it can cross-fade.
class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key, this.script});

  final String text;
  final TextStyle Function(TextStyle)? script;

  @override
  Widget build(BuildContext context) {
    final style = TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: context.tk.ink);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: SwapText(text, style: script?.call(style) ?? style),
    );
  }
}
