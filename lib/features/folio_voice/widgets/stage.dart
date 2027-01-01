import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/voice_cubit.dart';
import '../../folio/widgets/result_cards.dart';
import 'mic_bar.dart';
import '../../folio/widgets/approval_card.dart';
import 'readback_card.dart';

/// The conversation panel: Folio's status, the transcript, "Try saying", and the mic.
class VoiceStage extends StatelessWidget {
  const VoiceStage({super.key, this.expand = true});

  /// Fill the given height (desktop) or size to the content (stacked).
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.folioVoice.stage;
    return BlocBuilder<VoiceCubit, VoiceState>(
      builder: (context, s) {
        final cubit = context.read<VoiceCubit>();
        final transcript = _Transcript(state: s);
        return Container(
          decoration: BoxDecoration(
            color: tk.paperRaised,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: tk.rule),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _StageHead(state: s),
              if (expand)
                Expanded(
                  child: SingleChildScrollView(reverse: s.lines.isNotEmpty, padding: const EdgeInsets.fromLTRB(24, 20, 24, 20), child: transcript),
                )
              else
                Padding(padding: const EdgeInsets.fromLTRB(18, 18, 18, 18), child: transcript),
              _TrySaying(selected: s.example, onPick: cubit.pickExample),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 8),
                child: MicBar(onMic: cubit.pressMic, phase: s.phase),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
                child: AnimatedSwitcher(
                  duration: TkMotion.of(context, const Duration(milliseconds: 220)),
                  child: switch (s.problem) {
                    VoiceProblem.unavailable => FolioNotConnected(key: const ValueKey('nc'), message: l.unavailable, compact: true),
                    VoiceProblem.noMic => FolioNotConnected(key: const ValueKey('mic'), message: l.noMic, compact: true),
                    VoiceProblem.unsupported => FolioNotConnected(key: const ValueKey('web'), message: l.unsupported, compact: true),
                    null => Text(
                      _hint(context, s),
                      key: ValueKey('hint-${s.phase}-${s.interrupted}-${s.working}'),
                      textAlign: TextAlign.center,
                      style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                    ),
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static String _hint(BuildContext context, VoiceState s) {
    final h = context.t.folioVoice.stage.hint;
    return switch (s.phase) {
      _ when s.working != null => s.working == 'make_practice_set' ? h.workingPractice : h.working,
      _ when s.interrupted => h.interrupted,
      VoicePhase.idle => h.idle,
      VoicePhase.connecting => h.connecting,
      VoicePhase.listening => h.listening,
      VoicePhase.speaking => h.speaking,
    };
  }
}

class _StageHead extends StatelessWidget {
  const _StageHead({required this.state});

  final VoiceState state;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final h = context.t.folioVoice.stage.head;
    final s = state;
    final (mascot, dot, label) = switch (s.phase) {
      _ when s.problem == VoiceProblem.unavailable => (MascotState.waiting, tk.folio, h.waiting),
      _ when s.working != null => (MascotState.working, tk.folio, h.working),
      VoicePhase.idle => (MascotState.ready, tk.ruleStrong, h.idle),
      VoicePhase.connecting => (MascotState.processing, tk.folio, h.connecting),
      VoicePhase.listening => (MascotState.ready, tk.mintInk, h.listening),
      VoicePhase.speaking => (MascotState.working, tk.folio, h.speaking),
    };
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: tk.rule)),
      ),
      child: Row(
        children: [
          FolioMascot(state: mascot, size: 38, disc: true),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Folio', // i18n-ignore
                  style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
                ),
                Row(
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: AnimatedSwitcher(
                        duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                        child: Semantics(
                          liveRegion: true,
                          child: Text(
                            label,
                            key: ValueKey(label),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The intro until Folio hears something, then the conversation: the teacher's words on the right
/// as Folio hears them, Folio's under them. Then the result card and the read-back.
class _Transcript extends StatelessWidget {
  const _Transcript({required this.state});

  final VoiceState state;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.folioVoice.intro;
    final example = VoiceExample.byKey(state.example);
    final cubit = context.read<VoiceCubit>();
    final confirm = state.confirm;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.lines.isEmpty)
          TkEntrance(
            child: Column(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(color: tk.paperSunk, shape: BoxShape.circle),
                  child: Icon(LucideIcons.audioLines, size: 24, color: tk.ink),
                ),
                const SizedBox(height: 12),
                Text(
                  l.title,
                  textAlign: TextAlign.center,
                  style: TkType.display(fontSize: 22, color: tk.ink),
                ),
                const SizedBox(height: 6),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Text(
                    l.body,
                    textAlign: TextAlign.center,
                    style: TkType.sans(fontSize: 15, color: tk.inkMuted),
                  ),
                ),
              ],
            ),
          )
        else
          for (final l in state.lines)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _Line(line: l),
            ),
        SmoothSize(
          alignment: Alignment.topCenter,
          child: example == null || state.lines.isNotEmpty
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: _ExampleCard(key: ValueKey(example.key), example: example),
                ),
        ),
        if (state.card != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: ResultCard(card: state.card!, onUnavailable: () {}),
          ),
        const SizedBox(height: 20),
        TkEntrance(
          index: 1,
          child: confirm == null
              ? const ReadbackCard()
              : ReadbackCard(
                  readBack: confirm.readBack,
                  answered: switch (confirm.status) {
                    VoiceConfirmStatus.pending => null,
                    VoiceConfirmStatus.confirmed => true,
                    VoiceConfirmStatus.cancelled => false,
                  },
                  onConfirm: state.live ? () => cubit.answerConfirm(yes: true) : null,
                  onCancel: state.live ? () => cubit.answerConfirm(yes: false) : null,
                  onView: state.card == null ? null : () => showMadeByFolio(context, cubit),
                ),
        ),
        if (state.proposals.isNotEmpty) ...[const SizedBox(height: 16), _Proposals(proposals: state.proposals, inCall: state.live || state.phase == VoicePhase.connecting)],
      ],
    );
  }
}

/// Changes Folio prepared in this call. While the call is on they only wait; once it ends they
/// can be approved or rejected right here (or later, in the chat).
class _Proposals extends StatelessWidget {
  const _Proposals({required this.proposals, required this.inCall});

  final List<ApprovalProposal> proposals;
  final bool inCall;

  @override
  Widget build(BuildContext context) {
    final l = context.t.folio.approval;
    final waiting = proposals.where((p) => p.status == ApprovalStatus.pending).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (waiting > 0)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: TkOverline(l.pendingTitle(n: waiting)),
          ),
        for (final p in proposals) _ProposalTile(key: ValueKey(p.actionId), proposal: p, inCall: inCall),
      ],
    );
  }
}

class _ProposalTile extends StatefulWidget {
  const _ProposalTile({super.key, required this.proposal, required this.inCall});

  final ApprovalProposal proposal;
  final bool inCall;

  @override
  State<_ProposalTile> createState() => _ProposalTileState();
}

class _ProposalTileState extends State<_ProposalTile> {
  bool _busy = false;
  String? _error;

  Future<void> _decide(bool approve) async {
    setState(() => (_busy = true, _error = null));
    final error = await context.read<VoiceCubit>().decideProposal(widget.proposal.actionId, approve: approve);
    if (mounted) setState(() => (_busy = false, _error = error));
  }

  @override
  Widget build(BuildContext context) => ApprovalCard(proposal: widget.proposal, inCall: widget.inCall, busy: _busy, error: _error, onDecide: _decide);
}

class _Line extends StatelessWidget {
  const _Line({required this.line});

  final VoiceLine line;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final you = line.you;
    final yourName = context.t.folioVoice.stage.you;
    return Align(
      alignment: you ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Column(
          crossAxisAlignment: you ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(you ? yourName : 'Folio', style: TkType.sans(fontSize: 12, color: tk.inkMuted)), // i18n-ignore
            const SizedBox(height: 3),
            AnimatedOpacity(
              opacity: line.done ? 1 : .75,
              duration: TkMotion.of(context, TkMotion.hover),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(color: you ? tk.ink : tk.folioSoft, borderRadius: BorderRadius.circular(18)),
                child: Text(
                  line.text,
                  style: TkType.sans(fontSize: 15.5, color: you ? tk.paper : tk.ink).copyWith(height: 23 / 15.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  const _ExampleCard({super.key, required this.example});

  final VoiceExample example;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.folioVoice.intro;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: TkMotion.reduced(context) ? 1 : 0, end: 1),
      duration: TkMotion.of(context, const Duration(milliseconds: 380)),
      curve: TkMotion.spring,
      builder: (context, v, c) => Opacity(
        opacity: v.clamp(0, 1),
        child: Transform.translate(offset: Offset(0, 10 * (1 - v)), child: c),
      ),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(18)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // A Wrap, not a Row: in a longer language the pill drops under the overline instead of overflowing.
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                TkOverline(l.ifYouSay),
                TkPill(
                  label: example.changes ? l.changes : l.readOnly,
                  icon: example.changes ? LucideIcons.penLine : LucideIcons.eye,
                  tone: example.changes ? TkTone.cobalt : TkTone.neutral,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '“${example.phrase}”',
              style: TkType.sans(fontSize: 18, fontWeight: FontWeight.w500, color: tk.ink).copyWith(height: 27 / 18),
            ),
            Text(example.gloss, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
            const SizedBox(height: 10),
            Text(
              example.what,
              style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
            ),
            const SizedBox(height: 8),
            Text(l.explains, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
          ],
        ),
      ),
    );
  }
}

class _TrySaying extends StatelessWidget {
  const _TrySaying({required this.selected, required this.onPick});

  final String? selected;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(context.t.folioVoice.intro.trySaying, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
          for (final e in VoiceExample.all) _TryChip(label: '“${e.phrase}”', selected: selected == e.key, onTap: () => onPick(e.key)),
        ],
      ),
    );
  }
}

class _TryChip extends StatelessWidget {
  const _TryChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: label,
      builder: (context, s) {
        final on = selected || s.hovered;
        return AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          curve: TkMotion.easeOut,
          transform: Matrix4.translationValues(0, s.hovered && !selected ? -2 : 0, 0),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: selected ? tk.cobaltSoft : tk.paperRaised,
            borderRadius: BorderRadius.circular(TkSize.radiusPill),
            border: Border.all(color: on ? tk.cobalt : tk.rule),
          ),
          child: Text(label, style: TkType.sans(fontSize: 13, color: on ? tk.cobalt : tk.ink)),
        );
      },
    );
  }
}

/// [AnimatedSize] that steps aside under reduced motion (a zero-length AnimatedSize re-dirties
/// itself during layout).
class SmoothSize extends StatelessWidget {
  const SmoothSize({super.key, required this.child, this.duration = TkMotion.field, this.curve = TkMotion.easeOut, this.alignment = Alignment.topCenter});

  final Widget child;
  final Duration duration;
  final Curve curve;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    if (TkMotion.reduced(context) || duration == Duration.zero) return child;
    return AnimatedSize(duration: duration, curve: curve, alignment: alignment, child: child);
  }
}

/// What Folio made, in a drawer, so the teacher can look it over before saying yes. While the
/// read-back is waiting, the drawer has the same Yes and Cancel as the card.
Future<void> showMadeByFolio(BuildContext context, VoiceCubit cubit) {
  final l = context.t.folioVoice.readback;
  return showTkDrawer<void>(
    context,
    width: 560,
    builder: (drawer) => BlocBuilder<VoiceCubit, VoiceState>(
      bloc: cubit,
      builder: (drawer, s) {
        final card = s.card;
        final waiting = s.live && s.confirm?.status == VoiceConfirmStatus.pending;
        return TkDrawerScaffold(
          title: l.viewTitle,
          subtitle: l.viewSub,
          body: card == null ? const SizedBox.shrink() : ResultCard(card: card, onUnavailable: () {}),
          footer: waiting
              ? Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    TkButton(
                      label: l.yes,
                      icon: LucideIcons.check,
                      onPressed: () {
                        cubit.answerConfirm(yes: true);
                        Navigator.of(drawer).pop();
                      },
                    ),
                    TkButton(
                      label: l.cancel,
                      variant: TkButtonVariant.outline,
                      onPressed: () {
                        cubit.answerConfirm(yes: false);
                        Navigator.of(drawer).pop();
                      },
                    ),
                  ],
                )
              : null,
        );
      },
    ),
  );
}
