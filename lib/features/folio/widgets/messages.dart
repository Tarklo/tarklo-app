import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/folio_cubit.dart';
import '../../folio_voice/widgets/readback_card.dart';
import '../state/folio_models.dart';
import 'approval_card.dart';
import 'result_cards.dart';
import 'folio_bits.dart';

/// The widest a message gets: 88% of the thread, at most 640px.
double _maxWidth(BuildContext context, double available) => math.min(640, available * .88);

/// The teacher's message, on the right in an ink bubble. Says when it's still sending,
/// didn't send (with Try again) or was stopped.
class TeacherBubble extends StatelessWidget {
  const TeacherBubble({super.key, required this.item, required this.available});

  final TeacherItem item;
  final double available;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.folio.thread;
    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: _maxWidth(context, available)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            AnimatedOpacity(
              opacity: item.status == SendStatus.sending ? .7 : 1,
              duration: TkMotion.of(context, TkMotion.hover),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
                decoration: BoxDecoration(
                  color: tk.ink,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(6),
                  ),
                ),
                child: SelectableText(
                  item.text,
                  style: TkType.sans(fontSize: 15, color: tk.paper).copyWith(height: 22 / 15),
                ),
              ),
            ),
            switch (item.status) {
              SendStatus.sending => _status(context, l.sending, spinner: true),
              SendStatus.stopped => _status(context, l.stoppedMine),
              SendStatus.failed => Padding(
                padding: const EdgeInsets.only(top: 4),
                child: FolioInlineError(message: item.error ?? sendError, actionLabel: l.tryAgain, onAction: () => context.read<FolioCubit>().retrySend(item.key)),
              ),
              SendStatus.sent => const SizedBox.shrink(),
            },
          ],
        ),
      ),
    );
  }

  Widget _status(BuildContext context, String text, {bool spinner = false}) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(top: 5, right: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (spinner) ...[SizedBox(width: 11, height: 11, child: CircularProgressIndicator(strokeWidth: 1.5, color: tk.inkMuted)), const SizedBox(width: 6)],
          Text(text, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
        ],
      ),
    );
  }
}

/// Folio's lines: avatar on the left, then the avatar's body.
class _FolioRow extends StatelessWidget {
  const _FolioRow({required this.available, required this.child});

  final double available;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: _maxWidth(context, available)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FolioAvatar(),
            const SizedBox(width: 10),
            Flexible(child: child),
          ],
        ),
      ),
    );
  }
}

/// A saved answer from Folio: "How Folio did it", the text, a result card and source chips.
/// Copy and Try again show on hover or focus.
class FolioBubble extends StatefulWidget {
  const FolioBubble({super.key, required this.message, required this.available, required this.onSource, this.alwaysShowActions = false});

  final ChatMessage message;
  final double available;
  final ValueChanged<String> onSource;
  final bool alwaysShowActions;

  @override
  State<FolioBubble> createState() => _FolioBubbleState();
}

class _FolioBubbleState extends State<FolioBubble> {
  bool _hover = false, _focus = false, _notice = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final m = widget.message;
    final paragraphs = m.text.split(RegExp(r'\n\s*\n')).map((p) => p.trim()).where((p) => p.isNotEmpty).toList();
    final docs = context.select((FolioCubit c) => c.state.docs);
    final cubit = context.read<FolioCubit>();
    final l = context.t.folio.thread;
    return _FolioRow(
      available: widget.available,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onFocusChange: (v) => setState(() => _focus = v),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (m.steps.isNotEmpty) ...[FolioSteps(steps: m.steps), const SizedBox(height: 10)],
              for (final p in paragraphs)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: SelectableText(
                    p,
                    style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 23 / 15),
                  ),
                ),
              if (ApprovalProposal.of(m.card) != null) _ApprovalTile(message: m) else if (m.card != null) ResultCard(card: m.card!, onUnavailable: cubit.folioUnavailable),
              if (m.sources.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [for (final s in m.sources) _SourceChip(label: s, onTap: documentForSource(s, docs) == null ? null : () => widget.onSource(s))],
                  ),
                ),
              AnimatedOpacity(
                opacity: widget.alwaysShowActions || _hover || _focus ? 1 : 0,
                duration: TkMotion.of(context, TkMotion.hover),
                child: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TkIconButton(
                        icon: LucideIcons.copy,
                        label: l.copy,
                        size: 30,
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: m.text));
                          TkToast.show(context, l.copied);
                        },
                      ),
                      TkIconButton(
                        icon: LucideIcons.refreshCw,
                        label: l.tryAgain,
                        size: 30,
                        onPressed: () {
                          setState(() => _notice = true);
                          cubit.folioUnavailable();
                        },
                      ),
                    ],
                  ),
                ),
              ),
              AnimatedSize(
                duration: sizeDuration(context, TkMotion.field),
                curve: TkMotion.easeOut,
                child: _notice ? const Padding(padding: EdgeInsets.only(top: 6), child: FolioNotConnected(compact: true)) : const SizedBox(width: double.infinity),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SourceChip extends StatelessWidget {
  const _SourceChip({required this.label, this.onTap});

  final String label;

  /// Points at one of the teacher's documents; null when it doesn't.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.folio.thread;
    Widget chip(bool hovered) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.bookOpen, size: 13, color: hovered ? tk.ink : tk.inkMuted),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TkType.sans(fontSize: 12, color: hovered ? tk.ink : tk.inkMuted),
            ),
          ),
        ],
      ),
    );
    if (onTap == null) {
      return Semantics(
        label: l.source(label: label),
        child: chip(false),
      );
    }
    return TkPressable(
      onTap: onTap,
      semanticLabel: l.sourceOpen(label: label),
      builder: (context, s) => chip(s.hovered),
    );
  }
}

/// "How Folio did it · 3 steps": collapsed by default, opens with a height animation.
class FolioSteps extends StatefulWidget {
  const FolioSteps({super.key, required this.steps, this.initiallyOpen = false});

  final List<String> steps;
  final bool initiallyOpen;

  @override
  State<FolioSteps> createState() => _FolioStepsState();
}

class _FolioStepsState extends State<FolioSteps> {
  late bool _open = widget.initiallyOpen;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.folio.thread;
    final n = widget.steps.length;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TkPressable(
            onTap: () => setState(() => _open = !_open),
            semanticLabel: _open ? l.hideSteps : l.showSteps,
            pressScale: 1,
            focusRadius: 14,
            builder: (context, s) => AnimatedContainer(
              duration: TkMotion.of(context, TkMotion.hover),
              color: s.hovered ? tk.paperSunk : tk.paperSunk.clear,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Icon(LucideIcons.listChecks, size: 15, color: tk.inkMuted),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l.stepsHeader(steps: l.steps(n: n)),
                      style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _open ? .5 : 0,
                    duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                    curve: TkMotion.easeOut,
                    child: Icon(LucideIcons.chevronDown, size: 15, color: tk.inkMuted),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: sizeDuration(context, TkMotion.field),
            curve: TkMotion.easeOut,
            alignment: Alignment.topCenter,
            child: !_open
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var i = 0; i < n; i++)
                          FolioAppear(
                            delay: Duration(milliseconds: 40 * i),
                            offset: 6,
                            duration: const Duration(milliseconds: 260),
                            child: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2),
                                    child: Icon(LucideIcons.check, size: 15, color: tk.mintInk),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(widget.steps[i], style: TkType.sans(fontSize: 13, color: tk.ink)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Folio has no answer to give: the service isn't connected. Shown in the thread, never saved.
class NoticeBubble extends StatelessWidget {
  const NoticeBubble({super.key, required this.available});

  final double available;

  @override
  Widget build(BuildContext context) => _FolioRow(available: available, child: const FolioNotConnected());
}

/// Folio is reading: three dots that rise in turn.
class TypingBubble extends StatelessWidget {
  const TypingBubble({super.key, required this.available});

  final double available;

  @override
  Widget build(BuildContext context) => _FolioRow(
    available: available,
    child: Semantics(
      liveRegion: true,
      label: context.t.folio.thread.readingNote,
      child: const Padding(padding: EdgeInsets.symmetric(vertical: 10), child: TkTypingDots()),
    ),
  );
}

/// Folio's reply as it is written: steps so far, the text growing token by token (dots until
/// the first one), and the card once it arrives. Says so when it was stopped or cut off.
class StreamingBubble extends StatelessWidget {
  const StreamingBubble({super.key, required this.item, required this.available});

  final StreamingItem item;
  final double available;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cubit = context.read<FolioCubit>();
    final l = context.t.folio.thread;
    final writing = item.status == ReplyStatus.streaming;
    return _FolioRow(
      available: available,
      child: Semantics(
        liveRegion: writing,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (item.steps.isNotEmpty) ...[FolioSteps(steps: item.steps), const SizedBox(height: 10)],
            if (item.text.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  item.text.trim(),
                  style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 23 / 15),
                ),
              )
            else if (writing)
              const Padding(padding: EdgeInsets.symmetric(vertical: 10), child: TkTypingDots()),
            if (item.card != null) ResultCard(card: item.card!, onUnavailable: cubit.folioUnavailable),
            switch (item.status) {
              ReplyStatus.streaming => const SizedBox.shrink(),
              ReplyStatus.stopped => _note(context, l.stoppedNote),
              ReplyStatus.cutOff => _note(context, l.cutOffNote),
              ReplyStatus.failed => FolioInlineError(message: l.failed),
            },
          ],
        ),
      ),
    );
  }

  Widget _note(BuildContext context, String text) => Padding(
    padding: const EdgeInsets.only(top: 2),
    child: Text(text, style: TkType.sans(fontSize: 12, color: context.tk.inkMuted)),
  );
}

/// A change Folio read back: Confirm sends "yes", Cancel sends "no". Nothing happens until then.
class ConfirmBubble extends StatelessWidget {
  const ConfirmBubble({super.key, required this.item, required this.available});

  final ConfirmItem item;
  final double available;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FolioCubit>();
    final busy = context.select((FolioCubit c) => c.state.phase.busy);
    final pending = item.status == ConfirmStatus.pending;
    return _FolioRow(
      available: available,
      child: ReadbackCard(
        readBack: item.readBack,
        answered: pending ? null : item.status == ConfirmStatus.confirmed,
        onConfirm: busy ? null : () => cubit.answerConfirmation(item.key, yes: true),
        onCancel: busy ? null : () => cubit.answerConfirmation(item.key, yes: false),
      ),
    );
  }
}

/// An approval card in the chat, with its own busy and error state.
class _ApprovalTile extends StatefulWidget {
  const _ApprovalTile({required this.message});

  final ChatMessage message;

  @override
  State<_ApprovalTile> createState() => _ApprovalTileState();
}

class _ApprovalTileState extends State<_ApprovalTile> {
  bool _busy = false;
  String? _error;

  Future<void> _decide(bool approve) async {
    setState(() => (_busy = true, _error = null));
    final error = await context.read<FolioCubit>().decideApproval(widget.message, approve: approve);
    if (mounted) setState(() => (_busy = false, _error = error));
  }

  @override
  Widget build(BuildContext context) {
    final p = ApprovalProposal.of(widget.message.card)!;
    return ApprovalCard(proposal: p, busy: _busy, error: _error, onDecide: _decide);
  }
}
