import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/folio_cubit.dart';
import '../state/folio_models.dart';
import '../state/folio_state.dart';
import 'folio_bits.dart';

/// The right pane: what Folio is using for this chat (removable), and the teacher's documents
/// (upload, delete). In a pane it scrolls on its own; in the drawer the drawer scrolls it.
class FolioContextPane extends StatelessWidget {
  const FolioContextPane({super.key, required this.onUpload, this.scrolls = true, this.padding = const EdgeInsets.all(16)});

  final void Function({bool addToChat}) onUpload;
  final bool scrolls;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final state = context.watch<FolioCubit>().state;
    final cubit = context.read<FolioCubit>();
    final l = context.t.folio.context;
    final dt = context.t.folio.docs;
    final h4 = TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink);
    final sub = TkType.sans(fontSize: 13, color: tk.inkMuted);

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l.title, style: h4),
        const SizedBox(height: 2),
        Text(l.sub, style: sub),
        const SizedBox(height: 10),
        if (state.context.isEmpty) Text(l.empty, style: sub) else for (final chip in state.context) _ContextRow(key: ValueKey('${chip.kind.wire}:${chip.id}'), chip: chip),
        FolioInlineError(message: state.contextError),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Divider(height: 1, color: tk.rule),
        ),
        Row(
          children: [
            Expanded(child: Text(dt.title, style: h4)),
            TkButton(
              label: dt.upload,
              busyLabel: dt.uploading,
              busy: state.uploading,
              icon: LucideIcons.upload,
              variant: TkButtonVariant.outline,
              size: TkButtonSize.sm,
              onPressed: () => onUpload(),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(dt.sub, style: sub),
        FolioInlineError(message: state.docActionError),
        const SizedBox(height: 6),
        switch (state.docsStatus) {
          LoadStatus.loading => const TkLoading(padding: EdgeInsets.all(20)),
          LoadStatus.error => TkErrorState(message: state.docsError ?? docsLoadError, onRetry: cubit.loadDocuments, padding: const EdgeInsets.all(12)),
          LoadStatus.loaded when state.docs.isEmpty => Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusMd)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dt.emptyTitle,
                  style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
                ),
                const SizedBox(height: 2),
                Text(dt.emptyBody, style: sub),
              ],
            ),
          ),
          LoadStatus.loaded => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [for (final d in state.docs) _DocRow(key: ValueKey(d.id), doc: d, highlighted: d.id == state.highlightDocId)],
          ),
        },
        const SizedBox(height: 16),
        Text(l.onlySees, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
      ],
    );
    if (!scrolls) return content;
    return SingleChildScrollView(padding: padding, child: content);
  }
}

/// A chip as a row; Remove slides it out, then offers Undo.
class _ContextRow extends StatefulWidget {
  const _ContextRow({super.key, required this.chip});

  final ContextChip chip;

  @override
  State<_ContextRow> createState() => _ContextRowState();
}

class _ContextRowState extends State<_ContextRow> {
  bool _leaving = false;

  Future<void> _remove() async {
    if (_leaving) return;
    setState(() => _leaving = true);
    final d = TkMotion.of(context, const Duration(milliseconds: 200));
    if (d > Duration.zero) await Future<void>.delayed(d);
    if (!mounted) return;
    await removeChipWithUndo(context, widget.chip);
    if (mounted) setState(() => _leaving = false);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final d = TkMotion.of(context, const Duration(milliseconds: 220));
    return FolioAppear(
      offset: 8,
      duration: const Duration(milliseconds: 280),
      child: AnimatedSlide(
        offset: Offset(_leaving ? .04 : 0, 0),
        duration: d,
        curve: TkMotion.easeOut,
        child: AnimatedOpacity(
          opacity: _leaving ? 0 : 1,
          duration: d,
          child: Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.fromLTRB(10, 4, 4, 4),
            decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusMd)),
            child: Row(
              children: [
                Icon(chipIcon(widget.chip.kind), size: 16, color: tk.inkMuted),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.chip.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TkType.sans(fontSize: 14, color: tk.ink),
                  ),
                ),
                TkIconButton(
                  icon: LucideIcons.x,
                  label: context.t.folio.context.remove(label: widget.chip.label),
                  size: 28,
                  onPressed: _remove,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A document: name, size and pages, and where Folio is with it. Flashes cobalt-soft when a
/// source chip points at it or it was just uploaded.
class _DocRow extends StatefulWidget {
  const _DocRow({super.key, required this.doc, required this.highlighted});

  final FolioDocument doc;
  final bool highlighted;

  @override
  State<_DocRow> createState() => _DocRowState();
}

class _DocRowState extends State<_DocRow> with SingleTickerProviderStateMixin {
  late final AnimationController _flash = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
  bool _hover = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.highlighted && _flash.value == 0) _play();
  }

  @override
  void didUpdateWidget(covariant _DocRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.highlighted && !oldWidget.highlighted) _play();
  }

  void _play() {
    if (TkMotion.reduced(context)) return;
    _flash.forward(from: 0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Scrollable.ensureVisible(context, duration: const Duration(milliseconds: 280), curve: TkMotion.easeOut, alignment: .5);
    });
  }

  Future<void> _delete() async {
    final doc = widget.doc;
    final cubit = context.read<FolioCubit>();
    final d = context.t.folio.docs;
    final ok = await confirmTk(
      context,
      title: d.deleteTitle,
      body: d.deleteBody(name: doc.name),
      confirmLabel: d.deleteConfirm,
      danger: true,
    );
    if (ok) await cubit.deleteDocument(doc.id);
  }

  @override
  void dispose() {
    _flash.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final doc = widget.doc;
    final meta = [formatBytes(doc.sizeBytes), if (doc.pages > 0) context.t.folio.docs.pages(n: doc.pages)].join(' · ');
    final touch = MediaQuery.sizeOf(context).width < 760;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedBuilder(
        animation: _flash,
        builder: (context, child) {
          // Holds cobalt-soft for the first 40%, then fades out.
          final t = _flash.value;
          final a = !_flash.isAnimating ? 0.0 : (t < .4 ? 1.0 : 1 - TkMotion.easeOut.transform((t - .4) / .6));
          return Container(
            decoration: BoxDecoration(
              color: tk.cobaltSoft.withValues(alpha: a),
              borderRadius: BorderRadius.circular(10),
            ),
            child: child,
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 30,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(6)),
                child: Icon(LucideIcons.fileText, size: 15, color: tk.inkMuted),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doc.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 14, color: tk.ink),
                    ),
                    const SizedBox(height: 1),
                    Text(meta, style: TkType.mono(fontSize: 12, color: tk.inkMuted)),
                    const SizedBox(height: 2),
                    _DocStatus(doc: doc),
                  ],
                ),
              ),
              AnimatedOpacity(
                opacity: touch || _hover ? 1 : .55,
                duration: TkMotion.of(context, TkMotion.hover),
                child: TkIconButton(
                  icon: LucideIcons.trash2,
                  label: context.t.folio.docs.delete(name: doc.name),
                  size: 28,
                  onPressed: _delete,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DocStatus extends StatelessWidget {
  const _DocStatus({required this.doc});

  final FolioDocument doc;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = context.t.folio.docs.status;
    final (icon, text, color) = switch (doc.status) {
      DocumentStatus.uploaded => (LucideIcons.clock, s.uploaded, tk.inkMuted),
      DocumentStatus.reading => (LucideIcons.loaderCircle, s.reading, tk.folioInk),
      DocumentStatus.ready => (LucideIcons.check, s.ready, tk.mintInk),
      DocumentStatus.failed => (LucideIcons.circleAlert, s.failed, tk.danger),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(icon, size: 12, color: color),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(text, style: TkType.sans(fontSize: 12, color: color)),
            ),
          ],
        ),
        if (doc.status == DocumentStatus.reading)
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(TkSize.radiusPill),
              child: LinearProgressIndicator(minHeight: 4, color: tk.folio, backgroundColor: tk.paperSunk),
            ),
          ),
      ],
    );
  }
}
