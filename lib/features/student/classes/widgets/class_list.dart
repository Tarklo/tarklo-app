import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_logic.dart';
import 'common.dart';

/// A card per class: the subject in its pen, the teacher, and how much is to do.
class ClassList extends StatelessWidget {
  const ClassList({super.key, required this.classes, required this.assignments, required this.selectedId, required this.onSelect});

  final List<ClassSummary> classes;
  final List<StudentAssignment> assignments;
  final int? selectedId;
  final ValueChanged<ClassSummary> onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < classes.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: TkEntrance(
              index: i + 1,
              offset: 10,
              child: _ClassCard(klass: classes[i], toDo: toDoCount(assignments, classes[i].id), selected: classes[i].id == selectedId, onTap: () => onSelect(classes[i])),
            ),
          ),
      ],
    );
  }
}

class _ClassCard extends StatelessWidget {
  const _ClassCard({required this.klass, required this.toDo, required this.selected, required this.onTap});

  final ClassSummary klass;
  final int toDo;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final title = classTitle(klass.name, klass.subject);
    final teacher = teacherOf(klass);
    final l = context.t.student.classes.list;
    final (beforeCount, afterCount) = around((v) => l.toDo(n: v));
    return TkCard(
      onTap: onTap,
      selected: selected,
      radius: 18,
      padding: const EdgeInsets.all(12),
      semanticLabel: '$title, ${toDoLabel(toDo).toLowerCase()}',
      child: Row(
        children: [
          SubjectIcon(subject: klass.subject),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
                      ),
                    ),
                    if (klass.muted) ...[
                      const SizedBox(width: 6),
                      Tooltip(
                        message: l.muted,
                        child: Icon(LucideIcons.bellOff, size: 14, color: tk.inkMuted),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text.rich(
                  TextSpan(
                    children: [
                      if (teacher.isNotEmpty) TextSpan(text: '$teacher · '),
                      if (toDo > 0) ...[
                        if (beforeCount.isNotEmpty) TextSpan(text: beforeCount),
                        TextSpan(
                          text: '$toDo',
                          style: TkType.mono(fontSize: 12.5, color: tk.actionInk),
                        ),
                        if (afterCount.isNotEmpty) TextSpan(text: afterCount),
                      ] else
                        TextSpan(text: l.allDone),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.sans(fontSize: 12.5, color: tk.inkMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
