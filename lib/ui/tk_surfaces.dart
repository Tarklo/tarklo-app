import 'package:material_ui/material_ui.dart';

import '../theme/tarklo_theme.dart';
import 'tk_motion.dart';

/// Shadows from tokens.json. `raise` is for hover only; `float` for menus, dialogs and sheets.
abstract final class TkShadow {
  static List<BoxShadow> raise(BuildContext context) => Theme.of(context).brightness == Brightness.dark
      ? const [BoxShadow(color: Color(0x73000000), blurRadius: 2, offset: Offset(0, 1))]
      : const [BoxShadow(color: Color(0x141D2033), blurRadius: 2, offset: Offset(0, 1)), BoxShadow(color: Color(0x0A1D2033), offset: Offset(0, 1))];

  static List<BoxShadow> float(BuildContext context) => Theme.of(context).brightness == Brightness.dark
      ? const [BoxShadow(color: Color(0x8C000000), blurRadius: 34, offset: Offset(0, 14)), BoxShadow(color: Color(0x66000000), blurRadius: 6, offset: Offset(0, 2))]
      : const [BoxShadow(color: Color(0x241D2033), blurRadius: 34, offset: Offset(0, 14)), BoxShadow(color: Color(0x141D2033), blurRadius: 6, offset: Offset(0, 2))];
}

/// A card: paper-raised with a rule hairline and `radius-md`. When [onTap] is set it lifts
/// 2px and takes `shadow-raise` on hover. [selected] outlines it in cobalt.
class TkCard extends StatelessWidget {
  const TkCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(TkSize.space5),
    this.selected = false,
    this.color,
    this.borderColor,
    this.radius = TkSize.radiusMd,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final bool selected;
  final Color? color;
  final Color? borderColor;
  final double radius;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    Widget box(bool hovered) => AnimatedContainer(
      duration: TkMotion.of(context, TkMotion.hover),
      curve: TkMotion.easeOut,
      transform: Matrix4.translationValues(0, hovered ? -2 : 0, 0),
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? tk.paperRaised,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: selected ? tk.actionInk : (borderColor ?? (hovered ? tk.ruleStrong.withValues(alpha: .5) : tk.rule)), width: selected ? 2 : 1),
        boxShadow: hovered ? TkShadow.raise(context) : null,
      ),
      child: child,
    );
    if (onTap == null) return box(false);
    return TkPressable(onTap: onTap, semanticLabel: semanticLabel, pressScale: .99, focusRadius: radius, builder: (context, s) => box(s.hovered));
  }
}

/// A bento block: `radius-lg`, 28px padding, a solid or soft pen ground.
class TkBlock extends StatelessWidget {
  const TkBlock({super.key, required this.child, required this.color, this.padding = const EdgeInsets.all(28), this.height, this.border});

  final Widget child;
  final Color color;
  final EdgeInsetsGeometry padding;
  final double? height;
  final Color? border;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: padding,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(TkSize.radiusLg),
        border: border == null ? null : Border.all(color: border!),
      ),
      child: child,
    );
  }
}

/// The over-line label: 600 11px, 0.1em tracking, upper-case.
class TkOverline extends StatelessWidget {
  const TkOverline(this.text, {super.key, this.color, this.leading});

  final String text;
  final Color? color;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final style = TkType.sans(fontSize: 11, fontWeight: FontWeight.w600, color: color ?? context.tk.inkMuted).copyWith(letterSpacing: 1.1, height: 16 / 11);
    final label = Text(text.toUpperCase(), style: style);
    if (leading == null) return label;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        leading!,
        const SizedBox(width: 8),
        Flexible(child: label),
      ],
    );
  }
}

/// A page title in Bricolage with an optional muted line under it.
class TkPageTitle extends StatelessWidget {
  const TkPageTitle({super.key, required this.title, this.subtitle, this.trailing, this.size = 44});

  final String title;
  final Widget? subtitle;
  final Widget? trailing;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TkType.display(fontSize: size, color: tk.ink).copyWith(height: 1.05),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 6),
                DefaultTextStyle.merge(
                  style: TkType.sans(fontSize: 15, color: tk.inkMuted),
                  child: subtitle!,
                ),
              ],
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 16), trailing!],
      ],
    );
  }
}

/// The page frame: at most 1280px wide (1200 of content), 40px gutters on desktop and 16px
/// on phones. Use inside the teacher shell's content area.
class TkPageFrame extends StatelessWidget {
  const TkPageFrame({super.key, required this.child, this.maxWidth = 1280, this.bottom = 48});

  final Widget child;
  final double maxWidth;
  final double bottom;

  static double gutter(BuildContext context) => MediaQuery.sizeOf(context).width < 720 ? 16 : 40;

  @override
  Widget build(BuildContext context) {
    final g = gutter(context);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(padding: EdgeInsets.fromLTRB(g, 0, g, bottom), child: child),
      ),
    );
  }
}

/// The exercise-book page ground: ruled `cobalt-soft` lines every 32px and a `coral`
/// margin line. Used by the home hero and the sign-in page.
class TkRuledPaper extends StatelessWidget {
  const TkRuledPaper({super.key, required this.child, this.marginX = 72, this.lineGap = 32, this.radius = TkSize.radiusLg, this.showMargin = true});

  final Widget child;
  final double marginX;
  final double lineGap;
  final double radius;
  final bool showMargin;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: tk.rule),
        ),
        child: CustomPaint(
          painter: _RulePainter(line: tk.actionSoft, margin: showMargin ? tk.coral.withValues(alpha: .6) : null, marginX: marginX, gap: lineGap),
          child: child,
        ),
      ),
    );
  }
}

class _RulePainter extends CustomPainter {
  _RulePainter({required this.line, required this.margin, required this.marginX, required this.gap});

  final Color line;
  final Color? margin;
  final double marginX, gap;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = line
      ..strokeWidth = 1;
    for (var y = gap + 8.5; y < size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
    if (margin != null) {
      canvas.drawRect(Rect.fromLTWH(marginX, 0, 2, size.height), Paint()..color = margin!);
    }
  }

  @override
  bool shouldRepaint(covariant _RulePainter old) => old.line != line || old.margin != margin || old.marginX != marginX || old.gap != gap;
}

/// A responsive two-pane layout: a fixed-width list on the left and the detail on the right.
/// Below [breakpoint] the panes stack.
class TkSplit extends StatelessWidget {
  const TkSplit({super.key, required this.list, required this.detail, this.listWidth = 340, this.gap = 24, this.breakpoint = 960});

  final Widget list;
  final Widget detail;
  final double listWidth;
  final double gap;
  final double breakpoint;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < breakpoint) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              list,
              SizedBox(height: gap),
              detail,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: listWidth, child: list),
            SizedBox(width: gap),
            Expanded(child: detail),
          ],
        );
      },
    );
  }
}
