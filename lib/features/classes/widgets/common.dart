// Small parts shared by the Classes tabs and drawers.

import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_logic.dart';

/// A change that didn't go through: danger icon, the message, and a close button. Stays until dismissed.
class InlineNotice extends StatelessWidget {
  const InlineNotice({super.key, required this.message, this.onDismiss});

  final String message;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkShake(
      trigger: message,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 8, 6, 8),
        decoration: BoxDecoration(color: tk.dangerSoft, borderRadius: BorderRadius.circular(TkSize.radiusMd)),
        child: Row(
          children: [
            Icon(LucideIcons.circleAlert, size: 16, color: tk.danger),
            const SizedBox(width: 10),
            Expanded(
              child: Text(message, style: TkType.sans(fontSize: 14, color: tk.ink)),
            ),
            if (onDismiss != null) TkIconButton(icon: LucideIcons.x, label: context.t.classes.common.dismiss, size: 30, onPressed: onDismiss),
          ],
        ),
      ),
    );
  }
}

/// [AnimatedSize] that steps aside under reduced motion (a zero-length AnimatedSize asserts
/// during layout). Pass the full duration; reduced motion switches instantly.
class SmoothSize extends StatelessWidget {
  const SmoothSize({super.key, required this.child, this.duration = TkMotion.field, this.curve = TkMotion.easeOut, this.alignment = Alignment.topCenter});

  final Widget child;
  final Duration duration;
  final Curve curve;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    if (TkMotion.reduced(context) || duration == Duration.zero) return child;
    return AnimatedSize(duration: duration, curve: curve, alignment: alignment, child: child);
  }
}

/// Opens with height, then fades in (a field or message appearing).
class RevealNotice extends StatelessWidget {
  const RevealNotice({super.key, required this.message, this.onDismiss, this.padding = const EdgeInsets.only(bottom: 14)});

  final String? message;
  final VoidCallback? onDismiss;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return SmoothSize(
      duration: TkMotion.of(context, TkMotion.field),
      curve: TkMotion.easeOut,
      alignment: Alignment.topCenter,
      child: message == null
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: padding,
              child: InlineNotice(message: message!, onDismiss: onDismiss),
            ),
    );
  }
}

/// An outline pill with Zuro's spark, for actions Zuro takes part in ("Mark with Zuro").
class ZuroButton extends StatelessWidget {
  const ZuroButton({super.key, required this.label, this.onPressed, this.small = true});

  final String label;
  final VoidCallback? onPressed;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onPressed,
      semanticLabel: label,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        curve: TkMotion.easeOut,
        height: small ? 36 : 42,
        padding: EdgeInsets.fromLTRB(small ? 8 : 10, 0, small ? 14 : 18, 0),
        decoration: BoxDecoration(
          color: s.hovered ? tk.paperSunk : tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: tk.ruleStrong, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TkSparkDisc(size: small ? 22 : 24),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: small ? 14 : 15, fontWeight: FontWeight.w600, color: tk.ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A quiet text button for use on a marigold Zuro block (keeps on-marigold contrast in both themes).
class BlockGhostButton extends StatelessWidget {
  const BlockGhostButton({super.key, required this.label, this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onPressed,
      semanticLabel: label,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(color: s.hovered ? tk.onMarigold.withValues(alpha: .08) : tk.onMarigold.clear, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
        child: Text(
          label,
          style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.onMarigold),
        ),
      ),
    );
  }
}

/// Cross-fades a tab panel and lets the new one rise 12px into place.
class PanelSwitcher extends StatelessWidget {
  const PanelSwitcher({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 320),
    this.reverseDuration = const Duration(milliseconds: 120),
    this.rise = 12,
  });

  /// Give the child a key that changes when the panel should switch.
  final Widget child;
  final Duration duration;
  final Duration reverseDuration;
  final double rise;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: TkMotion.of(context, duration),
      reverseDuration: TkMotion.of(context, reverseDuration),
      switchInCurve: TkMotion.easeOut,
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (current, previous) => Stack(alignment: Alignment.topCenter, children: [...previous, ?current]),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: AnimatedBuilder(
          animation: animation,
          builder: (context, c) => Transform.translate(offset: Offset(0, rise * (1 - animation.value)), child: c),
          child: child,
        ),
      ),
      child: child,
    );
  }
}

/// A row that rises into place once, [index] × [stepMs] after the list appears (capped).
class StaggerRise extends StatefulWidget {
  const StaggerRise({super.key, required this.index, required this.child, this.stepMs = 25, this.offset = 10, this.maxDelayMs = 400});

  final int index;
  final Widget child;
  final int stepMs;
  final double offset;
  final int maxDelayMs;

  @override
  State<StaggerRise> createState() => _StaggerRiseState();
}

class _StaggerRiseState extends State<StaggerRise> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 320));
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (TkMotion.reduced(context)) {
      _c.value = 1;
      return;
    }
    Future.delayed(Duration(milliseconds: math.min(widget.index * widget.stepMs, widget.maxDelayMs)), () {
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
        child: Transform.translate(offset: Offset(0, widget.offset * (1 - a.value)), child: child),
      ),
      child: widget.child,
    );
  }
}

/// The join code as six mono boxes in two groups of three. When [code] changes the letters
/// roll in one after another (45ms apart).
class JoinCodeBoxes extends StatefulWidget {
  const JoinCodeBoxes({super.key, required this.code, this.boxWidth = 52, this.boxHeight = 62, this.fontSize = 28});

  final String code;
  final double boxWidth;
  final double boxHeight;
  final double fontSize;

  @override
  State<JoinCodeBoxes> createState() => _JoinCodeBoxesState();
}

class _JoinCodeBoxesState extends State<JoinCodeBoxes> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 380 + 45 * 5),
    value: 1,
  );

  @override
  void didUpdateWidget(covariant JoinCodeBoxes oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.code != widget.code && !TkMotion.reduced(context)) _c.forward(from: 0);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final chars = widget.code.split('');
    final total = _c.duration!.inMilliseconds;
    Widget box(int i) {
      final start = 45 * i / total;
      final anim = CurvedAnimation(
        parent: _c,
        curve: Interval(start, math.min(1, start + 380 / total), curve: TkMotion.spring),
      );
      return AnimatedBuilder(
        animation: anim,
        builder: (context, child) {
          final v = anim.value;
          return Opacity(
            opacity: v.clamp(0, 1),
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, .002)
                ..rotateX((1 - v) * math.pi / 2),
              child: child,
            ),
          );
        },
        child: Container(
          width: widget.boxWidth,
          height: widget.boxHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
          child: Text(
            chars[i],
            style: TkType.mono(fontSize: widget.fontSize, fontWeight: FontWeight.w600, color: tk.ink),
          ),
        ),
      );
    }

    return Semantics(
      label: context.t.classes.common.joinCodeLabel(code: chars.join(' ')),
      child: ExcludeSemantics(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < chars.length; i++) ...[if (i > 0) SizedBox(width: i == 3 && chars.length == 6 ? 14 : 6), box(i)],
            ],
          ),
        ),
      ),
    );
  }
}

/// Copies a class's join code and says so.
Future<void> copyJoinCode(BuildContext context, String code) async {
  await Clipboard.setData(ClipboardData(text: code));
  if (context.mounted) TkToast.show(context, context.t.classes.common.joinCodeCopied, icon: LucideIcons.copy);
}

/// Text with the parts matching [query] on a cobalt-soft ground (search results).
class HighlightText extends StatelessWidget {
  const HighlightText(this.text, {super.key, required this.query, required this.style});

  final String text;
  final String query;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Text.rich(
      TextSpan(
        children: [
          for (final (part, hit) in highlightParts(text, query))
            TextSpan(
              text: part,
              style: hit ? style.copyWith(backgroundColor: tk.cobaltSoft, color: tk.ink) : style,
            ),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

/// An over-line heading for a group, with an optional mono count.
class GroupLabel extends StatelessWidget {
  const GroupLabel(this.label, {super.key, this.count});

  final String label;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Row(
      children: [
        TkOverline(label),
        if (count != null) ...[const SizedBox(width: 8), Text('$count', style: TkType.mono(fontSize: 12, color: tk.inkMuted))],
      ],
    );
  }
}
