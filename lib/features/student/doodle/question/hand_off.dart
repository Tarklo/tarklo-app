import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../../work/answers/answer_logic.dart';
import '../../work/state/work_items.dart';
import 'doodle_question_cubit.dart';
import 'doodle_question_state.dart';
import 'question_text.dart';

/// Asking the teacher, inline in the chat: the question, what the student wants to ask in their
/// own words, what Doodle adds (only when there is something), sharing the chat, and Send. Nothing
/// goes to the teacher without the student pressing Send.
class HandOffCard extends StatefulWidget {
  const HandOffCard({super.key, required this.state, required this.cubit, required this.initialText});

  final DoodleQuestionState state;
  final DoodleQuestionCubit cubit;
  final String initialText;

  @override
  State<HandOffCard> createState() => _HandOffCardState();
}

class _HandOffCardState extends State<HandOffCard> {
  late final TextEditingController _text = TextEditingController(text: widget.initialText);
  bool _share = true;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = widget.state;
    final q = s.question!;
    final f = context.t.student.doodle.question.handoff;
    final named = doodleTeacherName(s.detail!);
    final note = doodleNoteFor(s);
    final hasChat = s.chat != null && s.messages.isNotEmpty;
    final index = itemIndexOf(s.items, q.id);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: TkMotion.reduced(context) ? 1 : 0, end: 1),
      duration: TkMotion.of(context, const Duration(milliseconds: 320)),
      curve: TkMotion.spring,
      builder: (context, v, child) => Opacity(
        opacity: v.clamp(0, 1),
        child: Transform.translate(offset: Offset(0, 12 * (1 - v)), child: child),
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: tk.ruleStrong, width: 1.5),
          color: tk.paperRaised,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TkOverline(f.yourQuestion),
            const SizedBox(height: 4),
            Text(
              'Q${index + 1} · ${plainQuestionText(q.text)}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TkType.sans(fontSize: 13, color: tk.inkMuted),
            ),
            const SizedBox(height: 10),
            TkTextField(
              controller: _text,
              hint: named == null ? f.askYours : f.ask(teacher: named),
              maxLines: 5,
              minLines: 3,
              error: s.handoffError,
            ),
            if (note.isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TkOverline(
                      f.doodleAdds,
                      color: tk.marigoldInk,
                      leading: TkSpark(size: 14, color: tk.marigoldInk),
                    ),
                    const SizedBox(height: 4),
                    for (final line in note)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text('•  $line', style: TkType.sans(fontSize: 13, color: tk.ink).copyWith(height: 1.45)),
                      ),
                  ],
                ),
              ),
            ],
            TkSwitchRow(label: f.share, help: hasChat ? null : f.nothingToShare, value: hasChat && _share, onChanged: hasChat ? (v) => setState(() => _share = v) : null),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                TkButton(
                  label: named == null ? f.sendToYours : f.sendTo(teacher: named),
                  icon: LucideIcons.send,
                  size: TkButtonSize.sm,
                  busy: s.handoffSending,
                  busyLabel: f.sending,
                  onPressed: () => widget.cubit.sendDoubt(_text.text, shareChat: hasChat && _share),
                ),
                TkButton(label: f.notNow, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: s.handoffSending ? null : widget.cubit.closeHandoff),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The mint "sent" line, with a way on to the next question.
class DoubtSentCard extends StatelessWidget {
  const DoubtSentCard({super.key, required this.doubt, required this.teacher, this.onNext});

  final DoubtDetail doubt;

  /// The teacher's name, or null when there is none ("your teacher").
  final String? teacher;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final answered = doubt.thread.any((m) => m.role == AuthorRole.teacher);
    final f = context.t.student.doodle.question.handoff;
    final named = teacher;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: tk.mintSoft, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(LucideIcons.circleCheck, size: 17, color: tk.mintInk),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  named == null ? (answered ? f.repliedYours : f.sentYours) : (answered ? f.replied(teacher: named) : f.sent(teacher: named)),
                  style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.mintInk),
                ),
              ),
            ],
          ),
          if (onNext != null && !answered) ...[
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: TkLink(label: f.tryNext, icon: LucideIcons.arrowRight, fontSize: 13, onPressed: onNext),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
