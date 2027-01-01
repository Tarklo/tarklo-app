import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/answer_logic.dart';
import '../state/assignments_cubit.dart';
import '../state/classes_cubit.dart';
import '../state/classes_text.dart';
import '../state/load_status.dart';
import '../state/marking_cubit.dart';
import '../state/marks_cubit.dart';
import 'answer_parts.dart';
import 'common.dart';
import 'marking_answer_card.dart';

/// Opens "Mark with Folio" for [assignment]. When marks were saved, refreshes the class's counts,
/// the assignment and the marks grid, and returns how many marks were saved.
Future<int> openMarkingDrawer(BuildContext context, {required AssignmentSummary assignment, required int classId}) async {
  final assignments = context.read<AssignmentsCubit>();
  final marks = context.read<MarksCubit>();
  final classes = context.read<ClassesCubit>();
  final api = context.read<TarkloApi>();
  final cubit = MarkingCubit(assignmentId: assignment.id, api: api)..load();
  await showTkDrawer<void>(
    context,
    width: 600,
    builder: (_) => RepositoryProvider.value(
      value: api,
      child: BlocProvider.value(
        value: cubit,
        child: MarkingDrawer(title: assignment.title),
      ),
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
    final l = context.t.classes.marking.drawer;
    final loaded = state.status == LoadStatus.loaded;
    final subtitle = loaded && state.toMarkTotal > 0 ? l.toMarkSubtitle(n: state.toMarkPending, title: title) : title;
    final (before, after) = around((v) => l.markedOf(n: state.toMarkTotal, done: v));
    final Widget body = switch (state.status) {
      LoadStatus.loading => TkLoading(label: l.loading),
      LoadStatus.error => TkErrorState(message: state.error ?? '', onRetry: cubit.load),
      LoadStatus.loaded when state.questions.isEmpty || state.answers.isEmpty => TkEmptyState(
        title: l.noneTitle,
        body: l.noneBody,
        art: const Icon(LucideIcons.fileText, size: 28),
      ),
      LoadStatus.loaded => _Sheet(state: state),
    };
    return TkDrawerScaffold(
      title: l.title,
      subtitle: subtitle,
      leading: FolioMascot(state: loaded ? MascotState.waiting : MascotState.processing, size: 38, disc: true),
      body: body,
      footer: Row(
        children: [
          Expanded(
            child: loaded && state.toMarkTotal > 0
                ? Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: before),
                        TextSpan(
                          text: '${state.toMarkTotal - state.toMarkPending}',
                          style: TkType.mono(fontSize: 13, color: tk.ink),
                        ),
                        TextSpan(text: after),
                      ],
                    ),
                    style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(width: 10),
          if (loaded && state.toMarkPending == 0 && state.toMarkTotal > 0)
            TkButton(label: l.done, icon: LucideIcons.check, onPressed: () => Navigator.of(context).maybePop())
          else
            TkButton(label: l.reviewLater, variant: TkButtonVariant.outline, onPressed: () => Navigator.of(context).maybePop()),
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
    final l = context.t.classes.marking.drawer;
    final cubit = context.read<MarkingCubit>();
    final q = state.selected;
    final answers = state.selectedAnswers;
    final labels = state.labels;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (var i = 0; i < state.questions.length; i++)
              _QuestionChip(
                label: labels[state.questions[i].questionId] ?? 'Q${i + 1}',
                question: state.questions[i],
                selected: state.questions[i].questionId == state.selectedQuestionId,
                onTap: cubit.selectQuestion,
              ),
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
                MarkingQuestionCard(question: q, label: labels[q.questionId] ?? 'Q${state.questions.indexOf(q) + 1}'),
                const SizedBox(height: 14),
                if (q.type != QuestionType.subjective && teacherMarks(q)) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(LucideIcons.penLine, size: 15, color: tk.inkMuted),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          l.autoMarked(n: q.working.methodMarks),
                          style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ] else if (q.type == QuestionType.subjective) ...[
                  const FolioNotConnected(compact: true),
                  const SizedBox(height: 12),
                  Text(q.criteria.isEmpty ? l.subjectiveNoPoints : l.subjectivePoints, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                  const SizedBox(height: 12),
                ] else ...[
                  Row(
                    children: [
                      Icon(LucideIcons.check, size: 16, color: tk.mintInk),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          l.autoOnly(type: q.type.text),
                          style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
                if (answers.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      l.noAnswers,
                      textAlign: TextAlign.center,
                      style: TkType.sans(fontSize: 14, color: tk.inkMuted),
                    ),
                  ),
                for (var i = 0; i < answers.length; i++)
                  StaggerRise(
                    key: ValueKey(answers[i].answerId),
                    index: i,
                    stepMs: 50,
                    child: teacherMarks(q) ? MarkingAnswerCard(question: q, answer: answers[i]) : AutoMarkedCard(question: q, answer: answers[i]),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _QuestionChip extends StatelessWidget {
  const _QuestionChip({required this.label, required this.question, required this.selected, required this.onTap});

  final String label;
  final MarkingQuestion question;
  final bool selected;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.marking.drawer;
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
      message: q.pending > 0 ? l.chipPending(type: q.type.text, pending: q.pending, total: q.total) : l.chipDone(type: q.type.text),
      waitDuration: const Duration(milliseconds: 500),
      child: TkChoiceChip(label: label, icon: TkQuestionTypes.icon(q.type.wire), selected: selected, onTap: () => onTap(q.questionId), trailing: trailing),
    );
  }
}

/// The question being marked: its group's stimulus, the text, the marking points or key, the model
/// answer and what working it asks for.
class MarkingQuestionCard extends StatelessWidget {
  const MarkingQuestionCard({super.key, required this.question, required this.label});

  final MarkingQuestion question;
  final String label;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.marking.drawer;
    final q = question;
    final muted = TkType.sans(fontSize: 14, color: tk.inkMuted).copyWith(height: 22 / 14);
    final text = q.type == QuestionType.fillBlank ? q.text.replaceAllMapped(RegExp(r'\{\{\s*(\d+)\s*\}\}'), (m) => '____ (${m.group(1)})') : q.text;
    final working = q.working;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GroupContext(question: q),
          TkOverline('$label · ${q.preset != Preset.none ? q.preset.text : q.type.text} · ${classesMarks(q.points)}'),
          const SizedBox(height: 4),
          Text(
            text,
            style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 22 / 14),
          ),
          if (working.asksForWorking) ...[
            const SizedBox(height: 6),
            Text(
              [
                working.policy == WorkingMode.required ? l.workingRequired : l.workingOptional,
                if (working.methodMarks > 0) context.t.classes.counts.methodMark(n: working.methodMarks),
              ].join(' · '),
              style: TkType.sans(fontSize: 13, color: tk.inkMuted),
            ),
          ],
          QuestionKey(question: q),
          if (q.criteria.isNotEmpty) ...[
            const SizedBox(height: 10),
            TkOverline(l.markingPoints),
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
            TkOverline(l.modelAnswer),
            const SizedBox(height: 4),
            Text(q.idealAnswer!, style: muted),
          ],
        ],
      ),
    );
  }
}
