import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../ui/ui.dart';
import '../state/doubts_cubit.dart';
import '../state/doubts_logic.dart';
import '../state/doubts_state.dart';
import 'doubt_bits.dart';

/// An opened doubt: the Pilo chat when the student shared it, the thread so far, and the reply
/// box with Reply, In class and Draft with Zuro.
class DoubtDetailPanel extends StatefulWidget {
  const DoubtDetailPanel({super.key, required this.doubt});

  final Doubt doubt;

  @override
  State<DoubtDetailPanel> createState() => _DoubtDetailPanelState();
}

class _DoubtDetailPanelState extends State<DoubtDetailPanel> {
  final _reply = TextEditingController();

  @override
  void dispose() {
    _reply.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final d = widget.doubt;
    final who = firstName(d.student.name);
    return BlocBuilder<DoubtsCubit, DoubtsState>(
      buildWhen: (a, b) =>
          a.detail != b.detail || a.detailStatus != b.detailStatus || a.detailError != b.detailError || a.busy != b.busy || a.errors != b.errors || a.zuroAsked != b.zuroAsked,
      builder: (context, s) {
        final cubit = context.read<DoubtsCubit>();
        final detail = s.detail?.id == d.id ? s.detail : null;
        final replyKey = DoubtKeys.reply(d.id), classKey = DoubtKeys.inClass(d.id), draftKey = DoubtKeys.draft(d.id);
        final sending = s.busy.contains(replyKey), marking = s.busy.contains(classKey);
        final canClass = d.status == DoubtStatus.open || d.status == DoubtStatus.answered;

        final Widget history;
        if (detail != null) {
          history = _History(detail: detail);
        } else if (s.detailStatus == DoubtsLoad.failed) {
          history = TkErrorState(message: s.detailError ?? DoubtsCubit.detailErrorText, onRetry: cubit.retryDetail, padding: const EdgeInsets.symmetric(vertical: 12));
        } else {
          history = const TkLoading(label: 'Opening the thread…', padding: EdgeInsets.symmetric(vertical: 12));
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AnimatedSwitcher(
              duration: TkMotion.of(context, const Duration(milliseconds: 200)),
              child: KeyedSubtree(key: ValueKey(detail == null ? s.detailStatus : 'ready'), child: history),
            ),
            const SizedBox(height: 8),
            ReplyBox(controller: _reply, hint: 'Reply to $who. They see it in their doubts.', onChanged: (_) => cubit.clearError(replyKey)),
            const SizedBox(height: 8),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: _reply,
              builder: (context, v, _) => Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  TkButton(
                    label: 'Reply',
                    icon: LucideIcons.send,
                    size: TkButtonSize.sm,
                    busy: sending,
                    busyLabel: 'Sending…',
                    onPressed: v.text.trim().isEmpty || marking
                        ? null
                        : () async {
                            final ok = await cubit.reply(d.id, _reply.text);
                            if (ok && mounted) _reply.clear();
                          },
                  ),
                  if (canClass)
                    TkButton(
                      label: 'In class',
                      icon: LucideIcons.presentation,
                      variant: TkButtonVariant.outline,
                      size: TkButtonSize.sm,
                      busy: marking,
                      busyLabel: 'Marking…',
                      onPressed: sending ? null : () => cubit.inClass(d.id),
                    ),
                  ZuroActionButton(label: 'Draft with Zuro', onPressed: () => s.zuroAsked.contains(draftKey) ? cubit.dismissZuro(draftKey) : cubit.askZuro(draftKey)),
                ],
              ),
            ),
            Reveal(
              show: s.zuroAsked.contains(draftKey),
              child: const Padding(
                padding: EdgeInsets.only(top: 10),
                child: ZuroNotConnected(message: "Zuro isn't connected yet, so it can't draft this reply. Write it yourself for now.", compact: true),
              ),
            ),
            InlineError(message: s.errors[replyKey], onDismiss: () => cubit.clearError(replyKey)),
            InlineError(message: s.errors[classKey], onDismiss: () => cubit.clearError(classKey)),
            if (canClass)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text('In class tells $who you’ll go over it in class.', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
              ),
          ],
        );
      },
    );
  }
}

/// The shared Pilo chat (if any) and the thread of replies.
class _History extends StatelessWidget {
  const _History({required this.detail});

  final DoubtDetail detail;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final who = firstName(detail.student.name);
    final children = <Widget>[];
    if (detail.chat.isNotEmpty) {
      children
        ..add(TkOverline('Pilo chat · shared by $who'))
        ..add(const SizedBox(height: 6));
      for (final m in detail.chat) {
        children.add(_ChatBubble(message: m));
      }
      children.add(const SizedBox(height: 8));
    } else if (detail.piloChatId != null && !detail.shareChat) {
      children.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text('$who asked from a Pilo chat but didn’t share it.', style: TkType.sans(fontSize: 12.5, color: tk.inkMuted)),
        ),
      );
    }
    if (detail.thread.isNotEmpty) {
      children
        ..add(const TkOverline('Thread'))
        ..add(const SizedBox(height: 6));
      for (final m in detail.thread) {
        children.add(_ThreadMessage(message: m));
      }
    }
    if (children.isEmpty) {
      children.add(Text('No replies yet. Yours is the first.', style: TkType.sans(fontSize: 12.5, color: tk.inkMuted)));
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final PiloMessage message;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final student = message.role == PiloRole.student;
    final style = TkType.sans(fontSize: 13, color: tk.ink).copyWith(height: 19 / 13);
    return Align(
      alignment: student ? Alignment.centerRight : Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: .92,
        alignment: student ? Alignment.centerRight : Alignment.centerLeft,
        child: Align(
          alignment: student ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: student ? tk.cobaltSoft : tk.paperRaised,
              borderRadius: BorderRadius.circular(12),
              border: student ? null : Border.all(color: tk.rule),
            ),
            child: student
                ? Text(message.text, style: style)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        message.hint == null ? 'PILO' : 'PILO · HINT ${message.hint}',
                        style: TkType.sans(fontSize: 11, fontWeight: FontWeight.w600, color: tk.marigoldInk).copyWith(letterSpacing: .66),
                      ),
                      Text(message.text, style: style),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _ThreadMessage extends StatelessWidget {
  const _ThreadMessage({required this.message});

  final DoubtMessage message;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final teacher = message.role == AuthorRole.teacher;
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 7),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: teacher ? tk.coral : tk.cobalt, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  teacher ? '${message.author.name} · teacher' : message.author.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: teacher ? tk.coralInk : tk.cobalt),
                ),
              ),
              Text(tkAgo(message.createdAt.toLocal()), style: TkType.mono(fontSize: 11, color: tk.inkMuted)),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            message.text,
            style: TkType.sans(fontSize: 13, color: tk.ink).copyWith(height: 19 / 13),
          ),
        ],
      ),
    );
  }
}
