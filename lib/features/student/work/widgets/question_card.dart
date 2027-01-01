import 'dart:typed_data';

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../answers/answer_input.dart';
import '../answers/answer_logic.dart';
import '../answers/working_photos.dart';
import '../state/work_items.dart';
import '../state/work_text.dart';
import '../state/work_state.dart';
import 'work_header.dart';

/// Callbacks the question card needs from the page.
class AnswerActions {
  const AnswerActions({required this.answer, required this.addPhoto, required this.removePhoto});

  final void Function(int questionId, Json response) answer;
  final void Function(int questionId, String name, Uint8List bytes) addPhoto;
  final void Function(int questionId, int uploadId) removePhoto;
}

/// One step of the attempt: the question (or a group's stimulus and parts), its answer boxes,
/// working photos, Doodle's hint link when the teacher allows it, and Previous / Flag / Next.
class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.item,
    required this.state,
    required this.actions,
    required this.isLast,
    required this.onPrev,
    required this.onNext,
    required this.onFlag,
    this.onHint,
  });

  final WorkItem item;
  final WorkState state;
  final AnswerActions actions;
  final bool isLast;
  final VoidCallback? onPrev;
  final VoidCallback onNext;
  final VoidCallback onFlag;

  /// Opens the question with Doodle; null when Doodle is off for this work.
  final ValueChanged<int>? onHint;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final flagged = item.flagged(state.flags);
    final teacher = teacherOf(state.detail!, capital: true);
    final narrow = MediaQuery.sizeOf(context).width < 600;
    return Container(
      key: ValueKey('item-${item.number}'),
      constraints: BoxConstraints(minHeight: narrow ? 0 : 520),
      padding: EdgeInsets.symmetric(horizontal: narrow ? 18 : 26, vertical: narrow ? 18 : 24),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                'Q${item.number}',
                style: TkType.mono(fontSize: 13, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text('· ${item.typeLabel}', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
              ),
              const Spacer(),
              Text(marksText(item.points), style: TkType.mono(fontSize: 13, color: tk.ink)),
            ],
          ),
          if (item.isGroup) ..._group(context, teacher) else ..._single(context, item.first, teacher),
          if (onHint != null) ...[
            const SizedBox(height: 18),
            Align(
              alignment: Alignment.centerLeft,
              child: DoodleChip(label: context.t.student.work.question.hint, onTap: () => onHint!(item.first.id)),
            ),
          ],
          const SizedBox(height: 20),
          _Footer(item: item, isLast: isLast, flagged: flagged, onPrev: onPrev, onNext: onNext, onFlag: onFlag),
        ],
      ),
    );
  }

  List<Widget> _single(BuildContext context, StudentQuestion q, String teacher) {
    final tk = context.tk;
    return [
      if (!AnswerInputView.drawsQuestionText(q))
        Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 18),
          child: Text(
            q.text,
            style: TkType.sans(fontSize: 19, color: tk.ink).copyWith(height: 29 / 19),
          ),
        )
      else
        const SizedBox(height: 12),
      AnswerInputView(question: q, response: state.responses[q.id], onChanged: (r) => actions.answer(q.id, r)),
      ..._working(q, teacher),
    ];
  }

  List<Widget> _group(BuildContext context, String teacher) {
    final tk = context.tk;
    return [
      const SizedBox(height: 12),
      if (item.groupTitle.trim().isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            item.groupTitle,
            style: TkType.sans(fontSize: 17, fontWeight: FontWeight.w600, color: tk.ink),
          ),
        ),
      if (item.stimulus.trim().isNotEmpty)
        Container(
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(16)),
          child: Text(item.stimulus, style: TkType.sans(fontSize: 17, color: tk.ink).copyWith(height: 1.5)),
        ),
      for (var i = 0; i < item.parts.length; i++)
        Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            border: i == 0 ? null : Border(top: BorderSide(color: tk.rule)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '(${item.parts[i].part.isEmpty ? optionLetter(i) : item.parts[i].part})',
                    style: TkType.sans(fontSize: 17, fontWeight: FontWeight.w700, color: tk.ink).copyWith(height: 1.5),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: AnswerInputView.drawsQuestionText(item.parts[i])
                        ? Text(typeLabelOf(item.parts[i]), style: TkType.sans(fontSize: 15, color: tk.inkMuted).copyWith(height: 1.6))
                        : Text(item.parts[i].text, style: TkType.sans(fontSize: 17, color: tk.ink).copyWith(height: 1.5)),
                  ),
                  const SizedBox(width: 10),
                  Text(marksText(item.parts[i].points), style: TkType.mono(fontSize: 13, color: tk.inkMuted).copyWith(height: 1.9)),
                ],
              ),
              const SizedBox(height: 10),
              AnswerInputView(question: item.parts[i], response: state.responses[item.parts[i].id], compact: true, onChanged: (r) => actions.answer(item.parts[i].id, r)),
              ..._working(item.parts[i], teacher),
            ],
          ),
        ),
    ];
  }

  List<Widget> _working(StudentQuestion q, String teacher) {
    if (q.working.policy == WorkingMode.none) return const [];
    return [
      const SizedBox(height: 14),
      WorkingPhotos(
        policy: q.working,
        attachments: attachmentsOf(state.responses[q.id]),
        uploads: state.uploads,
        teacher: teacher,
        busy: state.photoBusy.contains(q.id),
        error: state.photoErrors[q.id],
        onAdd: (name, bytes) => actions.addPhoto(q.id, name, bytes),
        onRemove: (id) => actions.removePhoto(q.id, id),
      ),
    ];
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.item, required this.isLast, required this.flagged, required this.onPrev, required this.onNext, required this.onFlag});

  final WorkItem item;
  final bool isLast;
  final bool flagged;
  final VoidCallback? onPrev;
  final VoidCallback onNext;
  final VoidCallback onFlag;

  @override
  Widget build(BuildContext context) {
    final l = context.t.student.work;
    final prev = TkButton(label: l.question.previous, icon: LucideIcons.arrowLeft, variant: TkButtonVariant.outline, onPressed: onPrev);
    final flag = _FlagButton(flagged: flagged, onTap: onFlag);
    final next = TkButton(label: isLast ? l.attempt.reviewSubmit : l.question.next, trailingIcon: LucideIcons.arrowRight, onPressed: onNext);
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 520) {
          return Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.spaceBetween, children: [prev, flag, next]);
        }
        return Row(
          children: [
            prev,
            const SizedBox(width: 10),
            Flexible(child: flag),
            const Spacer(),
            next,
          ],
        );
      },
    );
  }
}

class _FlagButton extends StatelessWidget {
  const _FlagButton({required this.flagged, required this.onTap});

  final bool flagged;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.question;
    return Semantics(
      toggled: flagged,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: flagged ? l.flagOff : l.flag,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          height: 42,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: flagged ? tk.paperSunk : (s.hovered ? tk.paperSunk : tk.paperRaised),
            borderRadius: BorderRadius.circular(TkSize.radiusPill),
            border: Border.all(color: flagged ? tk.ink : tk.ruleStrong, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.flag, size: 18, color: tk.ink),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  flagged ? l.flagged : l.flag,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
