import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/answer_logic.dart';
import '../state/assignments_cubit.dart';
import '../state/classes_cubit.dart';
import '../state/load_status.dart';
import '../state/marking_cubit.dart';
import '../state/marks_cubit.dart';
import 'marking_answer_card.dart';
import 'marking_drawer.dart';

/// Opens one student's hand-in: every answer as its type reads (with the working), marking where
/// the teacher marks, and the overall note the student sees when marks are released.
Future<void> openHandInDrawer(BuildContext context, {required AssignmentDetail assignment, required AssignmentStudent student, required int classId}) async {
  final api = context.read<TarkloApi>();
  final assignments = context.read<AssignmentsCubit>();
  final marks = context.read<MarksCubit>();
  final classes = context.read<ClassesCubit>();
  final cubit = MarkingCubit(assignmentId: assignment.id, api: api)..load();
  await showTkDrawer<void>(
    context,
    width: 620,
    builder: (_) => RepositoryProvider.value(
      value: api,
      child: MultiBlocProvider(
        providers: [
          BlocProvider.value(value: cubit),
          BlocProvider.value(value: assignments),
        ],
        child: HandInDrawer(assignment: assignment, student: student),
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
}

class HandInDrawer extends StatelessWidget {
  const HandInDrawer({super.key, required this.assignment, required this.student});

  final AssignmentDetail assignment;
  final AssignmentStudent student;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<MarkingCubit>().state;
    final cubit = context.read<MarkingCubit>();
    final s = student;
    final l = context.t.classes.marking.handIn;
    final when = s.submittedAt?.toLocal();
    final subtitle = [assignment.title, if (when != null) l.handedInAt(date: tkDate(when), time: tkTime(when)), if (s.status == SubmissionStatus.late) l.late].join(' · ');
    final (before, after) = around((v) => s.released ? l.scoreReleased(score: v, points: assignment.points) : l.score(score: v, points: assignment.points));
    final Widget body = switch (state.status) {
      LoadStatus.loading => TkLoading(label: context.t.classes.marking.drawer.loading),
      LoadStatus.error => TkErrorState(message: state.error ?? '', onRetry: cubit.load),
      LoadStatus.loaded => _Answers(state: state, studentId: s.student.id, assignment: assignment, student: s),
    };
    return TkDrawerScaffold(
      title: s.student.name,
      subtitle: subtitle,
      leading: TkAvatar(initials: s.student.initials, seed: s.student.id, size: 38),
      body: body,
      footer: Row(
        children: [
          Expanded(
            child: s.score == null
                ? const SizedBox.shrink()
                : Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: before),
                        TextSpan(
                          text: tkMarks(s.score!),
                          style: TkType.mono(fontSize: 13, color: context.tk.ink),
                        ),
                        TextSpan(text: after),
                      ],
                    ),
                    style: TkType.sans(fontSize: 13, color: context.tk.inkMuted),
                  ),
          ),
          TkButton(label: l.close, variant: TkButtonVariant.outline, onPressed: () => Navigator.of(context).maybePop()),
        ],
      ),
    );
  }
}

class _Answers extends StatelessWidget {
  const _Answers({required this.state, required this.studentId, required this.assignment, required this.student});

  final MarkingState state;
  final String studentId;
  final AssignmentDetail assignment;
  final AssignmentStudent student;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.marking.handIn;
    final answers = state.answersOf(studentId);
    final labels = state.labels;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (answers.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Text(
              l.noAnswers(name: student.student.name),
              textAlign: TextAlign.center,
              style: TkType.sans(fontSize: 14, color: tk.inkMuted),
            ),
          ),
        for (final q in state.questions)
          if (answers[q.questionId] case final a?) ...[
            MarkingQuestionCard(question: q, label: labels[q.questionId] ?? 'Q${q.position}'),
            const SizedBox(height: 8),
            teacherMarks(q)
                ? MarkingAnswerCard(
                    question: q,
                    answer: a,
                    heading: Text(
                      l.theirAnswer,
                      style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.inkMuted),
                    ),
                  )
                : AutoMarkedCard(
                    question: q,
                    answer: a,
                    heading: Text(
                      l.theirAnswer,
                      style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.inkMuted),
                    ),
                  ),
            const SizedBox(height: 14),
          ],
        StudentNoteBox(assignmentId: assignment.id, student: student),
      ],
    );
  }
}

/// The teacher's overall note on this hand-in; the student sees it once marks are released.
class StudentNoteBox extends StatefulWidget {
  const StudentNoteBox({super.key, required this.assignmentId, required this.student});

  final int assignmentId;
  final AssignmentStudent student;

  @override
  State<StudentNoteBox> createState() => _StudentNoteBoxState();
}

class _StudentNoteBoxState extends State<StudentNoteBox> {
  late final _note = TextEditingController(text: context.read<AssignmentsCubit>().state.notes[widget.assignmentId]?[widget.student.student.id] ?? widget.student.note);
  bool _busy = false;
  bool _saved = false;
  String? _error;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final error = await context.read<AssignmentsCubit>().saveNote(widget.assignmentId, widget.student.student.id, _note.text);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = error;
      _saved = error == null;
    });
    if (error == null) {
      Future.delayed(const Duration(milliseconds: 1600), () {
        if (mounted) setState(() => _saved = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.marking.handIn;
    final first = widget.student.student.name.split(' ').first;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TkOverline(l.noteTitle),
          const SizedBox(height: 4),
          Text(
            widget.student.released ? l.noteReleased(name: first) : l.noteHeld(name: first),
            style: TkType.sans(fontSize: 13, color: tk.inkMuted),
          ),
          const SizedBox(height: 8),
          TkTextField(controller: _note, hint: l.noteHint, maxLines: 4, minLines: 2, dense: true, error: _error),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: TkButton(
              label: l.saveNote,
              icon: LucideIcons.stickyNote,
              variant: TkButtonVariant.outline,
              size: TkButtonSize.sm,
              busy: _busy,
              busyLabel: l.saving,
              success: _saved,
              successLabel: l.saved,
              onPressed: _save,
            ),
          ),
        ],
      ),
    );
  }
}
