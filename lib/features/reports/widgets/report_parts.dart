// Layout and figure pieces shared by both report views.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../report_format.dart';

/// A report card: paper-raised, a 17px heading with a muted line under it, an optional
/// trailing widget (legend, keys) and the body.
class ReportSection extends StatelessWidget {
  const ReportSection({super.key, required this.title, this.sub, this.trailing, required this.child});

  final String title;
  final String? sub;
  final Widget? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final head = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TkType.sans(fontSize: 17, fontWeight: FontWeight.w600, color: tk.ink),
        ),
        if (sub != null) ...[const SizedBox(height: 2), Text(sub!, style: TkType.sans(fontSize: 13, color: tk.inkMuted))],
      ],
    );
    return TkCard(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (trailing == null)
            head
          else
            Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.start, spacing: 12, runSpacing: 10, children: [head, trailing!]),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

/// Equal-width, equal-height tiles: 4 across on desktop, 2 on tablets, 1 on phones.
class EvenGrid extends StatelessWidget {
  const EvenGrid({super.key, required this.children, this.gap = 14, this.minItemWidth = 220});

  final List<Widget> children;
  final double gap;
  final double minItemWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        var cols = children.length;
        while (cols > 1 && (c.maxWidth - gap * (cols - 1)) / cols < minItemWidth) {
          cols = cols > 2 ? (cols / 2).ceil() : 1;
        }
        final rows = <Widget>[];
        for (var i = 0; i < children.length; i += cols) {
          final slice = children.sublist(i, (i + cols).clamp(0, children.length));
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var k = 0; k < cols; k++) ...[if (k > 0) SizedBox(width: gap), Expanded(child: k < slice.length ? slice[k] : const SizedBox.shrink())],
                ],
              ),
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < rows.length; i++) ...[if (i > 0) SizedBox(height: gap), rows[i]],
          ],
        );
      },
    );
  }
}

/// Two cards side by side, one of them [fixed] wide; they stack under [breakpoint].
class TwoCol extends StatelessWidget {
  const TwoCol({super.key, required this.left, required this.right, this.fixed = 400, this.fixedLeft = false, this.gap = 14, this.breakpoint = 980});

  final Widget left;
  final Widget right;
  final double fixed;
  final bool fixedLeft;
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
              left,
              SizedBox(height: gap),
              right,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: fixedLeft
              ? [SizedBox(width: fixed, child: left), SizedBox(width: gap), Expanded(child: right)]
              : [Expanded(child: left), SizedBox(width: gap), SizedBox(width: fixed, child: right)],
        );
      },
    );
  }
}

/// A headline number tile: overline, the figure, and a line under it.
class KpiTile extends StatelessWidget {
  const KpiTile({super.key, required this.label, required this.figure, this.footer});

  final String label;
  final Widget figure;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return TkCard(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TkOverline(label),
          const SizedBox(height: 8),
          figure,
          if (footer != null) ...[const SizedBox(height: 6), footer!],
        ],
      ),
    );
  }
}

/// A number that counts up to [value] (and from the old value when it changes). Mono digits,
/// with an optional Bricolage [suffix] ("%").
class CountUp extends StatelessWidget {
  const CountUp({super.key, required this.value, this.suffix = '', this.size = 40});

  final double? value;
  final String suffix;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final digits = TkType.mono(fontSize: size, fontWeight: FontWeight.w600, color: tk.ink).copyWith(height: 1.05);
    final tail = TkType.display(fontSize: size, color: tk.ink).copyWith(height: 1.05);
    if (value == null) return Text('–', style: digits);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value!),
      duration: TkMotion.of(context, const Duration(milliseconds: 550)),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => Text.rich(
        TextSpan(
          children: [
            TextSpan(text: '${v.round()}', style: digits),
            if (suffix.isNotEmpty) TextSpan(text: suffix, style: tail),
          ],
        ),
        semanticsLabel: '${value!.round()}$suffix',
      ),
    );
  }
}

/// "+3 pts vs last month" with a trend icon: mint-ink when it went the good way, danger when not.
class DeltaLine extends StatelessWidget {
  const DeltaLine({super.key, required this.change, this.note, this.upIsGood = true});

  final double? change;

  /// The words after the change; "vs last month" when null.
  final String? note;
  final bool upIsGood;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final k = context.t.reports.kpi;
    final words = note ?? k.vsLastMonth;
    final c = change;
    if (c == null) return MutedLine(k.noEarlier);
    final r = c.round();
    if (r == 0) return MutedLine(k.noChangeNote(note: words), icon: LucideIcons.minus);
    final good = (r > 0) == upIsGood;
    final color = good ? tk.mintInk : tk.danger;
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: [
        Icon(r > 0 ? LucideIcons.trendingUp : LucideIcons.trendingDown, size: 15, color: color),
        Text(
          changeText(c),
          style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: color),
        ),
        Text(words, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
      ],
    );
  }
}

/// A muted 13px line, optionally with an icon.
class MutedLine extends StatelessWidget {
  const MutedLine(this.text, {super.key, this.icon, this.color});

  final String text;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? context.tk.inkMuted;
    final label = Text(text, style: TkType.sans(fontSize: 13, color: c));
    if (icon == null) return label;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: c),
        const SizedBox(width: 5),
        Flexible(child: label),
      ],
    );
  }
}

/// The outline pill that opens a menu: leading icon, label, a chevron that turns 180° while
/// open. Shows a spinner instead of the icon while [busy].
class PillAnchor extends StatelessWidget {
  const PillAnchor({super.key, required this.label, required this.onTap, required this.open, this.icon, this.leading, this.busy = false, this.trailingNote, this.semanticLabel});

  final String label;
  final VoidCallback? onTap;
  final bool open;
  final IconData? icon;
  final Widget? leading;
  final bool busy;
  final String? trailingNote;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: busy ? null : onTap,
      semanticLabel: semanticLabel ?? label,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        height: 42,
        padding: EdgeInsets.fromLTRB(leading != null ? 4 : 14, 0, 12, 0),
        decoration: BoxDecoration(
          color: s.hovered || open ? tk.paperSunk : tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: open ? tk.ruleStrong : tk.rule),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (busy)
              SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: tk.ink))
            else if (leading != null)
              leading!
            else if (icon != null)
              Icon(icon, size: 18, color: tk.ink),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 14, fontWeight: leading != null ? FontWeight.w600 : FontWeight.w500, color: tk.ink),
              ),
            ),
            if (trailingNote != null) ...[const SizedBox(width: 6), Text(trailingNote!, style: TkType.sans(fontSize: 12, color: tk.inkMuted))],
            const SizedBox(width: 6),
            AnimatedRotation(
              turns: open ? .5 : 0,
              duration: TkMotion.of(context, const Duration(milliseconds: 200)),
              curve: TkMotion.easeOut,
              child: Icon(LucideIcons.chevronDown, size: 14, color: tk.inkMuted),
            ),
          ],
        ),
      ),
    );
  }
}

/// Holds the previous render at reduced opacity while a refetch runs (no skeleton, no jump).
class Refetching extends StatelessWidget {
  const Refetching({super.key, required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    opacity: active ? .5 : 1,
    duration: TkMotion.of(context, const Duration(milliseconds: 200)),
    child: IgnorePointer(ignoring: active, child: child),
  );
}

/// Colours for the question types as nominal marks (fills, never text).
Color typeColor(QuestionType type, TarkloColors tk) => switch (type) {
  QuestionType.mcq => tk.cobalt,
  QuestionType.msq => tk.mint,
  QuestionType.nat => tk.coral,
  QuestionType.subjective => tk.inkMuted,
  // The newer types reuse the pens in their deeper shades (marigold stays the AIs' own).
  QuestionType.fillBlank => tk.cobaltStrong,
  QuestionType.match => tk.mintInk,
  QuestionType.ordering => tk.coralInk,
};
