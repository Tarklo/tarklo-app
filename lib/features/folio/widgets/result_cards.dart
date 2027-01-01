import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/folio_models.dart';
import '../state/folio_text.dart';
import 'folio_bits.dart';

/// The card at the end of a Folio answer, by `card.kind`: questions, students or a plan.
/// Actions that need the Folio service (saving drafts, practice sets) say so inline.
class ResultCard extends StatefulWidget {
  const ResultCard({super.key, required this.card, required this.onUnavailable});

  final ChatCard card;

  /// An action needed the Folio service.
  final VoidCallback onUnavailable;

  @override
  State<ResultCard> createState() => _ResultCardState();
}

class _ResultCardState extends State<ResultCard> {
  bool _notice = false;

  void _unavailable() {
    setState(() => _notice = true);
    widget.onUnavailable();
  }

  @override
  Widget build(BuildContext context) {
    final card = widget.card;
    final (rows, actions) = switch (card.kind) {
      ChatCardKind.questions => (_questions(context), _questionActions()),
      ChatCardKind.students => (_students(context), _studentActions()),
      ChatCardKind.plan => (_plan(context), const <Widget>[]),
      // Drawn by ApprovalCard, not here.
      ChatCardKind.approval => (const <Widget>[], const <Widget>[]),
      ChatCardKind.unknown => (const <Widget>[], const <Widget>[]),
    };
    if (rows.isEmpty) return const SizedBox.shrink();
    final tk = context.tk;
    return FolioAppear(
      offset: 10,
      duration: const Duration(milliseconds: 380),
      child: Container(
        margin: const EdgeInsets.only(top: 6, bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: tk.rule, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < rows.length; i++) ...[if (i > 0 && card.kind != ChatCardKind.plan) Divider(height: 1, color: tk.rule), rows[i]],
            if (actions.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(6, 8, 6, 2),
                child: Wrap(spacing: 8, runSpacing: 8, children: actions),
              ),
            AnimatedSize(
              duration: sizeDuration(context, TkMotion.field),
              curve: TkMotion.easeOut,
              child: _notice ? const Padding(padding: EdgeInsets.only(top: 10), child: FolioNotConnected(compact: true)) : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _questions(BuildContext context) {
    final tk = context.tk;
    final items = [for (var i = 0; i < widget.card.items.length; i++) QuestionCardItem.fromJson(widget.card.items[i], i)];
    return [
      for (final q in items)
        if (q.text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 9),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 22,
                  child: Text(
                    '${q.number}',
                    style: TkType.mono(fontSize: 13, fontWeight: FontWeight.w600, color: tk.inkMuted),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        q.text,
                        style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 21 / 14),
                      ),
                      if (q.type.isNotEmpty) ...[const SizedBox(height: 4), _TypeBadge(q.type)],
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (q.points != null) Text(folioMarks(q.points!), style: TkType.mono(fontSize: 12, color: tk.inkMuted)),
                    if (q.difficulty.isNotEmpty) ...[const SizedBox(height: 4), _DifficultyTag(q.difficulty)],
                  ],
                ),
              ],
            ),
          ),
    ];
  }

  List<Widget> _questionActions() {
    final l = context.t.folio.card;
    return [
      TkButton(label: l.saveToBank, icon: LucideIcons.library, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: _unavailable),
      TkButton(label: l.addToPaper, icon: LucideIcons.filePlus, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: _unavailable),
      TkButton(label: l.edit, icon: LucideIcons.penLine, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: _unavailable),
    ];
  }

  List<Widget> _students(BuildContext context) {
    final tk = context.tk;
    final items = [for (final j in widget.card.items) StudentCardItem.fromJson(j)];
    return [
      for (final s in items)
        if (s.name.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            child: Row(
              children: [
                TkAvatar(initials: s.initials, seed: s.id.isEmpty ? s.name : s.id, size: 34),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.name,
                        style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
                      ),
                      if (s.lines.isNotEmpty) Text(s.lines.join(' · '), style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                TkButton(
                  label: context.t.folio.card.report,
                  icon: LucideIcons.chartColumn,
                  variant: TkButtonVariant.outline,
                  size: TkButtonSize.sm,
                  onPressed: s.reportLink == null ? null : () => context.go(s.reportLink!),
                ),
              ],
            ),
          ),
    ];
  }

  List<Widget> _studentActions() => [
    TkButton(
      label: widget.card.items.length == 2 ? context.t.folio.card.practiceBoth : context.t.folio.card.practice,
      icon: LucideIcons.filePlus,
      variant: TkButtonVariant.outline,
      size: TkButtonSize.sm,
      onPressed: _unavailable,
    ),
  ];

  List<Widget> _plan(BuildContext context) {
    final tk = context.tk;
    final items = [
      for (final j in widget.card.items)
        if (PlanCardItem.fromJson(j).text.isNotEmpty) PlanCardItem.fromJson(j),
    ];
    return [
      for (var i = 0; i < items.length; i++)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: SizedBox(
                    width: 56,
                    child: Text(items[i].time, style: TkType.mono(fontSize: 13, color: tk.inkMuted)),
                  ),
                ),
                // The timeline: a dot per step on one hairline.
                SizedBox(
                  width: 14,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      if (items.length > 1)
                        Positioned(
                          top: i == 0 ? 14 : 0,
                          bottom: i == items.length - 1 ? null : 0,
                          height: i == items.length - 1 ? 14 : null,
                          child: Container(width: 1.5, color: tk.rule),
                        ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: tk.paperRaised,
                            shape: BoxShape.circle,
                            border: Border.all(color: tk.ruleStrong, width: 1.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      items[i].text,
                      style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
    ];
  }
}

/// A question type with its icon ("MCQ", "Numerical"), in the language showing now.
class _TypeBadge extends StatelessWidget {
  const _TypeBadge(this.wire);

  /// mcq, msq, nat, fill_blank, match, ordering, group; anything else reads as written.
  final String wire;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(TkQuestionTypes.icon(wire), size: 14, color: tk.inkMuted),
        const SizedBox(width: 5),
        Text(
          folioTypeLabel(wire),
          style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: tk.inkMuted),
        ),
      ],
    );
  }
}

/// Difficulty as a word with a pen-coloured dot: easy = mint, medium = marigold, hard = coral.
class _DifficultyTag extends StatelessWidget {
  const _DifficultyTag(this.difficulty);

  final String difficulty;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final d = difficulty.toLowerCase();
    if (d.isEmpty) return const SizedBox.shrink();
    final color = switch (d) {
      'easy' => tk.mint,
      'medium' => tk.marigold,
      _ => tk.coral,
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          folioDifficultyLabel(d),
          style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w500, color: tk.inkMuted),
        ),
      ],
    );
  }
}
