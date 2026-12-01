import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import '../state/paper_text.dart';
import '../state/papers_cubit.dart';
import 'paper_bits.dart';

/// The left column: All / Drafts / Ready and the paper cards.
class PaperListPane extends StatelessWidget {
  const PaperListPane({super.key, required this.state, required this.onSelect, required this.onFilter});

  final PapersState state;
  final ValueChanged<int> onSelect;
  final ValueChanged<PaperFilter> onFilter;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.papers.list;
    final visible = state.visible;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: TkTabs<PaperFilter>(
            dense: true,
            selected: state.filter,
            onChanged: onFilter,
            tabs: [
              TkTab(value: PaperFilter.all, label: l.all),
              TkTab(value: PaperFilter.draft, label: l.drafts),
              TkTab(value: PaperFilter.ready, label: l.ready),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (visible.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Text(
              l.empty,
              textAlign: TextAlign.center,
              style: TkType.sans(fontSize: 14, color: tk.inkMuted),
            ),
          )
        else
          Semantics(
            label: l.group,
            container: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, p) in visible.indexed)
                  Padding(
                    key: ValueKey(p.id),
                    padding: const EdgeInsets.only(bottom: 10),
                    child: TkEntrance(
                      index: 2 + (i < 8 ? i : 8),
                      child: PaperCard(paper: p, selected: p.id == state.selectedId, onTap: () => onSelect(p.id)),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// One paper: title, class · marks · time, status and question count. Hover lifts it; the
/// chosen one is outlined in cobalt with a soft halo.
class PaperCard extends StatelessWidget {
  const PaperCard({super.key, required this.paper, required this.selected, required this.onTap});

  final PaperSummary paper;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final meta = [if (paper.classLabel.isNotEmpty) paper.classLabel, marksText(paper.targetMarks), durationText(paper.durationMinutes)].join(' · ');
    return Semantics(
      selected: selected,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: paper.title,
        pressScale: .99,
        focusRadius: 18,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, const Duration(milliseconds: 180)),
          curve: TkMotion.easeOut,
          transform: Matrix4.translationValues(0, s.hovered && !selected ? -2 : 0, 0),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          decoration: BoxDecoration(
            color: tk.paperRaised,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: selected ? tk.cobalt : (s.hovered ? tk.ruleStrong.withValues(alpha: .5) : tk.rule), width: 1.5),
            boxShadow: [
              if (selected) BoxShadow(color: tk.cobaltSoft, spreadRadius: 3),
              if (s.hovered && !selected) ...TkShadow.raise(context),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                paper.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              const SizedBox(height: 3),
              Text(meta, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
              const SizedBox(height: 10),
              Row(
                children: [
                  PaperStatusPill(paper.status),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${questionsText(paper.questionCount)} · ${paperAgo(paper.updatedAt)}',
                      textAlign: TextAlign.right,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
