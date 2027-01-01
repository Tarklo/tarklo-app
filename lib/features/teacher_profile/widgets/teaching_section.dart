import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/profile/state/profile_cubit.dart' show FieldSave;
import 'package:tarklo/features/student/profile/widgets/profile_parts.dart' show SaveNote;
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/teacher_profile_cubit.dart';
import '../teacher_profile_fields.dart';
import 'teacher_parts.dart';

/// Teaching: subjects, board, usual paper format, mark rounding and the late-work rule. Folio
/// uses these to pick questions, set papers and match the teacher's marking.
class TeachingSection extends StatelessWidget {
  const TeachingSection({super.key, required this.settings, required this.subjects});

  final UserSettings settings;
  final List<String> subjects;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final tp = t.teacherProfile.teaching;
    final teacher = settings.teacher;
    final boardNames = {'State board, other': tp.boardOther};

    final cells = <Widget>[
      TeacherSelect(
        field: TeacherField.board,
        label: tp.board,
        value: settings.board,
        choices: teacherBoardChoices(settings.board),
        display: (v) => boardNames[v] ?? v,
        apply: (s, v) => s.copyWith(board: v),
      ),
      TeacherSelect(
        field: TeacherField.paperFormat,
        label: tp.paperFormat,
        value: teacher.paperFormat.wire,
        choices: [for (final f in PaperFormat.values) f.wire],
        display: (v) => PaperFormat.fromWire(v) == PaperFormat.sections ? tp.formatSections : tp.formatList,
        apply: (s, v) => s.copyWith(teacher: s.teacher.copyWith(paperFormat: PaperFormat.fromWire(v))),
      ),
      TeacherSelect(
        field: TeacherField.roundMarks,
        label: tp.roundMarks,
        value: teacher.roundMarks.wire,
        choices: [for (final r in RoundMarks.values) r.wire],
        display: (v) => RoundMarks.fromWire(v) == RoundMarks.whole ? tp.roundWhole : tp.roundHalf,
        apply: (s, v) => s.copyWith(teacher: s.teacher.copyWith(roundMarks: RoundMarks.fromWire(v))),
      ),
      TeacherSelect(
        field: TeacherField.lateWork,
        label: tp.lateWork,
        value: teacher.lateWork.wire,
        choices: [for (final l in LateWork.values) l.wire],
        display: (v) => switch (LateWork.fromWire(v)) {
          LateWork.sevenDays => tp.lateSeven,
          LateWork.untilClosed => tp.lateUntil,
          LateWork.none => tp.lateNone,
        },
        apply: (s, v) => s.copyWith(teacher: s.teacher.copyWith(lateWork: LateWork.fromWire(v))),
      ),
    ];

    return SectionBox(
      title: tp.title,
      sub: tp.sub,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Subjects(subjects: subjects),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, c) {
              if (c.maxWidth < 560) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [for (final w in cells) Padding(padding: const EdgeInsets.only(bottom: 12), child: w)],
                );
              }
              return Column(
                children: [
                  for (var i = 0; i < cells.length; i += 2)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: cells[i]),
                          const SizedBox(width: 12),
                          Expanded(child: cells[i + 1]),
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

/// The subjects as removable chips, with "Add subject".
class _Subjects extends StatelessWidget {
  const _Subjects({required this.subjects});

  final List<String> subjects;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final tp = context.t.teacherProfile.teaching;
    final cubit = context.read<TeacherProfileCubit>();
    final save = context.select<TeacherProfileCubit, FieldSave>((c) => c.state.subjectsSave);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          tp.subjects,
          style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (subjects.isEmpty) Text(tp.noSubjects, style: TkType.sans(fontSize: 13.5, color: tk.inkMuted)),
            for (final (i, s) in subjects.indexed) TkRemovableChip(label: s, onRemove: () => cubit.removeSubject(i)),
            TkPressable(
              onTap: () async {
                final subject = await _askSubject(context);
                if (subject != null) cubit.addSubject(subject);
              },
              semanticLabel: tp.addSubject,
              focusRadius: 999,
              builder: (context, st) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: st.hovered ? tk.cobalt : tk.ruleStrong, width: 1.5),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.plus, size: 14, color: st.hovered ? tk.cobalt : tk.inkMuted),
                    const SizedBox(width: 6),
                    Text(tp.addSubject, style: TkType.sans(fontSize: 13.5, color: st.hovered ? tk.cobalt : tk.inkMuted)),
                  ],
                ),
              ),
            ),
          ],
        ),
        SaveNote(save: save),
      ],
    );
  }
}

/// A small dialog asking for one subject. Returns it, or null when cancelled.
Future<String?> _askSubject(BuildContext context) {
  final tk = context.tk;
  final tp = context.t.teacherProfile.teaching;
  final controller = TextEditingController();
  return showDialog<String>(
    context: context,
    barrierColor: Tk.ink.withValues(alpha: .28),
    builder: (dialogContext) {
      void submit() {
        final v = controller.text.trim();
        if (v.isNotEmpty) Navigator.of(dialogContext).pop(v);
      }

      return Dialog(
        backgroundColor: tk.paperRaised,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TkSize.radiusLg)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tp.addTitle, style: TkType.display(fontSize: 22, color: tk.ink)),
                const SizedBox(height: 8),
                Text(tp.addBody, style: TkType.sans(fontSize: 15, color: tk.inkMuted)),
                const SizedBox(height: 14),
                TkTextField(controller: controller, hint: tp.addHint, autofocus: true, textInputAction: TextInputAction.done, onSubmitted: (_) => submit()),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TkButton(label: tp.cancel, variant: TkButtonVariant.ghost, onPressed: () => Navigator.of(dialogContext).pop()),
                    const SizedBox(width: 8),
                    TkButton(label: tp.add, onPressed: submit),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
