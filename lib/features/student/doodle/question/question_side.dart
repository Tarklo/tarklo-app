import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../../work/answers/answer_input.dart';
import '../../work/answers/answer_logic.dart';
import '../../work/answers/working_photos.dart';
import '../../work/state/draft_saver.dart';
import '../../work/state/work_items.dart';
import '../../work/widgets/work_header.dart';
import 'doodle_question_cubit.dart';
import 'doodle_question_state.dart';
import 'question_text.dart';

/// The left side: the assignment, its question steps (done in mint, current in ink), the question
/// with its answer box and Check, and the student's working.
class QuestionSide extends StatelessWidget {
  const QuestionSide({super.key, required this.state, required this.cubit, required this.onOpen});

  final DoodleQuestionState state;
  final DoodleQuestionCubit cubit;

  /// Opens another question of the same work.
  final ValueChanged<int> onOpen;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final d = state.detail!;
    final q = state.question!;
    final index = itemIndexOf(state.items, q.id);
    final item = index < 0 ? null : state.items[index];
    final f = context.t.student.doodle.question.side;
    final named = doodleTeacherName(d);
    final teacher = named ?? f.yourTeacher;
    final narrow = MediaQuery.sizeOf(context).width < 760;

    final steps = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (var i = 0; i < state.items.length; i++)
          _StepTile(number: i + 1, done: state.items[i].answered(state.responses), current: i == index, onTap: () => onOpen(state.items[i].first.id)),
      ],
    );

    final header = Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TkIconButton(
          icon: LucideIcons.arrowLeft,
          label: f.back,
          onPressed: () => context.go(index < 0 ? '/student/assignments/${d.id}' : '/student/assignments/${d.id}?step=q${index + 1}'),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                d.title,
                style: TkType.display(fontSize: narrow ? 24 : 30, color: tk.ink).copyWith(height: 1.1),
              ),
              const SizedBox(height: 2),
              Text(
                [subjectOf(d), teacher, if (d.submission == null) tkDue(d.dueAt) else context.t.student.doodle.format.handedIn].join(' · '),
                style: TkType.sans(fontSize: 14, color: tk.inkMuted),
              ),
            ],
          ),
        ),
        if (!narrow) ...[const SizedBox(width: 12), steps],
      ],
    );

    final response = state.responses[q.id];
    final answeredNow = isAnswered(q, response);
    final card = WorkBox(
      padding: const EdgeInsets.fromLTRB(26, 24, 26, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Q${index + 1}${q.part} · ${tkMarksLabel(q.points)}', // i18n-ignore
            style: TkType.mono(fontSize: 13, fontWeight: FontWeight.w600, color: tk.inkMuted),
          ),
          if (item != null && item.isGroup && q.stimulus.trim().isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(16)),
              child: Text(q.stimulus, style: TkType.sans(fontSize: 16, color: tk.ink).copyWith(height: 1.5)),
            ),
          if (!AnswerInputView.drawsQuestionText(q))
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 18),
              child: Text(q.text, style: TkType.sans(fontSize: 20, color: tk.ink).copyWith(height: 1.5)),
            )
          else
            const SizedBox(height: 10),
          AnswerInputView(question: q, response: response, readOnly: state.readOnly, onChanged: cubit.answer, onSubmitted: cubit.check),
          const SizedBox(height: 16),
          if (state.readOnly)
            Text(
              named == null ? f.readOnlyYours : f.readOnly(teacher: named),
              style: TkType.sans(fontSize: 14, color: tk.inkMuted),
            )
          else
            Wrap(
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                TkButton(label: f.check, onPressed: answeredNow ? cubit.check : null),
                AnimatedSwitcher(
                  duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                  child: state.checked
                      ? Row(
                          key: const ValueKey('checked'),
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(LucideIcons.cloudCheck, size: 16, color: tk.mintInk),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(f.saved, style: TkType.sans(fontSize: 14, color: tk.ink)),
                            ),
                          ],
                        )
                      : state.save == SaveStatus.failed
                      ? Text(
                          f.saveFailed,
                          key: const ValueKey('failed'),
                          style: TkType.sans(fontSize: 14, color: tk.danger),
                        )
                      : SaveIndicator(key: const ValueKey('save'), status: state.save, anySaved: false),
                ),
              ],
            ),
        ],
      ),
    );

    final working = WorkBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            f.working,
            style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
          ),
          const SizedBox(height: 2),
          Text(
            q.working.policy == WorkingMode.required
                ? (named == null ? f.workingAskedYours : f.workingAsked(teacher: named))
                : (named == null ? f.workingOptionalYours : f.workingOptional(teacher: named)),
            style: TkType.sans(fontSize: 13, color: tk.inkMuted),
          ),
          const SizedBox(height: 12),
          WorkingPhotos(
            policy: q.working.policy == WorkingMode.none ? const WorkingPolicy(policy: WorkingMode.optional) : q.working,
            attachments: attachmentsOf(response),
            uploads: state.uploads,
            teacher: teacher,
            readOnly: state.readOnly,
            busy: state.photoBusy,
            error: state.photoError,
            onAdd: (name, bytes) => cubit.addPhoto(bytes: bytes, name: name),
            onRemove: cubit.removePhoto,
          ),
          if (state.readOnly && attachmentsOf(response).isEmpty) Text(f.noPhoto, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        if (narrow) ...[const SizedBox(height: 12), steps],
        const SizedBox(height: 16),
        TkEntrance(index: 1, child: card),
        const SizedBox(height: 16),
        TkEntrance(index: 2, child: working),
      ],
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({required this.number, required this.done, required this.current, required this.onTap});

  final int number;
  final bool done;
  final bool current;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final f = context.t.student.doodle.question.side;
    final (Color bg, Color fg, Color border) = current
        ? (tk.ink, tk.paper, tk.ink)
        : done
        ? (tk.mintSoft, tk.mintInk, tk.ruleStrong.clear)
        : (tk.paperRaised, tk.ink, tk.ruleStrong);
    return Semantics(
      selected: current,
      child: TkPressable(
        onTap: current ? null : onTap,
        semanticLabel: f.step(number: number) + (done ? f.stepDone : '') + (current ? f.stepCurrent : ''),
        focusRadius: 12,
        pressScale: .95,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          width: 38,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: s.hovered && !current && !done ? tk.paperSunk : bg,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: border, width: 1.5),
          ),
          child: Text(
            '$number',
            style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: fg),
          ),
        ),
      ),
    );
  }
}
