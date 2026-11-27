import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import '../answers/answer_input.dart';
import '../answers/response_view.dart';
import '../state/work_state.dart';
import 'work_header.dart';

/// Handed in and waiting for marks: the calm tick, when marks come, back to Homework, and the
/// student's answers (read only). [justNow] is the done step straight after submitting.
class HandedInView extends StatefulWidget {
  const HandedInView({super.key, required this.state, this.justNow = false});

  final WorkState state;
  final bool justNow;

  @override
  State<HandedInView> createState() => _HandedInViewState();
}

class _HandedInViewState extends State<HandedInView> {
  bool _answers = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = widget.state;
    final d = s.detail!;
    final teacher = teacherOf(d);
    final at = d.submission?.submittedAt;
    final when = at == null ? '' : ' · ${tkDate(at)}, ${tkTime(at)}';
    final hasWritten = d.questions.any((q) => q.type.wire == 'subjective');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TkEntrance(
          index: 1,
          child: WorkBox(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 44),
            child: Column(
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: TkMotion.reduced(context) ? 1 : .4, end: 1),
                  duration: TkMotion.of(context, const Duration(milliseconds: 420)),
                  curve: TkMotion.spring,
                  builder: (context, v, child) => Opacity(
                    opacity: v.clamp(0, 1),
                    child: Transform.scale(scale: v, child: child),
                  ),
                  child: Container(
                    width: 76,
                    height: 76,
                    decoration: BoxDecoration(color: tk.mintSoft, shape: BoxShape.circle),
                    child: Icon(LucideIcons.check, size: 36, color: tk.mintInk),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  widget.justNow ? 'Submitted to ${teacherOf(d, capital: true)}' : 'Handed in',
                  textAlign: TextAlign.center,
                  style: TkType.display(fontSize: 30, color: tk.ink).copyWith(height: 1.1),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    children: [
                      Text(
                        '${d.title} · ${s.answeredCount} of ${s.items.length} answered$when',
                        textAlign: TextAlign.center,
                        style: TkType.sans(fontSize: 15, color: tk.inkMuted).copyWith(height: 1.5),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.justNow
                            ? '${teacherOf(d, capital: true)} releases marks after ${hasWritten ? 'checking the written answers' : 'checking them'}. '
                                  "You'll get a notification, and Pilo can then help you with anything you lost marks on."
                            : "Marks come after $teacher checks them. You'll get a notification when they're out.",
                        textAlign: TextAlign.center,
                        style: TkType.sans(fontSize: 15, color: tk.inkMuted).copyWith(height: 1.5),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    TkButton(label: 'Back to homework', onPressed: () => context.go('/student/homework')),
                    TkButton(label: _answers ? 'Hide my answers' : 'See my answers', variant: TkButtonVariant.outline, onPressed: () => setState(() => _answers = !_answers)),
                  ],
                ),
              ],
            ),
          ),
        ),
        RevealSize(
          child: !_answers
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text("Your answers. You can't change them now.", style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
                      ),
                      for (final item in s.items)
                        for (var p = 0; p < item.parts.length; p++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: WorkBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.isGroup ? 'Q${item.number}${item.parts[p].part.isEmpty ? '' : item.parts[p].part}' : 'Q${item.number}',
                                        style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.inkMuted),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          AnswerInputView.drawsQuestionText(item.parts[p]) ? 'Fill in the blanks' : item.parts[p].text,
                                          style: TkType.sans(fontSize: 16, color: tk.ink).copyWith(height: 1.5),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  ResponseView(question: item.parts[p], response: s.responses[item.parts[p].id], uploads: s.uploads),
                                ],
                              ),
                            ),
                          ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}
