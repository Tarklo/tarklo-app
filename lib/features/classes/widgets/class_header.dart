import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_logic.dart';

/// The chosen class: name and subject, counts, join code, tags and teachers; class options,
/// Invite students and New assignment; then the tabs.
class ClassHeader extends StatelessWidget {
  const ClassHeader({
    super.key,
    required this.klass,
    required this.tab,
    required this.onTab,
    required this.onInvite,
    required this.onNewAssignment,
    required this.onEdit,
    required this.onArchive,
    required this.onDelete,
  });

  final ClassSummary klass;
  final ClassTab tab;
  final ValueChanged<ClassTab> onTab;
  final VoidCallback onInvite;
  final VoidCallback onNewAssignment;
  final VoidCallback onEdit;
  final VoidCallback onArchive;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final s = context.t.classes.header;
    return LayoutBuilder(
      builder: (context, c) {
        final narrow = c.maxWidth < 760;
        final title = _TitleBlock(klass: klass);
        final actions = Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TkMenu(
              width: 220,
              items: [
                TkMenuItem(label: s.edit, icon: LucideIcons.penLine, onTap: onEdit),
                TkMenuItem(label: s.archive, icon: LucideIcons.archive, onTap: onArchive),
                if (klass.isOwner) ...[const TkMenuItem.divider(), TkMenuItem(label: s.delete, icon: LucideIcons.trash2, danger: true, onTap: onDelete)],
              ],
              builder: (context, open, isOpen) => TkIconButton(icon: LucideIcons.ellipsis, label: s.options, active: isOpen, onPressed: open),
            ),
            TkButton(label: s.invite, icon: LucideIcons.userPlus, variant: TkButtonVariant.outline, onPressed: onInvite),
            TkButton(label: s.newAssignment, icon: LucideIcons.plus, onPressed: onNewAssignment),
          ],
        );
        final tabs = TkTabs<ClassTab>(
          selected: tab,
          onChanged: onTab,
          tabs: [
            TkTab(value: ClassTab.stream, label: s.tabs.stream, icon: LucideIcons.messagesSquare),
            TkTab(value: ClassTab.assignments, label: s.tabs.assignments, icon: LucideIcons.clipboardList, count: klass.toMarkCount),
            TkTab(value: ClassTab.students, label: s.tabs.students, icon: LucideIcons.users),
            TkTab(value: ClassTab.attendance, label: s.tabs.attendance, icon: LucideIcons.calendarCheck),
            TkTab(value: ClassTab.marks, label: s.tabs.marks, icon: LucideIcons.table2),
            TkTab(value: ClassTab.materials, label: s.tabs.materials, icon: LucideIcons.paperclip),
          ],
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (narrow) ...[
              title,
              const SizedBox(height: 14),
              actions,
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: title),
                  const SizedBox(width: 20),
                  actions,
                ],
              ),
            const SizedBox(height: 20),
            SingleChildScrollView(scrollDirection: Axis.horizontal, clipBehavior: Clip.none, child: tabs),
            const SizedBox(height: 20),
          ],
        );
      },
    );
  }
}

class _TitleBlock extends StatelessWidget {
  const _TitleBlock({required this.klass});

  final ClassSummary klass;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final k = klass;
    final muted = TkType.sans(fontSize: 14, color: tk.inkMuted);
    final mono = TkType.mono(fontSize: 14, color: tk.ink);
    final s = context.t.classes.header;
    final teachers = [(k.teacher, s.owner), for (final c in k.coTeachers) (c.user, c.label.isEmpty ? s.coTeacher : c.label)];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(k.subject.isEmpty ? k.name : '${k.name} · ${k.subject}', style: TkType.display(fontSize: 34, color: tk.ink).copyWith(height: 1.1)),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '${k.studentCount}', style: mono),
                  TextSpan(text: ' ${context.t.classes.page.studentWord(n: k.studentCount)}'),
                ],
              ),
              style: muted,
            ),
            if (k.joinCode.isNotEmpty)
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: '·  ${s.joinCode} '),
                    TextSpan(text: k.joinCode, style: mono),
                  ],
                ),
                style: muted,
              ),
            for (final t in k.tags) TkTag(t),
          ],
        ),
        if (k.coTeachers.isNotEmpty) ...[
          const SizedBox(height: 10),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TkFaceStack(people: [for (final (u, _) in teachers) (initials: u.initials, seed: u.id, name: u.name)], size: 24),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  s.taughtBy(names: teachers.map((t) => '${t.$1.name} (${t.$2})').join(', ')),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
