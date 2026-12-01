import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/banks_cubit.dart';

enum _Mode { actions, move, paper }

/// The ink bar that rises from the bottom while questions are selected: Add to a paper, Move,
/// Delete and Clear. Move and Add to a paper turn the bar into the next step (pick a bank, pick
/// a draft paper) instead of opening a popup.
class BulkBar extends StatefulWidget {
  const BulkBar({
    super.key,
    required this.state,
    required this.onMove,
    required this.onAddToPaper,
    required this.onDelete,
    required this.onClear,
    required this.onRetryPapers,
    required this.onOpenPapers,
  });

  final BanksState state;
  final ValueChanged<Bank> onMove;
  final ValueChanged<PaperSummary> onAddToPaper;
  final VoidCallback onDelete, onClear, onRetryPapers, onOpenPapers;

  @override
  State<BulkBar> createState() => _BulkBarState();
}

class _BulkBarState extends State<BulkBar> {
  _Mode _mode = _Mode.actions;
  int _lastCount = 0;

  @override
  void didUpdateWidget(covariant BulkBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state.selected.isEmpty && _mode != _Mode.actions) _mode = _Mode.actions;
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final n = widget.state.selected.length;
    final show = n > 0;
    if (show) _lastCount = n;
    final count = show ? n : _lastCount;
    final width = MediaQuery.sizeOf(context).width;
    return IgnorePointer(
      ignoring: !show,
      child: AnimatedSlide(
        offset: Offset(0, show ? 0 : .5),
        duration: TkMotion.of(context, show ? const Duration(milliseconds: 320) : const Duration(milliseconds: 200)),
        curve: show ? TkMotion.spring : Curves.easeIn,
        child: AnimatedOpacity(
          opacity: show ? 1 : 0,
          duration: TkMotion.of(context, show ? const Duration(milliseconds: 200) : const Duration(milliseconds: 160)),
          child: Center(
            child: Semantics(
              container: true,
              label: context.t.banks.bulk.ariaSelected,
              child: Container(
                constraints: BoxConstraints(maxWidth: width - 32),
                padding: const EdgeInsets.fromLTRB(18, 8, 8, 8),
                decoration: BoxDecoration(
                  color: tk.ink,
                  borderRadius: BorderRadius.circular(TkSize.radiusPill),
                  boxShadow: [BoxShadow(color: Tk.ink.withValues(alpha: .28), blurRadius: 40, offset: const Offset(0, 16))],
                ),
                child: AnimatedSize(
                  duration: TkMotion.of(context, const Duration(milliseconds: 240)),
                  curve: TkMotion.easeOut,
                  child: AnimatedSwitcher(
                    duration: TkMotion.of(context, const Duration(milliseconds: 240)),
                    switchInCurve: TkMotion.easeOut,
                    transitionBuilder: (child, a) => FadeTransition(
                      opacity: a,
                      child: SlideTransition(
                        position: Tween(begin: const Offset(.04, 0), end: Offset.zero).animate(a),
                        child: child,
                      ),
                    ),
                    child: KeyedSubtree(key: ValueKey(_mode), child: _content(context, count)),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, int count) {
    final tk = context.tk;
    final l = context.t.banks.bulk;
    // On a phone the actions are icons (each still named for screen readers and tooltips).
    final compact = MediaQuery.sizeOf(context).width < 520;
    final label = TextStyle(color: tk.paper);
    final countText = AnimatedSwitcher(
      duration: TkMotion.of(context, const Duration(milliseconds: 220)),
      transitionBuilder: (child, a) => FadeTransition(
        opacity: a,
        child: SlideTransition(
          position: Tween(begin: const Offset(0, -.3), end: Offset.zero).animate(CurvedAnimation(parent: a, curve: TkMotion.spring)),
          child: child,
        ),
      ),
      child: Text(
        '$count',
        key: ValueKey(count),
        style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.paper),
      ),
    );
    switch (_mode) {
      case _Mode.actions:
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              countText,
              Text(' ${l.selected}', style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600).merge(label)),
              const SizedBox(width: 14),
              _BarButton(label: context.t.banks.common.addToPaper, icon: LucideIcons.filePlus, lead: true, iconOnly: compact, onTap: () => setState(() => _mode = _Mode.paper)),
              if (compact) const SizedBox(width: 4),
              _BarButton(label: l.move, icon: LucideIcons.folderInput, iconOnly: compact, onTap: () => setState(() => _mode = _Mode.move)),
              _BarButton(label: context.t.banks.common.delete, icon: LucideIcons.trash2, iconOnly: compact, onTap: widget.onDelete),
              _BarIcon(icon: LucideIcons.x, label: l.clearSelection, onTap: widget.onClear),
            ],
          ),
        );
      case _Mode.move:
        final others = [
          for (final b in widget.state.banks)
            if (b.id != widget.state.selectedBankId) b,
        ];
        return _step(
          context,
          title: l.moveTitle(n: count),
          children: others.isEmpty
              ? [Text(l.noOtherBanks, style: TkType.sans(fontSize: 14, color: tk.paper))]
              : [for (final b in others) _BarButton(label: b.name, icon: LucideIcons.library, onTap: () => widget.onMove(b))],
        );
      case _Mode.paper:
        final papers = widget.state.draftPapers;
        final List<Widget> children;
        if (widget.state.draftPapersFailed) {
          children = [
            Text(l.papersFailed, style: TkType.sans(fontSize: 14, color: tk.paper)),
            _BarButton(label: context.t.banks.common.tryAgain, icon: LucideIcons.refreshCw, onTap: widget.onRetryPapers),
          ];
        } else if (papers == null) {
          children = [Text(l.papersLoading, style: TkType.sans(fontSize: 14, color: tk.paper))];
        } else if (papers.isEmpty) {
          children = [
            Text(l.noPapers, style: TkType.sans(fontSize: 14, color: tk.paper)),
            _BarButton(label: l.openPapers, icon: LucideIcons.arrowRight, onTap: widget.onOpenPapers),
          ];
        } else {
          children = [
            for (final p in papers)
              _BarButton(label: p.title.isEmpty ? context.t.banks.common.untitledPaper : p.title, icon: LucideIcons.fileText, onTap: () => widget.onAddToPaper(p)),
          ];
        }
        return _step(
          context,
          title: l.addTitle(n: count),
          children: children,
        );
    }
  }

  Widget _step(BuildContext context, {required String title, required List<Widget> children}) {
    final tk = context.tk;
    final l = context.t.banks.bulk;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _BarIcon(icon: LucideIcons.arrowLeft, label: l.back, onTap: () => setState(() => _mode = _Mode.actions)),
        const SizedBox(width: 6),
        Text(
          title,
          style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.paper),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [for (final c in children) Padding(padding: const EdgeInsets.only(right: 4), child: c)],
            ),
          ),
        ),
        _BarIcon(icon: LucideIcons.x, label: l.clearSelection, onTap: widget.onClear),
      ],
    );
  }
}

class _BarButton extends StatelessWidget {
  const _BarButton({required this.label, required this.icon, required this.onTap, this.lead = false, this.iconOnly = false});

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool lead;
  final bool iconOnly;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: label,
      builder: (context, s) {
        final bg = lead ? (s.hovered ? tk.paperSunk : tk.paper) : tk.paper.withValues(alpha: s.hovered ? .12 : 0);
        final fg = lead ? tk.ink : tk.paper;
        if (iconOnly) {
          return Tooltip(
            message: label,
            waitDuration: const Duration(milliseconds: 600),
            child: AnimatedContainer(
              duration: TkMotion.of(context, TkMotion.hover),
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
              child: Icon(icon, size: 16, color: fg),
            ),
          );
        }
        return AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: fg),
              const SizedBox(width: 6),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 220),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: fg),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BarIcon extends StatelessWidget {
  const _BarIcon({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Tooltip(
      message: label,
      waitDuration: const Duration(milliseconds: 600),
      child: TkPressable(
        onTap: onTap,
        semanticLabel: label,
        pressScale: .92,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: tk.paper.withValues(alpha: s.hovered ? .12 : 0),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 16, color: tk.paper),
        ),
      ),
    );
  }
}
