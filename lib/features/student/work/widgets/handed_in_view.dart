import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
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
    final l = context.t.student.work.handedIn;
    final s = widget.state;
    final d = s.detail!;
    final teacher = teacherOf(d);
    final at = d.submission?.submittedAt;
    final when = at == null ? '' : l.at(date: tkDate(at), time: tkTime(at));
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
                  widget.justNow ? l.submittedTo(teacher: teacherOf(d, capital: true)) : context.t.student.work.page.handedIn,
                  textAlign: TextAlign.center,
                  style: TkType.display(fontSize: 30, color: tk.ink).copyWith(height: 1.1),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Column(
                    children: [
                      Text(
                        '${l.summary(title: d.title, answered: s.answeredCount, total: s.items.length)}$when',
                        textAlign: TextAlign.center,
                        style: TkType.sans(fontSize: 15, color: tk.inkMuted).copyWith(height: 1.5),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.justNow
                            ? (hasWritten ? l.releasesWritten(teacher: teacherOf(d, capital: true)) : l.releases(teacher: teacherOf(d, capital: true)))
                            : l.marksLater(teacher: teacher),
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
                    TkButton(label: l.back, onPressed: () => context.go('/student/homework')),
                    TkButton(label: _answers ? l.hide : l.show, variant: TkButtonVariant.outline, onPressed: () => setState(() => _answers = !_answers)),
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
                        child: Text(l.yourAnswers, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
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
                                        item.isGroup
                                            ? 'Q${item.number}${item.parts[p].part.isEmpty ? '' : item.parts[p].part}' // i18n-ignore: a question number
                                            : 'Q${item.number}',
                                        style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.inkMuted),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          AnswerInputView.drawsQuestionText(item.parts[p]) ? context.t.student.work.types.fillBlank : item.parts[p].text,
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
