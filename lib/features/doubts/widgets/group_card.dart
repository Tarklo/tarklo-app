import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import '../state/doubts_cubit.dart';
import '../state/doubts_logic.dart';
import '../state/doubts_state.dart';
import '../../folio/widgets/folio_answer.dart';
import 'doubt_bits.dart';

/// "Where they're stuck": the server's groups of open doubts, by class and assignment question.
class GroupList extends StatelessWidget {
  const GroupList({super.key});

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.doubts.groups;
    return BlocBuilder<DoubtsCubit, DoubtsState>(
      buildWhen: (a, b) => a.groups != b.groups,
      builder: (context, s) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 10, top: 4),
              child: Wrap(
                spacing: 8,
                runSpacing: 2,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    l.title,
                    style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
                  ),
                  Text(l.subtitle, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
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
            context.t.doubts.groups.none,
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
    final l = context.t.doubts;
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
        final practiceKey = DoubtKeys.practice(key), draftKey = DoubtKeys.groupDraft(key);
        final practiceBusy = s.busy.contains(practiceKey);
        final practiceFailed = s.folioFailed[practiceKey];
        final practiceAsk = s.folioAsks[key];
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
                  TkPill(
                    label: l.groups.students(n: n),
                    icon: LucideIcons.circleAlert,
                    tone: TkTone.coral,
                  ),
                  TkPill(label: g.classInfo.name),
                  Text(whereLabel(g.where), style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                  if (g.count > n)
                    Text(
                      l.groups.moreDoubts(n: g.count),
                      style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                g.where == null || g.where!.questionText.trim().isEmpty ? l.groups.noQuestion : g.where!.questionText.trim(),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 17, fontWeight: FontWeight.w700, color: tk.ink).copyWith(height: 1.3),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  TkFaceStack(people: [for (final u in g.students) (initials: u.initials, seed: u.id, name: u.name)], size: 30),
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
                    FolioActionButton(
                      label: one == null ? l.groups.practiceMany(n: n) : l.groups.practiceOne(name: one),
                      busy: practiceBusy,
                      busyLabel: l.folio.asking,
                      onPressed: () => cubit.groupPractice(key),
                    ),
                    TkButton(
                      label: one == null ? l.groups.replyMany(n: n) : l.groups.replyOne(name: one),
                      icon: LucideIcons.replyAll,
                      variant: TkButtonVariant.outline,
                      size: TkButtonSize.sm,
                      onPressed: busyClass ? null : () => cubit.openComposer(key),
                    ),
                    TkButton(
                      label: l.groups.teachInClass,
                      icon: LucideIcons.presentation,
                      variant: TkButtonVariant.outline,
                      size: TkButtonSize.sm,
                      busy: busyClass,
                      busyLabel: l.common.marking,
                      onPressed: () => cubit.groupInClass(key),
                    ),
                    TkButton(
                      label: selected ? l.groups.showAll : l.groups.showTheirs,
                      icon: LucideIcons.list,
                      variant: TkButtonVariant.outline,
                      size: TkButtonSize.sm,
                      onPressed: () => cubit.toggleGroupFilter(key),
                    ),
                  ],
                ),
              ),
              Reveal(
                show: practiceAsk != null && !composing,
                child: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: practiceAsk == null ? const SizedBox.shrink() : FolioAnswer(ask: practiceAsk),
                ),
              ),
              Reveal(
                show: practiceFailed != null && !practiceBusy && !composing,
                child: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: FolioNotConnected(message: practiceFailed == true ? l.folio.unavailable : l.folio.failed, compact: true),
                ),
              ),
              Reveal(
                show: composing,
                child: _ReplyAll(
                  controller: _reply,
                  names: namesList(names, max: 6),
                  count: n,
                  busy: busyReply,
                  drafting: s.busy.contains(draftKey),
                  draftFailed: s.folioFailed[draftKey],
                  onDraft: () async {
                    final draft = await cubit.draftGroupReply(key);
                    if (draft != null && mounted) {
                      _reply.text = draft;
                      _reply.selection = TextSelection.collapsed(offset: draft.length);
                    }
                  },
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
                  child: Text(l.groups.inClassNote, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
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
    required this.drafting,
    required this.draftFailed,
    required this.onDraft,
    required this.onCancel,
    required this.onSend,
  });

  final TextEditingController controller;
  final String names;
  final int count;
  final bool busy;

  /// Folio is writing the draft.
  final bool drafting;

  /// Folio couldn't write it: true when Folio itself is unavailable.
  final bool? draftFailed;
  final VoidCallback onDraft;
  final VoidCallback onCancel;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.doubts;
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
                  l.replyAll.title(names: names),
                  style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ReplyBox(controller: controller, hint: l.replyAll.hint, autofocus: true),
          const SizedBox(height: 10),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, v, _) => Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                TkButton(
                  label: count == 1 ? l.replyAll.sendOne : l.replyAll.sendMany(n: count),
                  icon: LucideIcons.send,
                  size: TkButtonSize.sm,
                  busy: busy,
                  busyLabel: l.common.sending,
                  onPressed: v.text.trim().isEmpty ? null : onSend,
                ),
                TkButton(label: l.common.cancel, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: busy ? null : onCancel),
                FolioActionButton(label: l.common.draft, busy: drafting, busyLabel: l.folio.drafting, onPressed: busy ? null : onDraft),
              ],
            ),
          ),
          Reveal(
            show: draftFailed != null && !drafting,
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: FolioNotConnected(message: draftFailed == true ? l.folio.unavailable : l.folio.failed, compact: true),
            ),
          ),
        ],
      ),
    );
  }
}
