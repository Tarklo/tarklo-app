import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/tarklo_theme.dart';
import 'tk_motion.dart';

enum TkButtonVariant {
  /// Cobalt fill. One per view.
  primary,

  /// Raised paper with a rule-strong outline.
  outline,

  /// Text only, for quiet actions ("Later", "Back").
  ghost,

  /// Danger text on paper, for destructive confirmations.
  danger,

  /// Ink fill on a coloured block.
  ink,

  /// `on-folio` fill, for buttons inside a solid Folio block, where cobalt would vanish.
  onFolio,
}

enum TkButtonSize { md, sm }

/// A pill button. While [busy] it keeps its size and shows a spinner with [busyLabel]
/// ("Saving…"); with [success] it turns mint with a tick.
class TkButton extends StatelessWidget {
  const TkButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.trailingIcon,
    this.variant = TkButtonVariant.primary,
    this.size = TkButtonSize.md,
    this.busy = false,
    this.busyLabel,
    this.success = false,
    this.successLabel,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final TkButtonVariant variant;
  final TkButtonSize size;
  final bool busy;
  final String? busyLabel;
  final bool success;
  final String? successLabel;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final enabled = onPressed != null && !busy && !success;
    final h = size == TkButtonSize.md ? 42.0 : 36.0;
    final pad = size == TkButtonSize.md ? 18.0 : 14.0;
    final fs = size == TkButtonSize.md ? 15.0 : 14.0;

    return TkPressable(
      onTap: enabled ? onPressed : null,
      semanticLabel: label,
      builder: (context, s) {
        Color bg, fg, border;
        List<BoxShadow> shadow = const [];
        switch (variant) {
          case TkButtonVariant.primary:
            bg = s.hovered ? tk.actionStrong : tk.action;
            fg = tk.onAction;
            border = Colors.transparent;
            if (s.hovered) shadow = [BoxShadow(color: tk.action.withValues(alpha: .25), blurRadius: 16, offset: const Offset(0, 6))];
          case TkButtonVariant.outline:
            bg = s.hovered ? tk.paperSunk : tk.paperRaised;
            fg = tk.ink;
            border = tk.ruleStrong;
          case TkButtonVariant.ghost:
            bg = s.hovered ? tk.paperSunk : tk.paperSunk.clear;
            fg = tk.ink;
            border = Colors.transparent;
          case TkButtonVariant.danger:
            bg = s.hovered ? tk.dangerSoft : tk.paperRaised;
            fg = tk.danger;
            border = tk.danger.withValues(alpha: .5);
          case TkButtonVariant.onFolio:
            bg = s.hovered ? tk.onFolio.withValues(alpha: .88) : tk.onFolio;
            fg = tk.folio;
            border = Colors.transparent;
          case TkButtonVariant.ink:
            bg = s.hovered ? tk.ink.withValues(alpha: .88) : tk.ink;
            fg = tk.paper;
            border = Colors.transparent;
        }
        if (success) {
          bg = tk.mint;
          fg = tk.onMint;
          border = Colors.transparent;
          shadow = const [];
        }
        final dim = !enabled && !busy && !success;

        final content = busy
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: fg)),
                  const SizedBox(width: 8),
                  Text(busyLabel ?? label),
                ],
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (success) ...[
                    Icon(LucideIcons.check, size: 18, color: fg),
                    const SizedBox(width: 8),
                  ] else if (icon != null) ...[
                    Icon(icon, size: 18, color: fg),
                    const SizedBox(width: 8),
                  ],
                  Flexible(child: Text(success ? (successLabel ?? label) : label, overflow: TextOverflow.ellipsis)),
                  if (trailingIcon != null && !success) ...[const SizedBox(width: 8), Icon(trailingIcon, size: 18, color: fg)],
                ],
              );

        return AnimatedOpacity(
          opacity: dim ? .45 : 1,
          duration: TkMotion.of(context, TkMotion.hover),
          child: AnimatedContainer(
            duration: TkMotion.of(context, TkMotion.hover),
            curve: TkMotion.easeOut,
            height: h,
            padding: EdgeInsets.symmetric(horizontal: pad),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(TkSize.radiusPill),
              border: Border.all(color: border, width: 1.5),
              boxShadow: shadow,
            ),
            child: DefaultTextStyle.merge(
              style: TkType.sans(fontSize: fs, fontWeight: FontWeight.w600, color: fg),
              child: IconTheme.merge(
                data: IconThemeData(color: fg, size: 18),
                child: Row(
                  mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: AnimatedSwitcher(
                        duration: TkMotion.of(context, const Duration(milliseconds: 180)),
                        child: KeyedSubtree(key: ValueKey('$busy$success'), child: content),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

enum TkIconButtonStyle {
  /// No ground until hovered (34px, 10px radius). For rows and card actions.
  plain,

  /// Raised paper circle with a rule hairline (40px). For the dock.
  round,
}

/// An icon-only button. [label] is required: it is the accessible name and tooltip.
class TkIconButton extends StatelessWidget {
  const TkIconButton({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
    this.style = TkIconButtonStyle.plain,
    this.color,
    this.size,
    this.badge = false,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final TkIconButtonStyle style;
  final Color? color;
  final double? size;

  /// Shows a small coral dot (unread notifications).
  final bool badge;

  /// Keeps the hover ground on (e.g. while its menu is open).
  final bool active;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final round = style == TkIconButtonStyle.round;
    final box = size ?? (round ? 40.0 : 34.0);
    return Tooltip(
      message: label,
      waitDuration: const Duration(milliseconds: 600),
      child: TkPressable(
        onTap: onPressed,
        semanticLabel: label,
        pressScale: .92,
        focusRadius: round ? TkSize.radiusPill : 10,
        builder: (context, s) {
          final on = s.hovered || active;
          return AnimatedContainer(
            duration: TkMotion.of(context, TkMotion.hover),
            width: box,
            height: box,
            decoration: BoxDecoration(
              color: round ? (on ? tk.paperSunk : tk.paperRaised) : (on ? tk.paperSunk : tk.paperSunk.clear),
              borderRadius: BorderRadius.circular(round ? TkSize.radiusPill : 10),
              border: round ? Border.all(color: tk.rule) : null,
            ),
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Icon(icon, size: round ? 20 : 18, color: color ?? (on || round ? tk.ink : tk.inkMuted)),
                if (badge)
                  Positioned(
                    top: round ? 8 : 6,
                    right: round ? 9 : 6,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: tk.coral,
                        shape: BoxShape.circle,
                        border: Border.all(color: tk.paperRaised, width: 1.5),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// A text link styled in cobalt, used for "Edit", "See all" and similar.
class TkLink extends StatelessWidget {
  const TkLink({super.key, required this.label, this.onPressed, this.icon, this.fontSize = 14});

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onPressed,
      semanticLabel: label,
      focusRadius: TkSize.radiusXs,
      builder: (context, s) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TkType.sans(
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                color: s.hovered ? tk.actionInkStrong : tk.actionInk,
              ).copyWith(decoration: s.hovered ? TextDecoration.underline : TextDecoration.none, decorationColor: tk.actionInkStrong),
            ),
          ),
          if (icon != null) ...[
            const SizedBox(width: 4),
            AnimatedSlide(
              offset: Offset(s.hovered ? .2 : 0, 0),
              duration: TkMotion.of(context, TkMotion.hover),
              child: Icon(icon, size: 16, color: s.hovered ? tk.actionInkStrong : tk.actionInk),
            ),
          ],
        ],
      ),
    );
  }
}
