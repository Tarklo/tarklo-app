import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/pilo_home_cubit.dart';
import '../state/pilo_home_logic.dart';
import '../state/pilo_home_state.dart';
import 'pilo_bits.dart';
import 'pilo_composer.dart';

/// The middle column: Pilo's header, the hello screen or the open chat, and the composer.
class PiloConversation extends StatelessWidget {
  const PiloConversation({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onPick,
    required this.onOpenQuestion,
    this.leading,
    this.trailing,
    this.compact = false,
  });

  final TextEditingController controller;
  final FocusNode focusNode;

  /// A suggestion was picked: fill the composer.
  final ValueChanged<PiloSuggestion> onPick;
  final ValueChanged<PiloChat> onOpenQuestion;

  /// Buttons for the panes that live in drawers on narrow screens.
  final Widget? leading;
  final Widget? trailing;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PiloHomeCubit, PiloHomeState>(
      builder: (context, state) {
        final cubit = context.read<PiloHomeCubit>();
        final chat = state.current;
        final hello = state.selectedChatId == null && state.lines.isEmpty;
        final Widget body;
        if (state.threadStatus == PiloLoad.loading) {
          body = TkLoading(label: context.t.student.pilo.conversation.opening);
        } else if (state.threadStatus == PiloLoad.error) {
          body = TkErrorState(
            message: state.threadError ?? piloThreadError,
            onRetry: state.threadError == piloChatMissing ? null : () => cubit.openChat(state.selectedChatId, force: true),
          );
        } else if (hello) {
          body = _Hello(state: state, onPick: onPick);
        } else {
          body = _Messages(state: state);
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Header(chat: chat, hello: hello, leading: leading, trailing: trailing, onOpenQuestion: onOpenQuestion, compact: compact),
            Expanded(
              child: AnimatedSwitcher(
                duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                child: KeyedSubtree(key: ValueKey('${state.selectedChatId}-${state.threadStatus}-$hello'), child: body),
              ),
            ),
            PiloComposer(controller: controller, focusNode: focusNode, compact: compact),
          ],
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.chat, required this.hello, required this.onOpenQuestion, this.leading, this.trailing, this.compact = false});

  final PiloChat? chat;
  final bool hello;
  final ValueChanged<PiloChat> onOpenQuestion;
  final Widget? leading;
  final Widget? trailing;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final c = chat;
    final f = context.t.student.pilo.conversation;
    final sub = c == null || hello ? f.hints : chatTitle(c);
    return LayoutBuilder(
      builder: (context, box) {
        // Icon buttons when the column is too tight for labelled ones.
        final compact = this.compact || box.maxWidth < 560;
        return Container(
          padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 18, vertical: 12),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: tk.rule)),
          ),
          child: Row(
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 6)],
              const PiloMascot(size: 40),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pilo', // i18n-ignore
                      style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
                    ),
                    Text(
                      sub,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 12.5, color: tk.inkMuted),
                    ),
                    if (c != null && fromQuestion(c)) ...[
                      const SizedBox(height: 2),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: TkLink(label: f.goToQuestion, icon: LucideIcons.arrowRight, fontSize: 12.5, onPressed: () => onOpenQuestion(c)),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 6),
              compact
                  ? TkIconButton(icon: LucideIcons.mic, label: f.talkInstead, onPressed: () => context.read<PiloHomeCubit>().showNotice(PiloNotice.voice))
                  : TkButton(
                      label: f.talkInstead,
                      icon: LucideIcons.mic,
                      variant: TkButtonVariant.outline,
                      size: TkButtonSize.sm,
                      onPressed: () => context.read<PiloHomeCubit>().showNotice(PiloNotice.voice),
                    ),
              if (trailing != null) ...[const SizedBox(width: 6), trailing!],
            ],
          ),
        );
      },
    );
  }
}

/// The empty chat: Pilo says hello and offers starting points from the student's own work.
class _Hello extends StatelessWidget {
  const _Hello({required this.state, required this.onPick});

  final PiloHomeState state;
  final ValueChanged<PiloSuggestion> onPick;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final f = context.t.student.pilo.conversation;
    final name = state.firstName;
    final suggestions = state.suggestions;
    return LayoutBuilder(
      builder: (context, c) {
        final two = c.maxWidth >= 520;
        final room = (c.maxWidth - 40).clamp(0.0, 560.0);
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: math.max(0, c.maxHeight - 36)),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TkEntrance(child: PiloMascot(size: c.maxHeight < 420 ? 64 : 104)),
                    const SizedBox(height: 10),
                    TkEntrance(
                      index: 1,
                      child: Text(
                        name.isEmpty ? f.helloTitle : f.helloTitleName(name: name),
                        textAlign: TextAlign.center,
                        style: TkType.display(fontSize: two ? 30 : 24, color: tk.ink).copyWith(height: 1.1),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TkEntrance(
                      index: 1,
                      child: Text(
                        f.helloSub,
                        textAlign: TextAlign.center,
                        style: TkType.sans(fontSize: 15, color: tk.inkMuted),
                      ),
                    ),
                    const SizedBox(height: 18),
                    if (state.contextStatus == PiloLoad.loading)
                      const TkLoading(padding: EdgeInsets.all(12))
                    else
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          for (var i = 0; i < suggestions.length; i++)
                            SizedBox(
                              width: two ? (room - 10) / 2 : room,
                              child: TkEntrance(
                                index: i + 2,
                                child: _SuggestionCard(suggestion: suggestions[i], onTap: () => onPick(suggestions[i])),
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  const _SuggestionCard({required this.suggestion, required this.onTap});

  final PiloSuggestion suggestion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: suggestion.title,
      pressScale: .98,
      focusRadius: 16,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        curve: TkMotion.easeOut,
        transform: Matrix4.translationValues(0, s.hovered ? -2 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: s.hovered ? tk.cobalt : tk.rule, width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(suggestion.icon, size: 18, color: tk.cobalt),
            const SizedBox(height: 6),
            Text(
              suggestion.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink).copyWith(height: 20 / 14),
            ),
            const SizedBox(height: 2),
            Text(
              suggestion.detail,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TkType.sans(fontSize: 12, color: tk.inkMuted),
            ),
          ],
        ),
      ),
    );
  }
}

/// The open chat, newest at the bottom. When the student's message is the last one, Pilo's
/// turn shows it waiting and says plainly that it isn't connected.
class _Messages extends StatelessWidget {
  const _Messages({required this.state});

  final PiloHomeState state;

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[
      for (final l in state.lines)
        TkEntrance(
          key: ValueKey('line-${l.pending ? 'p' : ''}${l.id}'),
          offset: 12,
          child: l.role == PiloRole.student ? _StudentBubble(line: l) : _PiloBubble(line: l),
        ),
      if (state.lines.isEmpty && !state.sending)
        Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            context.t.student.pilo.conversation.empty,
            textAlign: TextAlign.center,
            style: TkType.sans(fontSize: 14, color: context.tk.inkMuted),
          ),
        ),
      if (state.sending && state.lines.isNotEmpty && state.lines.last.role == PiloRole.student && !state.lines.last.pending)
        const TkEntrance(key: ValueKey('pilo-writing'), offset: 12, child: _PiloWriting()),
      if (state.piloTurn) const TkEntrance(key: ValueKey('pilo-turn'), offset: 12, child: _PiloTurn()),
      if (state.escalation != null)
        TkEntrance(
          key: const ValueKey('pilo-escalation'),
          offset: 12,
          child: _Escalation(escalation: state.escalation!),
        ),
    ];
    return ListView(
      reverse: true,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
      children: [for (final w in items.reversed) Padding(padding: const EdgeInsets.only(bottom: 10), child: w)],
    );
  }
}

class _StudentBubble extends StatelessWidget {
  const _StudentBubble({required this.line});

  final PiloLine line;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Align(
      alignment: Alignment.centerRight,
      child: FractionallySizedBox(
        widthFactor: .78,
        alignment: Alignment.centerRight,
        child: Align(
          alignment: Alignment.centerRight,
          child: AnimatedOpacity(
            opacity: line.pending ? .6 : 1,
            duration: TkMotion.of(context, TkMotion.hover),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
              decoration: BoxDecoration(
                color: tk.cobalt,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                  bottomRight: Radius.circular(6),
                ),
              ),
              child: Text(
                line.text,
                style: TkType.sans(fontSize: 15, color: tk.onCobalt).copyWith(height: 22 / 15),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A Pilo message, saved or still arriving.
class _PiloBubble extends StatelessWidget {
  const _PiloBubble({required this.line});

  final PiloLine line;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Align(
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: .78,
        alignment: Alignment.centerLeft,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
            decoration: BoxDecoration(
              color: tk.marigoldSoft,
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18), bottomRight: Radius.circular(18), bottomLeft: Radius.circular(6)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TkOverline('Pilo', color: tk.marigoldInk, leading: const PiloMascot(size: 18)), // i18n-ignore
                    if (line.hint != null) ...[
                      const SizedBox(width: 10),
                      Text(
                        context.t.student.pilo.conversation.hint(hint: line.hint!),
                        style: TkType.mono(fontSize: 11, fontWeight: FontWeight.w500, color: tk.marigoldInk),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  line.text,
                  style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 22 / 15),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Pilo is working on a reply: its hint shows once it has checked it doesn't give the answer away.
class _PiloWriting extends StatelessWidget {
  const _PiloWriting();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      label: context.t.student.pilo.conversation.thinking,
      child: const Align(
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            PiloMascot(state: MascotState.working, size: 30, disc: true),
            SizedBox(width: 10),
            TkTypingDots(),
          ],
        ),
      ),
    );
  }
}

/// Pilo thinks the teacher should see this. Nothing is sent until the student says so.
class _Escalation extends StatelessWidget {
  const _Escalation({required this.escalation});

  final PiloEscalation escalation;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cubit = context.read<PiloHomeCubit>();
    final known = cubit.escalationClassId(escalation.chatId) != null;
    final e = escalation;
    final f = context.t.student.pilo.escalation;
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          decoration: BoxDecoration(
            color: tk.paperRaised,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: tk.rule, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(LucideIcons.messageCircleQuestion, size: 17, color: tk.cobalt),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      e.status == EscalationStatus.sent ? f.sent : f.canHelp,
                      style: TkType.sans(fontSize: 14.5, fontWeight: FontWeight.w600, color: tk.ink),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                e.summary,
                style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
              ),
              const SizedBox(height: 10),
              if (e.status == EscalationStatus.sent)
                TkLink(label: f.openDoubts, icon: LucideIcons.arrowRight, fontSize: 13, onPressed: () => GoRouter.maybeOf(context)?.go('/student/doubts'))
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (known)
                      TkButton(
                        label: e.status == EscalationStatus.sending ? f.sending : f.sendMine,
                        icon: LucideIcons.send,
                        size: TkButtonSize.sm,
                        onPressed: e.status == EscalationStatus.sending ? null : cubit.sendEscalation,
                      )
                    else
                      TkButton(label: f.askDoubts, icon: LucideIcons.arrowRight, size: TkButtonSize.sm, onPressed: () => GoRouter.maybeOf(context)?.go('/student/doubts')),
                    TkButton(label: f.notNow, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: cubit.dismissEscalation),
                    if (e.status == EscalationStatus.failed) Text(f.failed, style: TkType.sans(fontSize: 12.5, color: tk.coralInk)),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PiloTurn extends StatelessWidget {
  const _PiloTurn();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PiloMascot(state: MascotState.waiting, size: 30, disc: true),
            const SizedBox(width: 10),
            Expanded(child: PiloNotConnected(message: piloReplyNotConnected, compact: true)),
          ],
        ),
      ),
    );
  }
}
