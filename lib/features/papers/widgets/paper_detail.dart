import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import '../state/paper_text.dart';
import '../state/papers_cubit.dart';
import 'marks_meter.dart';
import 'paper_bits.dart';
import 'paper_preview.dart';
import 'paper_sections.dart';
import 'folio_offer.dart';

/// What the detail asks of the page: the actions that need a context which outlives the
/// chosen paper (toasts, the add drawer, confirming, navigating).
abstract interface class PaperActions {
  void download();
  void delete();
  void giveToClass();
  void addTo(int section);
  void remove(int section, int index);
}

/// The chosen paper: title and status, the marks meter, Folio's offer, the sections and the
/// live preview.
class PaperDetailPane extends StatelessWidget {
  const PaperDetailPane({super.key, required this.state, required this.actions, this.quiet = false});

  final PapersState state;
  final PaperActions actions;

  /// Another step has the view's one primary button (New paper is open).
  final bool quiet;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cubit = context.read<PapersCubit>();
    final narrow = MediaQuery.sizeOf(context).width < 720;
    final l = context.t.papers.detail;
    final Widget content;
    if (state.selectedId == null) {
      content = TkEmptyState(key: const ValueKey('none'), title: l.pick);
    } else if (state.detailStatus == LoadStatus.loading || (state.detailStatus == LoadStatus.loaded && state.detail == null)) {
      content = SizedBox(
        key: const ValueKey('loading'),
        height: 420,
        child: TkLoading(label: l.opening),
      );
    } else if (state.detailStatus == LoadStatus.error) {
      content = TkErrorState(key: const ValueKey('error'), message: state.detailError ?? '', onRetry: cubit.reloadDetail);
    } else {
      content = _Loaded(key: ValueKey('paper-${state.selectedId}'), state: state, paper: state.detail!, quiet: quiet, actions: actions);
    }
    return Container(
      padding: EdgeInsets.fromLTRB(narrow ? 16 : 26, narrow ? 18 : 24, narrow ? 16 : 26, narrow ? 18 : 26),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: tk.rule),
      ),
      child: AnimatedSwitcher(
        duration: TkMotion.of(context, const Duration(milliseconds: 260)),
        reverseDuration: TkMotion.of(context, const Duration(milliseconds: 120)),
        switchInCurve: TkMotion.easeOut,
        switchOutCurve: Curves.easeIn,
        layoutBuilder: (current, previous) => Stack(alignment: Alignment.topCenter, children: [...previous, ?current]),
        transitionBuilder: (child, a) => FadeTransition(
          opacity: a,
          child: SlideTransition(
            position: Tween(begin: const Offset(0, .01), end: Offset.zero).animate(a),
            child: child,
          ),
        ),
        child: content,
      ),
    );
  }
}

class _Loaded extends StatelessWidget {
  const _Loaded({super.key, required this.state, required this.paper, required this.quiet, required this.actions});

  final PapersState state;
  final PaperDetail paper;
  final bool quiet;
  final PaperActions actions;

  PapersCubit _cubit(BuildContext context) => context.read<PapersCubit>();

  @override
  Widget build(BuildContext context) {
    final cubit = _cubit(context);
    final setB = state.showSetB && paper.hasSetB;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Head(paper: paper, state: state, quiet: quiet, onDownload: actions.download, onGive: actions.giveToClass, onDelete: actions.delete),
        AppearSize(
          visible: state.downloadError != null,
          child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: InlineError(message: state.downloadError ?? '', onRetry: actions.download),
          ),
        ),
        const SizedBox(height: 18),
        MarksMeter(paper: paper),
        AppearSize(
          visible: state.saveError != null,
          child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: InlineError(message: state.saveError ?? '', onDismiss: cubit.dismissSaveError),
          ),
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, c) {
            final wide = c.maxWidth >= 760;
            final work = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FolioOffer(
                  paper: paper,
                  note: state.folioNote,
                  makingSetB: state.makingSetB,
                  onDraft: cubit.askFolioToDraft,
                  onMakeSetB: cubit.makeSetB,
                  onDismiss: cubit.dismissFolioNote,
                ),
                PaperSections(paper: paper, flash: state.flash, onMove: cubit.moveQuestion, onRemove: actions.remove, onAdd: actions.addTo, onRename: cubit.renameSectionAt),
              ],
            );
            final preview = PaperPreview(
              paper: paper,
              showKey: state.showKey,
              setB: setB,
              fresh: state.flash,
              onToggleKey: cubit.toggleKey,
              onSet: (b) => cubit.showSet(b: b),
              height: wide ? 620 : 540,
            );
            if (!wide) return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [work, const SizedBox(height: 20), preview]);
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: work),
                const SizedBox(width: 20),
                SizedBox(width: 390, child: preview),
              ],
            );
          },
        ),
      ],
    );
  }
}

/// Title, class · subject · time · edited, the status pill; the paper menu and Download PDF.
class _Head extends StatelessWidget {
  const _Head({required this.paper, required this.state, required this.quiet, required this.onDownload, required this.onGive, required this.onDelete});

  final PaperDetail paper;
  final PapersState state;
  final bool quiet;
  final VoidCallback onDownload, onGive, onDelete;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.papers.detail;
    final meta = [
      if (paper.classLabel.isNotEmpty) paper.classLabel,
      if (paper.subject.isNotEmpty) paper.subject,
      durationText(paper.durationMinutes),
      paperEdited(paper.updatedAt),
    ].join(' · ');
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(paper.title, style: TkType.display(fontSize: 30, color: tk.ink).copyWith(height: 1.1)),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(meta, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
            PaperStatusPill(paper.status),
          ],
        ),
      ],
    );
    final download = TkButton(
      label: l.download,
      icon: LucideIcons.download,
      variant: quiet ? TkButtonVariant.outline : TkButtonVariant.primary,
      busy: state.downloading,
      busyLabel: l.preparing,
      success: state.downloaded,
      successLabel: l.downloaded,
      onPressed: onDownload,
    );
    // [shrink]: on a phone the buttons sit under the title and may have to share the width.
    Widget acts({required bool shrink}) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TkMenu(
          width: 220,
          items: [
            TkMenuItem(label: l.give, icon: LucideIcons.send, onTap: onGive),
            const TkMenuItem.divider(),
            TkMenuItem(label: l.delete, icon: LucideIcons.trash2, danger: true, onTap: state.deleting ? null : onDelete),
          ],
          builder: (context, open, isOpen) => TkIconButton(icon: LucideIcons.ellipsis, label: l.options, active: isOpen, onPressed: open),
        ),
        const SizedBox(width: 8),
        if (shrink) Flexible(child: download) else download,
      ],
    );
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 560) {
          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [title, const SizedBox(height: 12), acts(shrink: true)]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: title),
            const SizedBox(width: 16),
            acts(shrink: false),
          ],
        );
      },
    );
  }
}
