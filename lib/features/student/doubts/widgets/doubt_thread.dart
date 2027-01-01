import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/doubts_cubit.dart';
import '../state/doubts_logic.dart';
import '../state/doubts_state.dart';
import 'doubt_list.dart';

/// What "Still confused" puts in the reply box for the student to finish.
String get stillConfusedStart => t.student.doubts.actions.stillConfusedStart;

/// The open doubt: what the student asked, what Doodle added, the teacher's replies and what to
/// do next.
class DoubtThread extends StatefulWidget {
  const DoubtThread({super.key});

  @override
  State<DoubtThread> createState() => _DoubtThreadState();
}

class _DoubtThreadState extends State<DoubtThread> {
  final _reply = TextEditingController();
  final _replyFocus = FocusNode();

  @override
  void dispose() {
    _reply.dispose();
    _replyFocus.dispose();
    super.dispose();
  }

  void _go(String location) => GoRouter.maybeOf(context)?.go(location);

  void _stillConfused() {
    if (_reply.text.trim().isEmpty) {
      final start = stillConfusedStart;
      _reply.value = TextEditingValue(
        text: start,
        selection: TextSelection.collapsed(offset: start.length),
      );
    }
    _replyFocus.requestFocus();
  }

  Future<void> _send(String? teacher) async {
    final cubit = context.read<DoubtsCubit>();
    final text = _reply.text;
    if (text.trim().isEmpty) {
      _replyFocus.requestFocus();
      return;
    }
    final ok = await cubit.reply(text);
    if (!mounted) return;
    if (ok) {
      _reply.clear();
      TkToast.show(context, teacher == null ? context.t.student.doubts.toasts.sentYours : context.t.student.doubts.toasts.sent(teacher: teacher));
    }
  }

  Future<void> _solve() async {
    final cubit = context.read<DoubtsCubit>();
    await cubit.solve();
    if (mounted && cubit.state.actionError == null) TkToast.show(context, context.t.student.doubts.toasts.solved);
  }

  Future<void> _withdraw() async {
    final cubit = context.read<DoubtsCubit>();
    await cubit.withdraw();
    if (mounted && cubit.state.actionError == null) TkToast.show(context, context.t.student.doubts.toasts.withdrawn);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DoubtsCubit, DoubtsState>(
      listenWhen: (a, b) => a.selectedId != b.selectedId,
      listener: (context, state) => _reply.clear(),
      builder: (context, state) {
        final cubit = context.read<DoubtsCubit>();
        final Widget body;
        if (state.status == DoubtsLoad.loading || state.detailStatus == DoubtsLoad.loading) {
          body = TkLoading(label: context.t.student.doubts.thread.opening);
        } else if (state.status == DoubtsLoad.error) {
          body = const SizedBox(height: 120);
        } else if (state.detailStatus == DoubtsLoad.error) {
          body = TkErrorState(message: state.detailError ?? doubtLoadError, onRetry: state.detailError == doubtMissing ? null : () => cubit.select(state.selectedId, force: true));
        } else if (state.detail == null) {
          body = TkEmptyState(
            title: context.t.student.doubts.thread.noneTitle,
            body: state.doubts.isEmpty ? context.t.student.doubts.thread.noneBody : context.t.student.doubts.thread.nonePick,
          );
        } else {
          body = _thread(context, state, state.detail!);
        }
        return DoubtsBox(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 22),
          child: AnimatedSwitcher(
            duration: TkMotion.of(context, const Duration(milliseconds: 220)),
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(begin: const Offset(0, .02), end: Offset.zero).animate(a),
                child: child,
              ),
            ),
            child: KeyedSubtree(key: ValueKey('${state.selectedId}-${state.detailStatus}'), child: body),
          ),
        );
      },
    );
  }

  Widget _thread(BuildContext context, DoubtsState state, DoubtDetail d) {
    final tk = context.tk;
    final f = context.t.student.doubts;
    final named = teacherName(d, state.teachers, d.thread);
    final teacher = named ?? f.thread.yourTeacher;
    final where = d.where;
    final open = d.status.isOpen;
    final busy = state.busy;
    final subject = d.classInfo.subject.trim();
    final meta = [if (subject.isNotEmpty && subject != d.classInfo.name) subject, d.classInfo.name, ?named, whereLabel(d)].join(' · ');
    final thread = replies(d, d.thread);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            DoubtStatusPill(d.status),
            Text(meta, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
          ],
        ),
        const SizedBox(height: 14),
        // What you asked.
        _Message(
          avatar: TkAvatar(initials: d.student.initials.isEmpty ? f.thread.me : d.student.initials, tone: TkTone.cobalt, size: 36),
          who: f.thread.you,
          when: whenLabel(d.createdAt),
          child: Text(d.text, style: TkType.display(fontSize: 22, color: tk.ink).copyWith(height: 1.25)),
        ),
        if (where != null && where.questionText.trim().isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 48, bottom: 14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    where.position > 0 ? 'Q${where.position}' : f.thread.theQuestion,
                    style: TkType.mono(fontSize: 12, fontWeight: FontWeight.w600, color: tk.inkMuted),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    where.questionText.trim(),
                    style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
                  ),
                ],
              ),
            ),
          ),
        if (d.doodleNote.isNotEmpty)
          _Message(
            avatar: const DoodleMascot(size: 28, disc: true),
            who: 'Doodle', // i18n-ignore
            whoSuffix: named == null ? f.thread.doodleAddedYours : f.thread.doodleAdded(teacher: named),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(14)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final n in d.doodleNote)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: Text(
                        '•  $n',
                        style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
                      ),
                    ),
                ],
              ),
            ),
          ),
        for (final m in thread)
          TkEntrance(
            key: ValueKey('m-${m.id}'),
            offset: 10,
            child: _Message(
              avatar: m.role == AuthorRole.student
                  ? TkAvatar(initials: m.author.initials.isEmpty ? f.thread.me : m.author.initials, tone: TkTone.cobalt, size: 36)
                  : TkAvatar(initials: m.author.initials, tone: TkTone.neutral, size: 36),
              who: m.role == AuthorRole.student ? f.thread.you : (m.author.name.trim().isEmpty ? teacher : m.author.name.trim()),
              when: m.id < 0 ? f.thread.sending : whenLabel(m.createdAt),
              child: m.role == AuthorRole.teacher
                  ? Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
                      child: Text(
                        m.text,
                        style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 23 / 15),
                      ),
                    )
                  : Text(
                      m.text,
                      style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 23 / 15),
                    ),
            ),
          ),
        if (d.status == DoubtStatus.open && !hasTeacherReply(d, d.thread))
          _Note(
            icon: LucideIcons.clock,
            text: named == null ? f.notes.waitingYours : f.notes.waiting(teacher: named),
          )
        else if (d.status == DoubtStatus.open)
          _Note(
            icon: LucideIcons.clock,
            text: named == null ? f.notes.sentYours : f.notes.sent(teacher: named),
          )
        else if (d.status == DoubtStatus.inClass)
          _Note(
            icon: LucideIcons.presentation,
            text: named == null ? f.notes.inClassYours : f.notes.inClass(teacher: named),
          ),
        if (d.doodleChatId != null)
          Padding(
            padding: const EdgeInsets.only(left: 48, bottom: 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: TkLink(label: f.thread.openChat, icon: LucideIcons.arrowRight, fontSize: 13, onPressed: () => _go('/student/doodle?chat=${d.doodleChatId}')),
              ),
            ),
          ),
        if (open) ...[
          Divider(height: 1, thickness: 1, color: tk.rule),
          const SizedBox(height: 14),
          if (d.status == DoubtStatus.answered || d.status == DoubtStatus.inClass || where != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (d.status == DoubtStatus.answered || d.status == DoubtStatus.inClass) ...[
                    TkButton(
                      label: f.actions.thanks,
                      icon: LucideIcons.check,
                      variant: TkButtonVariant.outline,
                      size: TkButtonSize.sm,
                      busy: busy == DoubtAction.solve,
                      busyLabel: f.actions.saving,
                      onPressed: busy == null ? _solve : null,
                    ),
                    TkButton(
                      label: f.actions.stillConfused,
                      icon: LucideIcons.messageCircleQuestion,
                      variant: TkButtonVariant.outline,
                      size: TkButtonSize.sm,
                      onPressed: _stillConfused,
                    ),
                  ],
                  if (where != null)
                    TkButton(
                      label: f.actions.tryAgain,
                      icon: LucideIcons.arrowRight,
                      variant: TkButtonVariant.outline,
                      size: TkButtonSize.sm,
                      onPressed: () => _go('/student/doodle/question?assignment=${where.assignmentId}&question=${where.questionId}'),
                    ),
                ],
              ),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: TkTextField(
                  controller: _reply,
                  focusNode: _replyFocus,
                  hint: d.status == DoubtStatus.open
                      ? (named == null ? f.actions.addDetailYours : f.actions.addDetail(teacher: named))
                      : (named == null ? f.actions.replyYours : f.actions.reply(teacher: named)),
                  maxLines: 5,
                  minLines: 1,
                  onChanged: (_) {
                    if (state.actionError != null) context.read<DoubtsCubit>().dismissError();
                  },
                ),
              ),
              const SizedBox(width: 8),
              TkButton(
                label: f.actions.send,
                icon: LucideIcons.send,
                busy: busy == DoubtAction.reply,
                busyLabel: f.actions.sending,
                onPressed: busy == null ? () => _send(named) : null,
              ),
            ],
          ),
          if (canWithdraw(d, d.thread))
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: TkButton(
                  label: f.actions.withdraw,
                  variant: TkButtonVariant.ghost,
                  size: TkButtonSize.sm,
                  busy: busy == DoubtAction.withdraw,
                  busyLabel: f.actions.withdrawing,
                  onPressed: busy == null ? _withdraw : null,
                ),
              ),
            ),
        ] else if (where != null)
          Align(
            alignment: Alignment.centerLeft,
            child: TkButton(
              label: f.actions.tryAgain,
              icon: LucideIcons.arrowRight,
              variant: TkButtonVariant.outline,
              size: TkButtonSize.sm,
              onPressed: () => _go('/student/doodle/question?assignment=${where.assignmentId}&question=${where.questionId}'),
            ),
          ),
        _ActionError(message: state.actionError),
      ],
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.avatar, required this.who, required this.child, this.when, this.whoSuffix});

  final Widget avatar;
  final String who;
  final String? whoSuffix;
  final String? when;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 36, child: Center(child: avatar)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: who,
                        style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.ink),
                      ),
                      if (whoSuffix != null) TextSpan(text: whoSuffix),
                      if (when != null) TextSpan(text: ' · $when'),
                    ],
                  ),
                  style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                ),
                const SizedBox(height: 4),
                child,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: tk.paperSunk, shape: BoxShape.circle),
            child: Icon(icon, size: 16, color: tk.inkMuted),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
          ),
        ],
      ),
    );
  }
}

class _ActionError extends StatelessWidget {
  const _ActionError({required this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final m = message;
    final child = m == null
        ? const SizedBox(width: double.infinity)
        : Padding(
            padding: const EdgeInsets.only(top: 10),
            child: TkShake(
              trigger: m,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(m, style: TkType.sans(fontSize: 13, color: tk.danger)),
                  ),
                ],
              ),
            ),
          );
    if (TkMotion.reduced(context)) return child;
    return AnimatedSize(duration: TkMotion.field, curve: TkMotion.easeOut, alignment: Alignment.topLeft, child: child);
  }
}
