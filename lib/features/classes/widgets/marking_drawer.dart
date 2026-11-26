import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignments_cubit.dart';
import '../state/classes_cubit.dart';
import '../state/load_status.dart';
import '../state/marking_cubit.dart';
import '../state/marks_cubit.dart';
import 'common.dart';
import 'marking_answer_card.dart';

/// Opens "Mark with Zuro" for [assignment]. When marks were saved, refreshes the class's counts,
/// the assignment and the marks grid, and returns how many marks were saved.
Future<int> openMarkingDrawer(BuildContext context, {required AssignmentSummary assignment, required int classId}) async {
  final assignments = context.read<AssignmentsCubit>();
  final marks = context.read<MarksCubit>();
  final classes = context.read<ClassesCubit>();
  final cubit = MarkingCubit(assignmentId: assignment.id, api: context.read<TarkloApi>())..load();
  await showTkDrawer<void>(
    context,
    width: 600,
    builder: (_) => BlocProvider.value(
      value: cubit,
      child: MarkingDrawer(title: assignment.title),
    ),
  );
  final saved = cubit.state.savedCount;
  await cubit.close();
  if (saved > 0) {
    if (!assignments.isClosed) assignments.refreshAfterMarking(assignment.id);
    if (!marks.isClosed) marks.load(silent: true);
    if (!classes.isClosed) classes.refreshClass(classId);
  }
  return saved;
}

class MarkingDrawer extends StatelessWidget {
  const MarkingDrawer({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final state = context.watch<MarkingCubit>().state;
    final cubit = context.read<MarkingCubit>();
    final loaded = state.status == LoadStatus.loaded;
    final subtitle = loaded && state.writtenTotal > 0 ? '$title · ${tkCount(state.writtenPending, 'written answer', 'written answers')} to mark' : title;
    final Widget body = switch (state.status) {
      LoadStatus.loading => const TkLoading(label: 'Loading the answers…'),
      LoadStatus.error => TkErrorState(message: state.error ?? '', onRetry: cubit.load),
      LoadStatus.loaded when state.questions.isEmpty || state.answers.isEmpty => const TkEmptyState(
        title: 'Nothing handed in yet',
        body: 'Answers show here as students hand in.',
        art: Icon(LucideIcons.fileText, size: 28),
      ),
      LoadStatus.loaded => _Sheet(state: state),
    };
    return TkDrawerScaffold(
      title: 'Mark with Zuro',
      subtitle: subtitle,
      leading: ZuroMascot(state: loaded ? MascotState.waiting : MascotState.processing, size: 38, disc: true),
      body: body,
      footer: Row(
        children: [
          Expanded(
            child: loaded && state.writtenTotal > 0
                ? Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${state.writtenTotal - state.writtenPending}',
                          style: TkType.mono(fontSize: 13, color: tk.ink),
                        ),
                        TextSpan(text: ' of ${state.writtenTotal} written answers marked'),
                      ],
                    ),
                    style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(width: 10),
          if (loaded && state.writtenPending == 0 && state.writtenTotal > 0)
            TkButton(label: 'Done', icon: LucideIcons.check, onPressed: () => Navigator.of(context).maybePop())
          else
            TkButton(label: 'Review later', variant: TkButtonVariant.outline, onPressed: () => Navigator.of(context).maybePop()),
        ],
      ),
    );
  }
}

class _Sheet extends StatelessWidget {
  const _Sheet({required this.state});

  final MarkingState state;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cubit = context.read<MarkingCubit>();
    final q = state.selected;
    final answers = state.selectedAnswers;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (var i = 0; i < state.questions.length; i++)
              _QuestionChip(index: i, question: state.questions[i], selected: state.questions[i].questionId == state.selectedQuestionId, onTap: cubit.selectQuestion),
          ],
        ),
        const SizedBox(height: 16),
        if (q != null)
          PanelSwitcher(
            rise: 8,
            child: Column(
              key: ValueKey(q.questionId),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _QuestionCard(question: q, number: state.questions.indexOf(q) + 1),
                const SizedBox(height: 14),
                if (q.type == QuestionType.subjective) ...[
                  const ZuroNotConnected(compact: true),
                  const SizedBox(height: 12),
                  Text(
                    q.criteria.isEmpty
                        ? 'Set each mark with the stepper, add a line of feedback, then save.'
                        : 'Tick the marking points each answer meets. The mark follows the ticks until you change it with the stepper.',
                    style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                  ),
                  const SizedBox(height: 12),
                ] else ...[
                  Row(
                    children: [
                      Icon(LucideIcons.check, size: 16, color: tk.mintInk),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text('${q.type.label} answers are marked automatically when students hand in.', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
                if (answers.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      'No answers to this question yet.',
                      textAlign: TextAlign.center,
                      style: TkType.sans(fontSize: 14, color: tk.inkMuted),
                    ),
                  ),
                for (var i = 0; i < answers.length; i++)
                  StaggerRise(
                    key: ValueKey(answers[i].answerId),
                    index: i,
                    stepMs: 50,
                    child: q.type == QuestionType.subjective ? MarkingAnswerCard(question: q, answer: answers[i]) : AutoMarkedCard(question: q, answer: answers[i]),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _QuestionChip extends StatelessWidget {
  const _QuestionChip({required this.index, required this.question, required this.selected, required this.onTap});

  final int index;
  final MarkingQuestion question;
  final bool selected;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final q = question;
    final Widget trailing = q.pending > 0
        ? Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            decoration: BoxDecoration(color: tk.coralSoft, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
            child: Text(
              '${q.pending}',
              style: TkType.mono(fontSize: 11, fontWeight: FontWeight.w700, color: tk.coralInk),
            ),
          )
        : Icon(LucideIcons.check, size: 14, color: tk.mintInk);
    return Tooltip(
      message: '${q.type.label} · ${q.pending > 0 ? '${q.pending} of ${q.total} to mark' : 'all marked'}',
      waitDuration: const Duration(milliseconds: 500),
      child: TkChoiceChip(label: 'Q${index + 1}', icon: TkQuestionTypes.icon(q.type.wire), selected: selected, onTap: () => onTap(q.questionId), trailing: trailing),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({required this.question, required this.number});

  final MarkingQuestion question;
  final int number;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final q = question;
    final muted = TkType.sans(fontSize: 14, color: tk.inkMuted).copyWith(height: 22 / 14);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TkOverline('Q$number · ${q.type.label} question · ${tkMarksLabel(q.points)}'),
          const SizedBox(height: 4),
          Text(
            q.text,
            style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 22 / 14),
          ),
          if (q.criteria.isNotEmpty) ...[
            const SizedBox(height: 10),
            const TkOverline('Marking points'),
            const SizedBox(height: 4),
            for (var i = 0; i < q.criteria.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 22, child: Text('${i + 1}.', style: muted)),
                    Expanded(child: Text(q.criteria[i], style: muted)),
                  ],
                ),
              ),
          ],
          if (q.idealAnswer != null && q.idealAnswer!.trim().isNotEmpty) ...[
            const SizedBox(height: 10),
            const TkOverline('Model answer'),
            const SizedBox(height: 4),
            Text(q.idealAnswer!, style: muted),
          ],
        ],
      ),
    );
  }
}
