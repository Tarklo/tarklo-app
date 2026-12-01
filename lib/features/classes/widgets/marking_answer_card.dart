import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/answer_logic.dart';
import '../state/marking_cubit.dart';
import 'answer_parts.dart';

/// One answer the teacher marks: the answer as its type reads, the working, the auto-marked part
/// (for questions that keep method marks), the marking points as ticks, the mark stepper, feedback
/// and Save. [heading] replaces the student's name (the hand-in view shows the question instead).
class MarkingAnswerCard extends StatefulWidget {
  const MarkingAnswerCard({super.key, required this.question, required this.answer, this.heading});

  final MarkingQuestion question;
  final MarkingAnswer answer;
  final Widget? heading;

  @override
  State<MarkingAnswerCard> createState() => _MarkingAnswerCardState();
}

class _MarkingAnswerCardState extends State<MarkingAnswerCard> {
  late final _feedback = TextEditingController(text: context.read<MarkingCubit>().state.draftFor(widget.answer).feedback);

  @override
  void dispose() {
    _feedback.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.marking.card;
    final cubit = context.read<MarkingCubit>();
    final a = widget.answer;
    final q = widget.question;
    final draft = context.select<MarkingCubit, AnswerDraft>((c) => c.state.draftFor(a));
    final saving = context.select<MarkingCubit, SaveStatus>((c) => c.state.saving[a.answerId] ?? SaveStatus.idle);
    final error = context.select<MarkingCubit, String?>((c) => c.state.saveErrors[a.answerId]);
    final dirty = draft.differsFrom(a);
    final canSave = draft.score != null && (dirty || !a.isMarked);
    return AnimatedContainer(
      duration: TkMotion.of(context, TkMotion.hover),
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: saving == SaveStatus.saved ? tk.mintInk : tk.rule, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: widget.heading ?? StudentName(student: a.student)),
              const SizedBox(width: 8),
              a.isMarked ? TkPill(label: l.marked, icon: LucideIcons.check, tone: TkTone.mint) : TkPill(label: l.toMark, icon: LucideIcons.penLine, tone: TkTone.coral),
            ],
          ),
          const SizedBox(height: 8),
          AnswerBody(question: q, answer: a),
          WorkingStrip(answer: a),
          if (autoScoreLine(q, a) case final line?) ...[
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(LucideIcons.check, size: 15, color: tk.mintInk),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(line, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                ),
              ],
            ),
          ],
          if (q.type == QuestionType.subjective && q.criteria.isNotEmpty) ...[
            const SizedBox(height: 10),
            for (var i = 0; i < q.criteria.length; i++) _Criterion(label: q.criteria[i], checked: draft.criteria.contains(i), onTap: () => cubit.toggleCriterion(a, i)),
          ],
          const SizedBox(height: 10),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _Bump(
                value: draft.score,
                child: TkMarkStepper(value: draft.score, max: q.points.toDouble(), onChanged: (v) => cubit.setScore(a, v)),
              ),
              if (draft.score == null) Text(l.setMark, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
            ],
          ),
          const SizedBox(height: 10),
          TkTextField(controller: _feedback, hint: l.feedbackHint, dense: true, maxLines: 3, minLines: 1, onChanged: (v) => cubit.setFeedback(a, v)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                  child: error == null
                      ? const SizedBox.shrink()
                      : Row(
                          key: ValueKey(error),
                          children: [
                            Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(error, style: TkType.sans(fontSize: 13, color: tk.danger)),
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(width: 8),
              TkButton(
                label: a.isMarked ? l.saveChanges : l.saveMark,
                variant: TkButtonVariant.outline,
                size: TkButtonSize.sm,
                busy: saving == SaveStatus.saving,
                busyLabel: l.saving,
                success: saving == SaveStatus.saved,
                successLabel: l.saved,
                onPressed: canSave ? () => cubit.save(a) : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Criterion extends StatelessWidget {
  const _Criterion({required this.label, required this.checked, required this.onTap});

  final String label;
  final bool checked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      checked: checked,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: label,
        pressScale: .99,
        focusRadius: 8,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          margin: const EdgeInsets.only(bottom: 4),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(color: checked ? tk.mintSoft : (s.hovered ? tk.paperSunk : Colors.transparent), borderRadius: BorderRadius.circular(8)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedSwitcher(
                duration: TkMotion.of(context, const Duration(milliseconds: 160)),
                transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                child: Icon(checked ? LucideIcons.squareCheck : LucideIcons.square, key: ValueKey(checked), size: 18, color: checked ? tk.mintInk : tk.inkMuted),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: TkType.sans(fontSize: 13, color: checked ? tk.mintInk : tk.ink).copyWith(height: 18 / 13),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pops the stepper's number when it changes (wireframe "bump").
class _Bump extends StatefulWidget {
  const _Bump({required this.value, required this.child});

  final double? value;
  final Widget child;

  @override
  State<_Bump> createState() => _BumpState();
}

class _BumpState extends State<_Bump> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 260), value: 1);

  @override
  void didUpdateWidget(covariant _Bump oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value && !TkMotion.reduced(context)) _c.forward(from: 0);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) {
        final t = _c.value;
        final scale = t >= 1 ? 1.0 : (t < .6 ? .94 + .1 * (t / .6) : 1.04 - .04 * ((t - .6) / .4));
        return Transform.scale(scale: scale, child: child);
      },
      child: widget.child,
    );
  }
}

/// The student's avatar and name, at the top of an answer card.
class StudentName extends StatelessWidget {
  const StudentName({super.key, required this.student});

  final UserRef student;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Row(
      children: [
        TkAvatar(initials: student.initials, seed: student.id, size: 28),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            student.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
          ),
        ),
      ],
    );
  }
}

/// An auto-marked answer: what the student gave (blanks, pairs and orderings against the key),
/// whether it was right, the mark, and any working.
class AutoMarkedCard extends StatelessWidget {
  const AutoMarkedCard({super.key, required this.question, required this.answer, this.heading});

  final MarkingQuestion question;
  final MarkingAnswer answer;
  final Widget? heading;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.marking.card;
    final a = answer;
    final correct = a.isCorrect;
    final partly = correct == false && (a.score ?? 0) > 0;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: heading ?? StudentName(student: a.student)),
              const SizedBox(width: 8),
              if (correct == true)
                TkPill(label: l.correct, icon: LucideIcons.check, tone: TkTone.mint)
              else if (partly)
                TkPill(label: l.partlyRight, icon: LucideIcons.circleDashed)
              else if (correct == false)
                TkPill(label: l.notCorrect, icon: LucideIcons.x)
              else
                TkPill(label: l.autoMarked, icon: LucideIcons.check),
              const SizedBox(width: 10),
              Text(a.score == null ? '– / ${question.points}' : '${tkMarks(a.score!)} / ${question.points}', style: TkType.mono(fontSize: 13, color: tk.inkMuted)),
            ],
          ),
          const SizedBox(height: 8),
          AnswerBody(question: question, answer: a),
          WorkingStrip(answer: a),
        ],
      ),
    );
  }
}
