import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';

/// An outline pill with Zuro's spark, for actions only Zuro can take ("Draft with Zuro").
class ZuroActionButton extends StatelessWidget {
  const ZuroActionButton({super.key, required this.label, this.onPressed, this.busy = false, this.busyLabel});

  final String label;
  final VoidCallback? onPressed;

  /// Zuro is working: a spinner and [busyLabel], and no second press.
  final bool busy;
  final String? busyLabel;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final label = busy ? (busyLabel ?? this.label) : this.label;
    return TkPressable(
      onTap: busy ? null : onPressed,
      semanticLabel: label,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        curve: TkMotion.easeOut,
        height: 36,
        padding: const EdgeInsets.fromLTRB(8, 0, 14, 0),
        decoration: BoxDecoration(
          color: s.hovered ? tk.paperSunk : tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: tk.ruleStrong, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (busy)
              SizedBox(
                width: 22,
                height: 22,
                child: Padding(
                  padding: const EdgeInsets.all(3),
                  child: CircularProgressIndicator(strokeWidth: 2, color: tk.marigoldInk),
                ),
              )
            else
              const TkSparkDisc(size: 22),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A quiet pill on the marigold Zuro block ("Hear it"): a dark tint that deepens on hover.
class BlockButton extends StatelessWidget {
  const BlockButton({super.key, required this.label, required this.icon, this.onPressed});

  final String label;
  final IconData icon;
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
        decoration: BoxDecoration(
          color: tk.onMarigold.withValues(alpha: s.hovered ? .18 : .1),
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: tk.onMarigold),
            const SizedBox(width: 8),
            Text(
              label,
              style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.onMarigold),
            ),
          ],
        ),
      ),
    );
  }
}

/// An error line that opens under the thing that failed: danger icon, the message, and a close.
class InlineError extends StatelessWidget {
  const InlineError({super.key, required this.message, this.onDismiss});

  final String? message;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final m = message;
    return SmoothSize(
      alignment: Alignment.topLeft,
      child: m == null
          ? const SizedBox(width: double.infinity)
          : TkShake(
              trigger: m,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 10),
                padding: const EdgeInsets.fromLTRB(12, 8, 6, 8),
                decoration: BoxDecoration(color: tk.dangerSoft, borderRadius: BorderRadius.circular(TkSize.radiusSm)),
                child: Row(
                  children: [
                    Icon(LucideIcons.circleAlert, size: 16, color: tk.danger),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(m, style: TkType.sans(fontSize: 13, color: tk.ink)),
                    ),
                    if (onDismiss != null) TkIconButton(icon: LucideIcons.x, label: context.t.doubts.common.dismiss, size: 28, onPressed: onDismiss),
                  ],
                ),
              ),
            ),
    );
  }
}

/// Opens a child with a height animation, then fades it in (a field appearing).
class Reveal extends StatelessWidget {
  const Reveal({super.key, required this.show, required this.child});

  final bool show;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SmoothSize(
      alignment: Alignment.topLeft,
      child: show
          ? TweenAnimationBuilder<double>(
              tween: Tween(begin: TkMotion.reduced(context) ? 1 : 0, end: 1),
              duration: TkMotion.of(context, const Duration(milliseconds: 360)),
              curve: TkMotion.easeOut,
              builder: (context, v, c) => Opacity(
                opacity: v,
                child: Transform.translate(offset: Offset(0, 8 * (1 - v)), child: c),
              ),
              child: child,
            )
          : const SizedBox(width: double.infinity),
    );
  }
}

/// A multi-line reply box that grows to 6 lines; cobalt focus ring like every input.
class ReplyBox extends StatelessWidget {
  const ReplyBox({super.key, required this.controller, required this.hint, this.autofocus = false, this.onChanged});

  final TextEditingController controller;
  final String hint;
  final bool autofocus;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TkTextField(controller: controller, hint: hint, minLines: 3, maxLines: 6, autofocus: autofocus, onChanged: onChanged, keyboardType: TextInputType.multiline);
  }
}

/// [AnimatedSize] that steps aside under reduced motion (a zero-length AnimatedSize re-dirties
/// itself during layout).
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
