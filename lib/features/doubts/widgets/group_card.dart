import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui/ui.dart';
import '../state/doubts_cubit.dart';
import '../state/doubts_logic.dart';
import '../state/doubts_state.dart';
import 'doubt_bits.dart';

/// "Where they're stuck": the server's groups of open doubts, by class and assignment question.
class GroupList extends StatelessWidget {
  const GroupList({super.key});

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return BlocBuilder<DoubtsCubit, DoubtsState>(
      buildWhen: (a, b) => a.groups != b.groups,
      builder: (context, s) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 10, top: 4),
              child: Row(
                children: [
                  Text(
                    'Where they’re stuck',
                    style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'Open doubts, grouped by class and question',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                    ),
                  ),
                ],
              ),
            ),
            if (s.groups.isEmpty)
              const _NoGroups()
            else
              for (var i = 0; i < s.groups.length; i++)
                Padding(
                  key: ValueKey(s.groups[i].key),
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TkEntrance(
                    index: i + 1,
                    child: GroupCard(groupKey: s.groups[i].key),
                  ),
                ),
          ],
        );
      },
    );
  }
}

class _NoGroups extends StatelessWidget {
  const _NoGroups();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        children: [
          Icon(LucideIcons.circleCheck, size: 28, color: tk.mintInk),
          const SizedBox(height: 8),
          Text(
            'No open doubts here. New ones group here by class and question as students ask.',
            textAlign: TextAlign.center,
            style: TkType.sans(fontSize: 14, color: tk.inkMuted),
          ),
        ],
      ),
    );
  }
}

/// One group: who, where, the question, and what the teacher can do about it.
class GroupCard extends StatefulWidget {
  const GroupCard({super.key, required this.groupKey});

  final String groupKey;

  @override
  State<GroupCard> createState() => _GroupCardState();
}

class _GroupCardState extends State<GroupCard> {
  final _reply = TextEditingController();

  @override
  void dispose() {
    _reply.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final key = widget.groupKey;
    return BlocBuilder<DoubtsCubit, DoubtsState>(
      builder: (context, s) {
        final g = s.groupFor(key);
        if (g == null) return const SizedBox.shrink();
        final cubit = context.read<DoubtsCubit>();
        final n = groupPeople(g);
        final names = [for (final u in g.students) u.name];
        final selected = s.groupKey == key;
        final composing = s.composing == key;
        final busyClass = s.busy.contains(DoubtKeys.groupInClass(key));
        final busyReply = s.busy.contains(DoubtKeys.groupReply(key));
        final practiceAsked = s.zuroAsked.contains(DoubtKeys.practice(key));
        final draftAsked = s.zuroAsked.contains(DoubtKeys.groupDraft(key));
        final one = n == 1 && g.students.isNotEmpty ? firstName(g.students.first.name) : null;

        return AnimatedContainer(
          duration: TkMotion.of(context, const Duration(milliseconds: 200)),
          curve: TkMotion.easeOut,
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
          decoration: BoxDecoration(
            color: tk.paperRaised,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: selected ? tk.ink : tk.rule, width: 1.5),
            boxShadow: selected ? [BoxShadow(color: tk.ink.withValues(alpha: .08), blurRadius: 22, offset: const Offset(0, 8))] : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  TkPill(label: tkCount(n, 'student', 'students'), icon: LucideIcons.circleAlert, tone: TkTone.coral),
                  TkPill(label: g.classInfo.name),
                  Text(whereLabel(g.where), style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                  if (g.count > n) Text('· ${tkCount(g.count, 'doubt', 'doubts')}', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                g.where == null || g.where!.questionText.trim().isEmpty ? 'Doubts not tied to an assignment question' : g.where!.questionText.trim(),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 17, fontWeight: FontWeight.w700, color: tk.ink).copyWith(height: 1.3),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  TkFaceStack(people: [for (final u in g.students) (u.initials, u.id)], max: 6, size: 30),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(namesList(names, max: 6), style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Reveal(
                show: !composing,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ZuroActionButton(
                      label: one == null ? 'Make a practice set for these $n' : 'Make a practice set for $one',
                      onPressed: () => practiceAsked ? cubit.dismissZuro(DoubtKeys.practice(key)) : cubit.askZuro(DoubtKeys.practice(key)),
                    ),
                    TkButton(
                      label: one == null ? 'Reply to all $n' : 'Reply to $one',
                      icon: LucideIcons.replyAll,
                      variant: TkButtonVariant.outline,
                      size: TkButtonSize.sm,
                      onPressed: busyClass ? null : () => cubit.openComposer(key),
                    ),
                    TkButton(
                      label: 'I’ll teach it in class',
                      icon: LucideIcons.presentation,
                      variant: TkButtonVariant.outline,
                      size: TkButtonSize.sm,
                      busy: busyClass,
                      busyLabel: 'Marking…',
                      onPressed: () => cubit.groupInClass(key),
                    ),
                    TkButton(
                      label: selected ? 'Show all doubts' : 'Show their doubts',
                      icon: LucideIcons.list,
                      variant: TkButtonVariant.outline,
                      size: TkButtonSize.sm,
                      onPressed: () => cubit.toggleGroupFilter(key),
                    ),
                  ],
                ),
              ),
              Reveal(
                show: practiceAsked && !composing,
                child: const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: ZuroNotConnected(message: "Zuro isn't connected yet, so it can't make a practice set. This will work once the Zuro service is live.", compact: true),
                ),
              ),
              Reveal(
                show: composing,
                child: _ReplyAll(
                  controller: _reply,
                  names: namesList(names, max: 6),
                  count: n,
                  busy: busyReply,
                  draftAsked: draftAsked,
                  onDraft: () => draftAsked ? cubit.dismissZuro(DoubtKeys.groupDraft(key)) : cubit.askZuro(DoubtKeys.groupDraft(key)),
                  onCancel: cubit.closeComposer,
                  onSend: () async {
                    final ok = await cubit.groupReply(key, _reply.text);
                    if (ok) _reply.clear();
                  },
                ),
              ),
              InlineError(message: s.errors[DoubtKeys.groupInClass(key)], onDismiss: () => cubit.clearError(DoubtKeys.groupInClass(key))),
              InlineError(message: s.errors[DoubtKeys.groupReply(key)], onDismiss: () => cubit.clearError(DoubtKeys.groupReply(key))),
              if (!composing)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text('In class marks these doubts for class, and each student gets a note that you’ll go over it.', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _ReplyAll extends StatelessWidget {
  const _ReplyAll({
    required this.controller,
    required this.names,
    required this.count,
    required this.busy,
    required this.draftAsked,
    required this.onDraft,
    required this.onCancel,
    required this.onSend,
  });

  final TextEditingController controller;
  final String names;
  final int count;
  final bool busy;
  final bool draftAsked;
  final VoidCallback onDraft;
  final VoidCallback onCancel;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      margin: const EdgeInsets.only(top: 4),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tk.ruleStrong, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(LucideIcons.replyAll, size: 18, color: tk.inkMuted),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'One reply to $names',
                  style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ReplyBox(controller: controller, hint: 'Write one reply. Each student sees it in their doubts.', autofocus: true),
          const SizedBox(height: 10),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, v, _) => Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                TkButton(
                  label: count == 1 ? 'Send' : 'Send to $count',
                  icon: LucideIcons.send,
                  size: TkButtonSize.sm,
                  busy: busy,
                  busyLabel: 'Sending…',
                  onPressed: v.text.trim().isEmpty ? null : onSend,
                ),
                TkButton(label: 'Cancel', variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: busy ? null : onCancel),
                ZuroActionButton(label: 'Draft with Zuro', onPressed: onDraft),
              ],
            ),
          ),
          Reveal(
            show: draftAsked,
            child: const Padding(
              padding: EdgeInsets.only(top: 10),
              child: ZuroNotConnected(message: "Zuro isn't connected yet, so it can't draft this reply. Write it yourself for now.", compact: true),
            ),
          ),
        ],
      ),
    );
  }
}
