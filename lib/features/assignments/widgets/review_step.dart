import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignment_draft.dart';
import '../state/new_assignment_cubit.dart';
import '../state/new_assignment_state.dart';
import 'parts.dart';

/// Step 4: what goes out, with Edit links back to each step, Zuro's check, and a
/// student's-eye preview.
class ReviewStep extends StatelessWidget {
  const ReviewStep({super.key, required this.onEdit});

  final ValueChanged<AssignStep> onEdit;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewAssignmentCubit, NewAssignmentState>(
      builder: (context, s) {
        final now = context.read<NewAssignmentCubit>().now();
        final left = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Summary(state: s, onEdit: onEdit),
            const SizedBox(height: 14),
            const _ZuroCheck(),
          ],
        );
        final preview = _StudentPreview(state: s, now: now);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const StepHeading(title: 'Check and assign', lead: 'This is what goes out. Change anything with Edit.'),
            LayoutBuilder(
              builder: (context, c) => c.maxWidth >= 880
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: left),
                        const SizedBox(width: 22),
                        SizedBox(width: 380, child: preview),
                      ],
                    )
                  : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [left, const SizedBox(height: 22), preview]),
            ),
          ],
        );
      },
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.state, required this.onEdit});

  final NewAssignmentState state;
  final ValueChanged<AssignStep> onEdit;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = state;
    final d = s.draft;
    final mono = TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink);
    final due = d.dueAt;
    final rows = <(String, Widget, AssignStep)>[
      ('Classes', Text('${s.pickedClassNames.join(', ')} · ${tkCount(s.studentCount, 'student', 'students')}'), AssignStep.classes),
      (
        'Questions',
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: '${d.questions.length}', style: mono),
              TextSpan(text: ' · ${typeMixLine(d.questions)}'),
            ],
          ),
        ),
        AssignStep.questions,
      ),
      ('Marks', Text('${d.totalMarks}', style: mono), AssignStep.questions),
      ('Title', Text(d.title.trim()), AssignStep.settings),
      if (d.instructions.trim().isNotEmpty) ('Instructions', Text(d.instructions.trim(), maxLines: 3, overflow: TextOverflow.ellipsis), AssignStep.settings),
      ('Due', due == null ? const Text('No due date') : Text(dueLine(due)), AssignStep.settings),
      ('Options', Text(optionsLine(d)), AssignStep.settings),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tk.rule),
      ),
      child: LayoutBuilder(
        builder: (context, c) {
          final stacked = c.maxWidth < 460;
          return Column(
            children: [
              for (var i = 0; i < rows.length; i++)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    border: i == 0 ? null : Border(top: BorderSide(color: tk.rule)),
                  ),
                  child: DefaultTextStyle.merge(
                    style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
                    child: _row(context, rows[i], stacked),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _row(BuildContext context, (String, Widget, AssignStep) row, bool stacked) {
    final tk = context.tk;
    final (label, value, step) = row;
    final edit = Semantics(
      label: 'Edit ${label.toLowerCase()}',
      button: true,
      excludeSemantics: true,
      onTap: () => onEdit(step),
      child: TkLink(label: 'Edit', fontSize: 13, onPressed: () => onEdit(step)),
    );
    final labelText = Text(label, style: TkType.sans(fontSize: 14, color: tk.inkMuted));
    if (stacked) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [labelText, const SizedBox(height: 2), value]),
          ),
          const SizedBox(width: 12),
          edit,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 140, child: labelText),
        const SizedBox(width: 12),
        Expanded(child: value),
        const SizedBox(width: 12),
        edit,
      ],
    );
  }
}

/// Zuro reads the assignment through before it goes out. The Zuro service isn't connected
/// yet, so asking shows Zuro waiting and the honest not-connected line; nothing is made up.
class _ZuroCheck extends StatefulWidget {
  const _ZuroCheck();

  @override
  State<_ZuroCheck> createState() => _ZuroCheckState();
}

class _ZuroCheckState extends State<_ZuroCheck> {
  bool _asked = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(16)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ZuroMascot(state: _asked ? MascotState.waiting : MascotState.ready, size: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Zuro's check",
                  style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.marigoldInk),
                ),
                const SizedBox(height: 2),
                Text(
                  'Zuro can read it through before it goes out: how long it takes, what needs marking by hand, and whether the mix of easy and hard is fair.',
                  style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
                ),
                const SizedBox(height: 10),
                AnimatedSize(
                  duration: sizeDuration(context, TkMotion.field),
                  curve: TkMotion.easeOut,
                  alignment: Alignment.topLeft,
                  child: _asked
                      ? const ZuroNotConnected(compact: true)
                      : TkButton(label: 'Ask Zuro to check it', variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: () => setState(() => _asked = true)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The calm student side: soft tints, "Due Thursday", no Zuro.
class _StudentPreview extends StatelessWidget {
  const _StudentPreview({required this.state, required this.now});

  final NewAssignmentState state;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = state;
    final d = s.draft;
    final first = s.pickedClasses.isEmpty ? null : s.pickedClasses.first;
    final classLine = first == null ? '' : (first.subject.isEmpty ? first.name : '${first.subject} · ${first.name}');
    final due = d.dueAt;
    final evening = Theme.of(context).brightness == Brightness.dark;
    final q = d.questions.isEmpty ? null : d.questions.first;
    final small = TkType.sans(fontSize: 13, color: tk.inkMuted);

    Widget card(Widget child) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tk.rule),
      ),
      child: child,
    );

    return Semantics(
      container: true,
      label: 'What a student sees',
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: tk.paper,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: tk.rule),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TkOverline('What a student sees'),
            const SizedBox(height: 10),
            card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (classLine.isNotEmpty) Text(classLine, style: small),
                  const SizedBox(height: 2),
                  Text(
                    d.title.trim(),
                    style: TkType.sans(fontSize: 17, fontWeight: FontWeight.w600, color: tk.ink),
                  ),
                  const SizedBox(height: 2),
                  Text('${questionCount(d.questions.length)} · ${tkMarksLabel(d.totalMarks)}', style: small),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      if (due != null) _CalmPill(label: '${studentDue(due, now)}, ${timeLabel(due)}', icon: LucideIcons.calendar, tone: TkTone.cobalt),
                      const _CalmPill(label: 'Not started'),
                    ],
                  ),
                  if (d.instructions.trim().isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      d.instructions.trim(),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 15, color: tk.inkMuted).copyWith(height: 22 / 15),
                    ),
                  ],
                  if (d.piloHints) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        children: [
                          SvgPicture.asset(TkMascots.pilo(PiloMood.hello, evening: evening), width: 30, height: 30, excludeFromSemantics: true),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text('Stuck? Pilo can give you a hint.', style: TkType.sans(fontSize: 13, color: tk.marigoldInk)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (q != null) ...[const SizedBox(height: 12), card(_FirstQuestion(question: q, count: d.questions.length))],
          ],
        ),
      ),
    );
  }
}

/// A soft-tint pill whose label can wrap on narrow phones.
class _CalmPill extends StatelessWidget {
  const _CalmPill({required this.label, this.icon, this.tone = TkTone.neutral});

  final String label;
  final IconData? icon;
  final TkTone tone;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final fg = tone.ink(tk);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: tone.soft(tk), borderRadius: BorderRadius.circular(TkSize.radiusPill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 14, color: fg), const SizedBox(width: 6)],
          Flexible(
            child: Text(
              label,
              style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

/// Question 1 as the student reads it: body-lg (17/28), options to choose from, or a box to answer in.
class _FirstQuestion extends StatelessWidget {
  const _FirstQuestion({required this.question, required this.count});

  final PickedQuestion question;
  final int count;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final q = question;
    final multi = q.type == QuestionType.msq;
    final options = q.options.take(4).toList();
    Widget answerBox(String hint, {bool mono = false, double height = 44}) => Container(
      width: double.infinity,
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: tk.paperSunk,
        borderRadius: BorderRadius.circular(TkSize.radiusSm),
        border: Border.all(color: tk.rule),
      ),
      child: Text(
        hint,
        style: mono ? TkType.mono(fontSize: 15, color: tk.inkMuted) : TkType.sans(fontSize: 15, color: tk.inkMuted),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Question 1 of $count', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
        const SizedBox(height: 8),
        Text(
          q.text,
          style: TkType.sans(fontSize: 17, color: tk.ink).copyWith(height: 28 / 17),
        ),
        const SizedBox(height: 12),
        if (options.isNotEmpty)
          for (final o in options)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(TkSize.radiusMd),
                  border: Border.all(color: tk.rule),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: multi ? BoxShape.rectangle : BoxShape.circle,
                        borderRadius: multi ? BorderRadius.circular(5) : null,
                        border: Border.all(color: tk.ruleStrong, width: 1.5),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(o, style: TkType.sans(fontSize: 15, color: tk.ink)),
                    ),
                  ],
                ),
              ),
            )
        else if (q.type == QuestionType.nat)
          answerBox('Type your answer', mono: true)
        else if (q.type == QuestionType.subjective)
          answerBox('Write your answer', height: 72),
      ],
    );
  }
}
