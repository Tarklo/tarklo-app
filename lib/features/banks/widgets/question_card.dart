import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/banks_cubit.dart';
import 'bits.dart';
import 'card_bodies.dart';
import 'question_more.dart';

/// What a card can ask the page to do.
class QuestionActions {
  const QuestionActions({
    required this.toggleSelect,
    required this.toggleOpen,
    required this.variants,
    required this.split,
    required this.edit,
    required this.duplicate,
    required this.delete,
    required this.move,
    required this.addToPaper,
    required this.retryPapers,
    required this.openPapers,
    required this.retryDetails,
    required this.convertToMcq,
  });

  final void Function(QuestionSummary q) toggleSelect, toggleOpen, variants, split, edit, duplicate, delete, retryDetails, convertToMcq;
  final void Function(QuestionSummary q, Bank to) move;
  final void Function(QuestionSummary q, PaperSummary paper) addToPaper;
  final VoidCallback retryPapers, openPapers;
}

/// One question: checkbox, type, difficulty, marks, the text with its variables, options with the
/// answer ticked, or the answer / marking-point count. Hover (or focus) shows Make variants, Split
/// into parts, Edit and More. Tapping the card opens its variables or marking points.
class QuestionCard extends StatefulWidget {
  const QuestionCard({super.key, required this.q, required this.state, required this.actions, this.compact = false});

  final QuestionSummary q;
  final BanksState state;
  final QuestionActions actions;

  /// Phone width: every action goes in the More menu.
  final bool compact;

  @override
  State<QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<QuestionCard> {
  bool _hover = false, _focus = false, _menu = false;

  void _syncMenu(bool open) {
    if (open == _menu) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _menu != open) setState(() => _menu = open);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final q = widget.q;
    final st = widget.state;
    final ref = q.ref;
    final selected = st.selected.contains(ref);
    final open = st.openRef == ref;
    final flashing = st.flash.contains(ref);
    final leaving = st.leaving.contains(ref);
    final details = st.details[ref];
    // Until the values load (or when the server has none) the chips show the variable names.
    final vars = details == null ? const <QuestionVariable>[] : variablesOf(details);
    final values = vars.isEmpty ? null : {for (final v in vars) v.name: v.value};
    final showActions = widget.compact || _hover || _focus || _menu;

    final border = flashing ? tk.mintInk : (selected ? tk.cobalt : (_hover ? tk.ruleStrong : tk.rule));
    final card = AnimatedContainer(
      duration: TkMotion.of(context, flashing ? const Duration(milliseconds: 300) : const Duration(milliseconds: 200)),
      curve: TkMotion.easeOut,
      decoration: BoxDecoration(
        color: selected ? Color.lerp(tk.paperRaised, tk.cobaltSoft, .35) : tk.paperRaised,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border, width: 1.5),
        boxShadow: [
          if (flashing) BoxShadow(color: tk.mintSoft, spreadRadius: 4),
          if (_hover && !flashing) BoxShadow(color: tk.ink.withValues(alpha: .06), blurRadius: 18, offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TkPressable(
            onTap: () => widget.actions.toggleOpen(q),
            semanticLabel: open ? context.t.banks.card.close : context.t.banks.card.open,
            pressScale: 1,
            focusRadius: 18,
            builder: (context, s) => Padding(
              padding: const EdgeInsets.fromLTRB(14, 16, 12, 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: BankCheckbox(checked: selected, label: context.t.banks.card.select, onChanged: () => widget.actions.toggleSelect(q)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CardMeta(q: q, fresh: st.fresh.contains(ref)),
                        const SizedBox(height: 6),
                        CardBody(q: q, values: values, query: st.query),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedOpacity(
                    opacity: showActions ? 1 : 0,
                    // Screen readers reach the actions even when the pointer isn't over the card.
                    alwaysIncludeSemantics: true,
                    duration: TkMotion.of(context, const Duration(milliseconds: 160)),
                    curve: TkMotion.easeOut,
                    child: AnimatedSlide(
                      offset: Offset(showActions ? 0 : .06, 0),
                      duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                      curve: TkMotion.easeOut,
                      child: _actions(context),
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: TkMotion.of(context, TkMotion.field),
            curve: TkMotion.easeOut,
            alignment: Alignment.topCenter,
            child: open
                ? QuestionMore(
                    q: q,
                    details: details,
                    loading: st.detailsLoading.contains(ref),
                    failed: st.detailsFailed.contains(ref),
                    onRetry: () => widget.actions.retryDetails(q),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onFocusChange: (f) => setState(() => _focus = f),
        child: AnimatedOpacity(
          opacity: leaving ? 0 : 1,
          duration: TkMotion.of(context, const Duration(milliseconds: 280)),
          curve: TkMotion.easeOut,
          child: AnimatedSlide(offset: Offset(leaving ? -.02 : 0, 0), duration: TkMotion.of(context, const Duration(milliseconds: 280)), curve: TkMotion.easeOut, child: card),
        ),
      ),
    );
  }

  Widget _actions(BuildContext context) {
    final q = widget.q;
    final a = widget.actions;
    final l = context.t.banks.cardMenu;
    final variants = canMakeVariants(q);
    final split = canSplit(q);
    final compact = widget.compact;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!compact && variants) TkIconButton(icon: LucideIcons.copy, label: l.makeVariants, onPressed: () => a.variants(q)),
        if (!compact && split) TkIconButton(icon: LucideIcons.split, label: l.split, onPressed: () => a.split(q)),
        if (!compact) TkIconButton(icon: LucideIcons.penLine, label: context.t.banks.common.edit, onPressed: () => a.edit(q)),
        TkMenu(
          width: 260,
          items: moveMenuItems(widget.state, q.bankId, (b) => a.move(q, b)),
          builder: (context, openMove, moveOpen) => TkMenu(
            width: 290,
            items: paperMenuItems(widget.state, (p) => a.addToPaper(q, p), onRetry: a.retryPapers, onOpenPapers: a.openPapers),
            builder: (context, openPaper, paperOpen) => TkMenu(
              width: 250,
              items: [
                if (compact && variants) TkMenuItem(label: l.makeVariants, icon: LucideIcons.copy, onTap: () => a.variants(q)),
                if (compact && split) TkMenuItem(label: l.split, icon: LucideIcons.split, onTap: () => a.split(q)),
                if (compact) TkMenuItem(label: context.t.banks.common.edit, icon: LucideIcons.penLine, onTap: () => a.edit(q)),
                TkMenuItem(label: l.duplicate, icon: LucideIcons.copy, onTap: () => a.duplicate(q)),
                if (canConvertToMcq(q)) TkMenuItem(label: l.convert, icon: LucideIcons.circleDot, onTap: () => a.convertToMcq(q)),
                TkMenuItem(
                  label: l.moveToBank,
                  icon: LucideIcons.folderInput,
                  onTap: () => openWithRoom(context, openMove, rows: widget.state.banks.length),
                ),
                TkMenuItem(
                  label: context.t.banks.common.addToPaper,
                  icon: LucideIcons.filePlus,
                  onTap: () => openWithRoom(context, openPaper, rows: (widget.state.draftPapers?.length ?? 1) + 1),
                ),
                const TkMenuItem.divider(),
                TkMenuItem(label: context.t.banks.common.delete, icon: LucideIcons.trash2, danger: true, onTap: () => a.delete(q)),
              ],
              builder: (context, openMore, moreOpen) {
                _syncMenu(moveOpen || paperOpen || moreOpen);
                return TkIconButton(
                  icon: LucideIcons.ellipsis,
                  label: l.more,
                  active: moreOpen || moveOpen || paperOpen,
                  onPressed: () => openWithRoom(context, openMore, rows: (compact ? 8 : 5) + (canConvertToMcq(q) ? 1 : 0)),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// Menus open downwards from their button. When a card sits low in the window, scroll it up
/// first so a menu of about [rows] rows fits below it.
Future<void> openWithRoom(BuildContext anchor, VoidCallback open, {int rows = 5}) async {
  final box = anchor.findRenderObject() as RenderBox?;
  if (box != null && box.attached && box.hasSize) {
    final bottom = box.localToGlobal(Offset(0, box.size.height)).dy;
    final need = (rows * 46 + 40).clamp(160, 440).toDouble();
    if (MediaQuery.sizeOf(anchor).height - bottom < need) {
      await Scrollable.ensureVisible(anchor, alignment: .2, duration: TkMotion.of(anchor, const Duration(milliseconds: 220)), curve: TkMotion.easeOut);
    }
  }
  if (anchor.mounted) open();
}

/// "Move to" and the teacher's other banks.
List<TkMenuItem> moveMenuItems(BanksState state, int fromBankId, ValueChanged<Bank> onPick) {
  final others = [
    for (final b in state.banks)
      if (b.id != fromBankId) b,
  ];
  final l = t.banks.cardMenu;
  if (others.isEmpty) return [TkMenuItem.header(l.noOtherTitle, subtitle: l.noOtherBody)];
  return [
    TkMenuItem.header(l.moveTo),
    for (final b in others) TkMenuItem(label: b.name, icon: LucideIcons.library, subtitle: questionCount(b.questionCount), onTap: () => onPick(b)),
  ];
}

/// The teacher's draft papers, or why there are none to show.
List<TkMenuItem> paperMenuItems(BanksState state, ValueChanged<PaperSummary> onPick, {required VoidCallback onRetry, required VoidCallback onOpenPapers}) {
  final l = t.banks.cardMenu;
  if (state.draftPapersFailed) {
    return [TkMenuItem.header(l.papersFailedTitle, subtitle: l.papersFailedBody), TkMenuItem(label: t.banks.common.tryAgain, icon: LucideIcons.refreshCw, onTap: onRetry)];
  }
  final papers = state.draftPapers;
  if (papers == null) return [TkMenuItem.header(l.papersLoading)];
  if (papers.isEmpty) {
    return [TkMenuItem.header(l.noPapersTitle, subtitle: l.noPapersBody), TkMenuItem(label: l.openPapers, icon: LucideIcons.arrowRight, onTap: onOpenPapers)];
  }
  return [
    TkMenuItem.header(l.addToDraft),
    for (final p in papers)
      TkMenuItem(
        label: p.title.isEmpty ? t.banks.common.untitledPaper : p.title,
        icon: LucideIcons.fileText,
        subtitle: [if (p.classLabel.isNotEmpty) p.classLabel, marksLabel(p.totalMarks)].join(' · '),
        onTap: () => onPick(p),
      ),
  ];
}
