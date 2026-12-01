import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import '../state/paper_text.dart';
import '../state/print_logic.dart';

/// Ready (mint, with a tick) or Draft.
class PaperStatusPill extends StatelessWidget {
  const PaperStatusPill(this.status, {super.key});

  final PaperStatus status;

  @override
  Widget build(BuildContext context) {
    final ready = status == PaperStatus.ready;
    return AnimatedSwitcher(
      duration: TkMotion.of(context, const Duration(milliseconds: 200)),
      transitionBuilder: (child, a) => FadeTransition(
        opacity: a,
        child: ScaleTransition(
          scale: Tween(begin: .85, end: 1.0).animate(CurvedAnimation(parent: a, curve: TkMotion.spring)),
          child: child,
        ),
      ),
      child: ready
          ? TkPill(key: const ValueKey('ready'), label: context.t.papers.list.statusReady, icon: LucideIcons.check, tone: TkTone.mint)
          : TkPill(key: const ValueKey('draft'), label: context.t.papers.list.statusDraft, icon: LucideIcons.penLine),
    );
  }
}

/// An error that stays where it happened (never a toast), with an optional close.
class InlineError extends StatelessWidget {
  const InlineError({super.key, required this.message, this.onDismiss, this.onRetry});

  final String message;
  final VoidCallback? onDismiss;
  final VoidCallback? onRetry;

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
            const SizedBox(width: 8),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(message, style: TkType.sans(fontSize: 14, color: tk.ink)),
              ),
            ),
            if (onRetry != null)
              TkButton(label: context.t.papers.common.tryAgain, icon: LucideIcons.refreshCw, size: TkButtonSize.sm, variant: TkButtonVariant.ghost, onPressed: onRetry),
            if (onDismiss != null) TkIconButton(icon: LucideIcons.x, label: context.t.papers.common.dismiss, onPressed: onDismiss),
          ],
        ),
      ),
    );
  }
}

/// Opens from zero height and then fades in (a field or block appearing or leaving).
class AppearSize extends StatelessWidget {
  const AppearSize({super.key, required this.visible, required this.child});

  final bool visible;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizeEase(
      child: AnimatedSwitcher(
        duration: TkMotion.of(context, const Duration(milliseconds: 200)),
        child: visible ? KeyedSubtree(key: const ValueKey(true), child: child) : const SizedBox(key: ValueKey(false), width: double.infinity),
      ),
    );
  }
}

/// Eases its height to its child's (280ms). With reduced motion the size simply changes:
/// AnimatedSize with a zero duration would re-dirty itself during layout.
class SizeEase extends StatelessWidget {
  const SizeEase({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (TkMotion.reduced(context)) return child;
    return AnimatedSize(duration: TkMotion.field, curve: TkMotion.easeOut, alignment: Alignment.topCenter, child: child);
  }
}

/// The dashed "Add from banks or past assignments" button at the foot of a section.
class DashedAddButton extends StatelessWidget {
  const DashedAddButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onPressed,
      semanticLabel: label,
      pressScale: .98,
      focusRadius: TkSize.radiusMd,
      builder: (context, s) {
        final c = s.hovered ? tk.cobalt : tk.inkMuted;
        return CustomPaint(
          painter: _DashedBorder(color: s.hovered ? tk.cobalt : tk.ruleStrong, radius: TkSize.radiusMd),
          child: SizedBox(
            height: 38,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(LucideIcons.plus, size: 15, color: c),
                const SizedBox(width: 6),
                Flexible(
                  child: AnimatedDefaultTextStyle(
                    duration: TkMotion.of(context, TkMotion.hover),
                    style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: c),
                    child: Text(label, overflow: TextOverflow.ellipsis),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DashedBorder extends CustomPainter {
  _DashedBorder({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final path = Path()..addRRect(RRect.fromRectAndRadius((Offset.zero & size).deflate(.75), Radius.circular(radius)));
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 9) {
        canvas.drawPath(metric.extractPath(d, d + 5), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorder old) => old.color != color || old.radius != radius;
}

/// A count line ("3 papers") with its number set in [mono]: [line] says the count with the number
/// left out (see `papersLine`), [number] goes where the language puts it.
List<InlineSpan> countSpans(String Function(String value) line, String number, TextStyle mono) {
  final (before, after) = around(line);
  return [if (before.isNotEmpty) TextSpan(text: before), TextSpan(text: number, style: mono), if (after.isNotEmpty) TextSpan(text: after)];
}

/// "MCQ · Medium · 2 marks · Ohm's law"; a group: "Group · 3 parts · Medium · 6 marks · Ohm's law".
String questionMeta(QuestionSummary q, {String? tail}) => [
  typeLabel(q.type),
  partsLabel(q),
  if (q.difficulty != Difficulty.none) difficultyLabel(q.difficulty),
  marksText(q.points),
  tail ?? q.bankName,
].where((s) => s.isNotEmpty).join(' · ');

/// A group's parts under its row: "(a) Find the potential difference… · Numerical · 2 marks".
class GroupParts extends StatelessWidget {
  const GroupParts({super.key, required this.group, this.top = 6});

  final QuestionSummary group;
  final double top;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    if (!group.isGroup || group.children.isEmpty) return const SizedBox.shrink();
    final style = TkType.sans(fontSize: 12.5, color: tk.ink).copyWith(height: 18 / 12.5);
    final muted = TkType.sans(fontSize: 12, color: tk.inkMuted);
    return Container(
      margin: EdgeInsets.only(top: top),
      padding: const EdgeInsets.only(left: 10),
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: tk.rule, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, c) in group.children.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '(${partLetter(i)}) ',
                      style: TkType.mono(fontSize: 12, color: tk.inkMuted),
                    ),
                    TextSpan(text: listText(c), style: style),
                    TextSpan(text: ' · ${typeLabel(c.type)} · ${marksText(c.points)}', style: muted),
                  ],
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }
}
