import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui/ui.dart';
import '../state/voice_cubit.dart';
import '../../zuro/widgets/result_cards.dart';
import 'mic_bar.dart';
import 'readback_card.dart';

/// The conversation panel: Zuro's status, the transcript, "Try saying", and the mic.
class VoiceStage extends StatelessWidget {
  const VoiceStage({super.key, this.expand = true});

  /// Fill the given height (desktop) or size to the content (stacked).
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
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
                    VoiceProblem.unavailable => const ZuroNotConnected(
                      key: ValueKey('nc'),
                      message: "Zuro can't listen right now: the Zuro service didn't answer. Try again in a moment, or type to Zuro in the chat.",
                      compact: true,
                    ),
                    VoiceProblem.noMic => const ZuroNotConnected(
                      key: ValueKey('mic'),
                      message: 'Zuro needs your microphone. Allow it in the browser’s address bar, then tap the mic again.',
                      compact: true,
                    ),
                    VoiceProblem.unsupported => const ZuroNotConnected(
                      key: ValueKey('web'),
                      message: 'Talking to Zuro works in Chrome on a computer for now. On this device, type to Zuro in the chat.',
                      compact: true,
                    ),
                    null => Text(
                      _hint(s),
                      key: ValueKey('hint-${s.phase}-${s.interrupted}'),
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

  static String _hint(VoiceState s) => switch (s.phase) {
    _ when s.interrupted => 'Stopped. Zuro is listening.',
    VoicePhase.idle => 'Tap to talk. Speak over Zuro any time to stop it.',
    VoicePhase.connecting => 'Connecting to Zuro…',
    VoicePhase.listening => 'Listening. Tap the mic to end.',
    VoicePhase.speaking => 'Zuro is answering. Speak to interrupt.',
  };
}

class _StageHead extends StatelessWidget {
  const _StageHead({required this.state});

  final VoiceState state;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = state;
    final (mascot, dot, label) = switch (s.phase) {
      _ when s.problem == VoiceProblem.unavailable => (MascotState.waiting, tk.marigold, 'Waiting for the Zuro service'),
      VoicePhase.idle => (MascotState.ready, tk.ruleStrong, 'Tap the mic to talk'),
      VoicePhase.connecting => (MascotState.processing, tk.marigold, 'Connecting…'),
      VoicePhase.listening => (MascotState.ready, tk.mintInk, 'Listening'),
      VoicePhase.speaking => (MascotState.working, tk.marigold, 'Speaking'),
    };
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: tk.rule)),
      ),
      child: Row(
        children: [
          ZuroMascot(state: mascot, size: 38, disc: true),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Zuro',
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

/// The intro until Zuro hears something, then the conversation: the teacher's words on the right
/// as Zuro hears them, Zuro's under them. Then the result card and the read-back.
class _Transcript extends StatelessWidget {
  const _Transcript({required this.state});

  final VoiceState state;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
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
                  'Talk to Zuro in Hindi, Hinglish or English',
                  textAlign: TextAlign.center,
                  style: TkType.display(fontSize: 22, color: tk.ink),
                ),
                const SizedBox(height: 6),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Text(
                    'Say what you need: set a test, take attendance, remind students who haven’t handed in, or ask how a class is doing. Your words appear here as Zuro hears them, and Zuro’s answers under them.',
                    textAlign: TextAlign.center,
                    style: TkType.sans(fontSize: 15, color: tk.inkMuted),
                  ),
                ),
              ],
            ),
          )
        else
          for (final l in state.lines) Padding(padding: const EdgeInsets.only(bottom: 10), child: _Line(line: l)),
        SmoothSize(
          alignment: Alignment.topCenter,
          child: example == null || state.lines.isNotEmpty
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: _ExampleCard(key: ValueKey(example.key), example: example),
                ),
        ),
        if (state.card != null) Padding(padding: const EdgeInsets.only(top: 6), child: ResultCard(card: state.card!, onUnavailable: () {})),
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
                ),
        ),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.line});

  final VoiceLine line;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final you = line.you;
    return Align(
      alignment: you ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Column(
          crossAxisAlignment: you ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(you ? 'You' : 'Zuro', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
            const SizedBox(height: 3),
            AnimatedOpacity(
              opacity: line.done ? 1 : .75,
              duration: TkMotion.of(context, TkMotion.hover),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(color: you ? tk.ink : tk.marigoldSoft, borderRadius: BorderRadius.circular(18)),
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
            Row(
              children: [
                const TkOverline('If you say'),
                const Spacer(),
                TkPill(
                  label: example.changes ? 'Changes something' : 'Read only',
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
            Text(example.english, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
            const SizedBox(height: 10),
            Text(
              example.what,
              style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
            ),
            const SizedBox(height: 8),
            Text('This explains what Zuro will do. Tap the mic and say it; nothing has been done yet.', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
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
          Text('Try saying', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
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
