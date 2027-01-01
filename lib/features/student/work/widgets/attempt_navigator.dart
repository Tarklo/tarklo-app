import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/work_items.dart';
import '../state/work_state.dart';
import 'work_header.dart';

/// The question tiles: answered (cobalt-soft), not answered (outlined), the current one (ink ring)
/// and flagged (a small flag). Then the legend and Review and submit.
class AttemptNavigator extends StatelessWidget {
  const AttemptNavigator({super.key, required this.state, required this.step, required this.onGo, required this.onReview, this.compact = false});

  final WorkState state;
  final WorkStep step;
  final ValueChanged<int> onGo;
  final VoidCallback onReview;

  /// A strip above the question on narrow screens.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.attempt;
    final items = state.items;
    final due = state.detail?.dueAt;
    final tiles = [
      for (var i = 0; i < items.length; i++)
        NavTile(
          number: items[i].number,
          answered: items[i].answered(state.responses),
          flagged: items[i].flagged(state.flags),
          current: step == QuestionStep(i),
          onTap: () => onGo(i),
        ),
    ];
    final count = Text(
      l.answeredOf(answered: state.answeredCount, total: items.length),
      style: TkType.sans(fontSize: 13, color: tk.inkMuted),
    );
    if (compact) {
      return WorkBox(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 10,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  l.questions,
                  style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
                ),
                count,
                TkLink(label: l.reviewSubmit, icon: LucideIcons.arrowRight, onPressed: onReview),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [for (final t in tiles) SizedBox(width: 42, child: t)]),
          ],
        ),
      );
    }
    return WorkBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.questions,
            style: TkType.sans(fontSize: 17, fontWeight: FontWeight.w600, color: tk.ink),
          ),
          const SizedBox(height: 2),
          count,
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, c) {
              final w = (c.maxWidth - 8 * 3) / 4;
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [for (final t in tiles) SizedBox(width: w, child: t)],
              );
            },
          ),
          const SizedBox(height: 14),
          const _Legend(),
          const SizedBox(height: 14),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: TkButton(label: l.reviewSubmit, icon: LucideIcons.listChecks, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: onReview),
          ),
          const SizedBox(height: 12),
          Text(
            due == null ? l.saves : l.savesBefore(date: tkDate(due)),
            style: TkType.sans(fontSize: 12, color: tk.inkMuted).copyWith(height: 1.45),
          ),
        ],
      ),
    );
  }
}

/// One numbered tile.
class NavTile extends StatelessWidget {
  const NavTile({super.key, required this.number, required this.answered, required this.flagged, required this.current, required this.onTap});

  final int number;
  final bool answered;
  final bool flagged;
  final bool current;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.attempt;
    final label = [l.tileQuestion(n: number), answered ? l.tileAnswered : l.tileNotAnswered, if (flagged) l.tileFlagged, if (current) l.tileCurrent].join(', ');
    return Semantics(
      selected: current,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: label,
        focusRadius: 12,
        pressScale: .95,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          height: 42,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: answered ? tk.actionSoft : (s.hovered ? tk.paperSunk : tk.paperRaised),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: current ? tk.ink : (answered ? tk.ruleStrong.clear : tk.ruleStrong), width: current ? 2.5 : 1.5),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Text(
                '$number',
                style: TkType.mono(fontSize: 15, fontWeight: FontWeight.w600, color: answered ? tk.actionInk : tk.ink),
              ),
              if (flagged) Positioned(top: 3, right: 4, child: Icon(LucideIcons.flag, size: 11, color: tk.ink)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.attempt;
    final style = TkType.sans(fontSize: 12.5, color: tk.inkMuted);
    Widget row(Widget mark, String text) => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(width: 16, child: Center(child: mark)),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
    Widget box({Color? fill, Color? border}) => Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(4),
        border: border == null ? null : Border.all(color: border, width: 1.5),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        row(box(fill: tk.actionSoft), l.legendAnswered),
        row(box(border: tk.ruleStrong), l.legendNotAnswered),
        row(Icon(LucideIcons.flag, size: 12, color: tk.ink), l.legendFlagged),
      ],
    );
  }
}
