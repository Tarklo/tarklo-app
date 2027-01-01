import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assign_text.dart';
import '../state/assignment_draft.dart';
import '../state/new_assignment_cubit.dart';
import '../state/new_assignment_state.dart';
import 'parts.dart';

/// Step 4: what goes out, with Edit links back to each step, Folio's check, and a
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
            const _FolioCheck(),
          ],
        );
        final preview = _StudentPreview(state: s, now: now);
        final l = context.t.assignments.review;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            StepHeading(title: l.title, lead: l.lead),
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
    final l = context.t.assignments.review;
    final due = d.dueAt;
    final rows = <(String, String, Widget, AssignStep)>[
      (l.rows.classes, l.editRow.classes, Text('${s.pickedClassNames.join(', ')} · ${studentsText(s.studentCount)}'), AssignStep.classes),
      (
        l.rows.questions,
        l.editRow.questions,
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: '${d.questionCount}', style: mono),
              TextSpan(text: ' · ${typeMixLine(d.questions)}'),
            ],
          ),
        ),
        AssignStep.questions,
      ),
      (l.rows.marks, l.editRow.marks, Text('${d.totalMarks}', style: mono), AssignStep.questions),
      (l.rows.title, l.editRow.title, Text(d.title.trim()), AssignStep.settings),
      (l.rows.kind, l.editRow.kind, Text(kindLabel(d.kind)), AssignStep.settings),
      if (d.instructions.trim().isNotEmpty)
        (l.rows.instructions, l.editRow.instructions, Text(d.instructions.trim(), maxLines: 3, overflow: TextOverflow.ellipsis), AssignStep.settings),
      (l.rows.due, l.editRow.due, due == null ? Text(l.noDue) : Text(dueLine(due)), AssignStep.settings),
      (l.rows.options, l.editRow.options, Text(optionsLine(d)), AssignStep.settings),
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

  Widget _row(BuildContext context, (String, String, Widget, AssignStep) row, bool stacked) {
    final tk = context.tk;
    final (label, editLabel, value, step) = row;
    final edit = Semantics(
      label: editLabel,
      button: true,
      excludeSemantics: true,
      onTap: () => onEdit(step),
      child: TkLink(label: context.t.assignments.review.edit, fontSize: 13, onPressed: () => onEdit(step)),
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

/// Folio reads the assignment through before it goes out. The Folio service isn't connected
/// yet, so asking shows Folio waiting and the honest not-connected line; nothing is made up.
class _FolioCheck extends StatefulWidget {
  const _FolioCheck();

  @override
  State<_FolioCheck> createState() => _FolioCheckState();
}

class _FolioCheckState extends State<_FolioCheck> {
  bool _asked = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.assignments.folio;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: tk.folioSoft, borderRadius: BorderRadius.circular(16)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FolioMascot(state: _asked ? MascotState.waiting : MascotState.ready, size: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.title,
                  style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.folioInk),
                ),
                const SizedBox(height: 2),
                Text(
                  l.body,
                  style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
                ),
                const SizedBox(height: 10),
                AnimatedSize(
                  duration: sizeDuration(context, TkMotion.field),
                  curve: TkMotion.easeOut,
                  alignment: Alignment.topLeft,
                  child: _asked
                      ? const FolioNotConnected(compact: true)
                      : TkButton(label: l.ask, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: () => setState(() => _asked = true)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The calm student side: soft tints, "Due Thursday", no Folio.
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
    final l = context.t.assignments.preview;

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
      label: l.title,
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
            TkOverline(l.title),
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
                  Text('${questionCount(d.questionCount)} · ${marksText(d.totalMarks)}', style: small),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      if (due != null) _CalmPill(label: '${studentDue(due, now)}, ${timeLabel(due)}', icon: LucideIcons.calendar, tone: TkTone.cobalt),
                      _CalmPill(label: kindLabel(d.kind), icon: kindIcon(d.kind)),
                      _CalmPill(label: l.notStarted),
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
                  if (d.doodleHints) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        children: [
                          SvgPicture.asset(TkMascots.doodle(DoodleMood.hello, evening: evening), width: 30, height: 30, excludeFromSemantics: true),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(l.hint, style: TkType.sans(fontSize: 13, color: tk.marigoldInk)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (q != null) ...[const SizedBox(height: 12), card(_FirstQuestion(question: q, count: d.questionCount))],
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

/// Question 1 as the student reads it: body-lg (17/28), then what they answer with: options,
/// blanks in the sentence, a choice per List I row, items to put in order, or a box. A group
/// shows its stimulus, then part (a).
class _FirstQuestion extends StatelessWidget {
  const _FirstQuestion({required this.question, required this.count});

  final PickedQuestion question;
  final int count;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.assignments.preview;
    final q = question;
    final group = q.isGroup ? q.source : null;
    final part = group == null ? q.source : group.children.firstOrNull;
    final type = q.type.questionType ?? part?.questionType ?? QuestionType.subjective;
    final body = TkType.sans(fontSize: 17, color: tk.ink).copyWith(height: 28 / 17);
    final rawText = part?.text ?? q.text;
    final heading = group == null ? '' : group.title.trim();
    final stimulus = group == null ? '' : group.stimulus.trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l.questionOf(count: count),
          style: TkType.sans(fontSize: 13, color: tk.inkMuted),
        ),
        const SizedBox(height: 8),
        if (group != null) ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusMd)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (heading.isNotEmpty)
                  Text(
                    heading,
                    style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
                  ),
                if (stimulus.isNotEmpty)
                  Text(
                    stimulus,
                    style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 22 / 15),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          if (part != null)
            Text(
              l.partA,
              style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.inkMuted),
            ),
          const SizedBox(height: 2),
        ],
        if (group == null || part != null)
          if (type == QuestionType.fillBlank) _BlankText(text: rawText, style: body) else Text(plainText(rawText), style: body),
        const SizedBox(height: 12),
        if (group == null || part != null) _AnswerArea(type: type, part: part, fallbackOptions: q.options),
      ],
    );
  }
}

/// A fill-in-the-blanks sentence with a short box where each blank goes.
class _BlankText extends StatelessWidget {
  const _BlankText({required this.text, required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final pieces = text.split(RegExp(r'\{\{\s*\d+\s*\}\}'));
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          for (var i = 0; i < pieces.length; i++) ...[
            TextSpan(text: pieces[i]),
            if (i < pieces.length - 1)
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Container(
                  width: 84,
                  height: 26,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: tk.paperSunk,
                    borderRadius: BorderRadius.circular(TkSize.radiusSm),
                    border: Border.all(color: tk.rule),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _AnswerArea extends StatelessWidget {
  const _AnswerArea({required this.type, required this.part, required this.fallbackOptions});

  final QuestionType type;
  final QuestionSummary? part;
  final List<String> fallbackOptions;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.assignments.preview;
    final p = part;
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
    Widget row(Widget leading, String text, {Widget? trailing}) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(TkSize.radiusMd),
          border: Border.all(color: tk.rule),
        ),
        child: Row(
          children: [
            leading,
            const SizedBox(width: 10),
            Expanded(
              child: Text(text, style: TkType.sans(fontSize: 15, color: tk.ink)),
            ),
            ?trailing,
          ],
        ),
      ),
    );

    switch (type) {
      case QuestionType.mcq:
      case QuestionType.msq:
        final multi = type == QuestionType.msq;
        final options = (p?.options ?? fallbackOptions).take(4);
        return Column(
          children: [
            for (final o in options)
              row(
                Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    shape: multi ? BoxShape.rectangle : BoxShape.circle,
                    borderRadius: multi ? BorderRadius.circular(5) : null,
                    border: Border.all(color: tk.ruleStrong, width: 1.5),
                  ),
                ),
                o,
              ),
          ],
        );
      case QuestionType.nat:
        return answerBox(l.typeAnswer, mono: true);
      case QuestionType.subjective:
        return answerBox(l.writeAnswer, height: 72);
      case QuestionType.fillBlank:
        return const SizedBox.shrink();
      case QuestionType.match:
        final left = p?.left ?? const <String>[];
        return Column(
          children: [
            for (final (i, item) in left.take(4).indexed)
              row(
                Text(
                  String.fromCharCode(65 + i),
                  style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.inkMuted),
                ),
                item,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(l.choose, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
                    Icon(LucideIcons.chevronDown, size: 16, color: tk.inkMuted),
                  ],
                ),
              ),
          ],
        );
      case QuestionType.ordering:
        // Students get the items shuffled; the preview just turns the list once.
        final items = p?.items ?? const <String>[];
        final shown = items.length < 2 ? items : [...items.skip(1), items.first];
        return Column(children: [for (final t in shown.take(5)) row(Icon(LucideIcons.gripVertical, size: 16, color: tk.inkMuted), t)]);
    }
  }
}
