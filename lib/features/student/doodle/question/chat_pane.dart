import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../../work/state/work_items.dart';
import 'hand_off.dart';
import 'doodle_question_cubit.dart';
import 'doodle_question_state.dart';
import 'question_text.dart';

/// Chat with Doodle about this question. The student's messages are stored; Doodle's replies need the
/// Doodle service, so until then the chat says so instead of making anything up.
class ChatPane extends StatefulWidget {
  const ChatPane({super.key, required this.state, required this.cubit, required this.onOpen});

  final DoodleQuestionState state;
  final DoodleQuestionCubit cubit;

  /// Opens another question (Try the next question meanwhile).
  final ValueChanged<int> onOpen;

  @override
  State<ChatPane> createState() => _ChatPaneState();
}

class _ChatPaneState extends State<ChatPane> {
  final _scroll = ScrollController();
  final _msg = TextEditingController();
  final _focus = FocusNode();

  @override
  void didUpdateWidget(covariant ChatPane old) {
    super.didUpdateWidget(old);
    final s = widget.state, o = old.state;
    if (s.messages.length != o.messages.length ||
        s.handoffOpen != o.handoffOpen ||
        s.doubt?.thread.length != o.doubt?.thread.length ||
        s.awaitingReply != o.awaitingReply ||
        (s.replyDraft == null) != (o.replyDraft == null) ||
        s.escalation != o.escalation) {
      _toEnd();
    }
  }

  @override
  void initState() {
    super.initState();
    _toEnd();
  }

  void _toEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      final end = _scroll.position.maxScrollExtent;
      if (TkMotion.reduced(context)) {
        _scroll.jumpTo(end);
      } else {
        _scroll.animateTo(end, duration: const Duration(milliseconds: 260), curve: TkMotion.easeOut);
      }
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    _msg.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _send([String? quick]) async {
    final text = quick ?? _msg.text;
    if (text.trim().isEmpty) return;
    final ok = await widget.cubit.send(text);
    if (ok && quick == null) _msg.clear();
  }

  /// The student's own last words, to start the question to the teacher.
  String get _lastOwnWords {
    for (final m in widget.state.messages.reversed) {
      if (m.role == DoodleRole.student && !isQuickReply(m.text)) return m.text;
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = widget.state;
    final d = s.detail!;
    final f = context.t.student.doodle.question.chat;
    final named = doodleTeacherName(d);
    final teacher = named ?? t.student.doodle.question.side.yourTeacher;
    final index = itemIndexOf(s.items, s.questionId);
    final next = index >= 0 && index + 1 < s.items.length ? s.items[index + 1].first.id : null;
    final doubtOpen = s.doubt != null && s.doubt!.status.isOpen;

    final children = <Widget>[
      if (s.messages.isEmpty && !s.handoffOpen && s.doubt == null)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            children: [
              const DoodleMascot(size: 56),
              const SizedBox(height: 10),
              Text(
                f.askAbout,
                style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              const SizedBox(height: 2),
              Text(f.hintsNot, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
            ],
          ),
        ),
      for (final m in s.messages) m.role == DoodleRole.student ? _StudentBubble(text: m.text) : _DoodleBubble(text: m.text, hint: m.hint),
      if (s.replyDraft != null)
        _DoodleBubble(text: s.replyDraft!)
      else if (s.sending && s.messages.isNotEmpty && s.messages.last.role == DoodleRole.student)
        Semantics(
          liveRegion: true,
          label: f.thinking,
          child: const Align(
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                DoodleMascot(state: MascotState.working, size: 28, disc: true),
                SizedBox(width: 8),
                TkTypingDots(),
              ],
            ),
          ),
        ),
      if (s.escalation != null && !s.handoffOpen && !doubtOpen)
        Container(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          decoration: BoxDecoration(
            color: tk.paperRaised,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: tk.rule, width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                named == null ? f.canHelpYours : f.canHelp(teacher: named),
                style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              const SizedBox(height: 4),
              Text(s.escalation!, style: TkType.sans(fontSize: 13.5, color: tk.ink)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  TkButton(
                    label: named == null ? f.askYours : f.ask(teacher: named),
                    icon: LucideIcons.send,
                    size: TkButtonSize.sm,
                    onPressed: widget.cubit.openHandoff,
                  ),
                  TkButton(label: f.notNow, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: widget.cubit.dismissEscalation),
                ],
              ),
            ],
          ),
        ),
      if (s.awaitingReply)
        Align(
          alignment: Alignment.centerLeft,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DoodleMascot(state: MascotState.waiting, size: 28, disc: true),
                const SizedBox(width: 8),
                Expanded(child: DoodleNotConnected(compact: true, message: context.t.student.doodle.connection.question)),
              ],
            ),
          ),
        ),
      if (s.doubt != null) DoubtSentCard(doubt: s.doubt!, teacher: named, onNext: next == null ? null : () => widget.onOpen(next)),
      for (final r in s.teacherReplies) _TeacherBubble(name: r.author.name.isEmpty ? teacher : r.author.name, text: r.text),
      if (s.handoffOpen) HandOffCard(state: s, cubit: widget.cubit, initialText: s.escalation ?? _lastOwnWords),
    ];

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            itemCount: children.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, i) => children[i],
          ),
        ),
        if (s.sendError != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(
              children: [
                Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(s.sendError!, style: TkType.sans(fontSize: 13, color: tk.danger)),
                ),
              ],
            ),
          ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Row(
            children: [
              _QuickReply(label: quickHint, onTap: s.sending ? null : () => _send(quickHint)),
              const SizedBox(width: 6),
              _QuickReply(label: quickWhy, onTap: s.sending ? null : () => _send(quickWhy)),
              if (!doubtOpen && !s.handoffOpen) ...[const SizedBox(width: 6), _QuickReply(label: quickAsk, teacher: true, onTap: widget.cubit.openHandoff)],
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          child: Row(
            children: [
              Expanded(
                child: TkTextField(controller: _msg, focusNode: _focus, hint: f.input, dense: true, textInputAction: TextInputAction.send, onSubmitted: (_) => _send()),
              ),
              const SizedBox(width: 6),
              TkPressable(
                onTap: s.sending ? null : _send,
                semanticLabel: f.sendToDoodle,
                pressScale: .92,
                builder: (context, st) => AnimatedContainer(
                  duration: TkMotion.of(context, TkMotion.hover),
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(color: st.hovered ? tk.ink.withValues(alpha: .86) : tk.ink, shape: BoxShape.circle),
                  child: s.sending
                      ? Padding(
                          padding: const EdgeInsets.all(12),
                          child: CircularProgressIndicator(strokeWidth: 2, color: tk.paper),
                        )
                      : Icon(LucideIcons.arrowUp, size: 19, color: tk.paper),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StudentBubble extends StatelessWidget {
  const _StudentBubble({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 340),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: tk.action,
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18), bottomLeft: Radius.circular(18), bottomRight: Radius.circular(6)),
          ),
          child: Text(
            text,
            style: TkType.sans(fontSize: 14, color: tk.onAction).copyWith(height: 20 / 14),
          ),
        ),
      ),
    );
  }
}

class _DoodleBubble extends StatelessWidget {
  const _DoodleBubble({required this.text, this.hint});

  final String text;
  final int? hint;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 340),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: tk.marigoldSoft,
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18), bottomRight: Radius.circular(18), bottomLeft: Radius.circular(6)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  TkOverline(
                    'Doodle', // i18n-ignore
                    color: tk.marigoldInk,
                    leading: TkSpark(size: 13, color: tk.marigoldInk),
                  ),
                  const Spacer(),
                  if (hint != null)
                    Text(
                      context.t.student.doodle.question.chat.hint(hint: hint!),
                      style: TkType.mono(fontSize: 11, color: tk.marigoldInk),
                    ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                text,
                style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TeacherBubble extends StatelessWidget {
  const _TeacherBubble({required this.name, required this.text});

  final String name;
  final String text;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            color: tk.paperRaised,
            border: Border.all(color: tk.rule),
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18), bottomRight: Radius.circular(18), bottomLeft: Radius.circular(6)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TkOverline(name),
              const SizedBox(height: 2),
              Text(
                text,
                style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickReply extends StatelessWidget {
  const _QuickReply({required this.label, this.onTap, this.teacher = false});

  final String label;
  final VoidCallback? onTap;

  /// "Teacher se poochna hai" is in the teacher's pen.
  final bool teacher;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: label,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        transform: Matrix4.translationValues(0, s.hovered ? -2 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: teacher ? tk.coral : (s.hovered ? tk.actionInk : tk.ruleStrong)),
        ),
        child: Text(label, style: TkType.sans(fontSize: 13, color: teacher ? tk.coralInk : (s.hovered ? tk.actionInk : tk.ink))),
      ),
    );
  }
}
