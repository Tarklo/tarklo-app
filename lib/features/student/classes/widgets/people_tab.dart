import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/class_detail_cubit.dart';
import '../state/student_classes_cubit.dart' show LoadStatus;
import 'common.dart';

/// People: the teacher(s) by name, classmates by first name only, and the privacy note.
class PeopleTab extends StatelessWidget {
  const PeopleTab({super.key, required this.people, required this.meId, required this.onRetry});

  final Section<ClassPeople> people;
  final String? meId;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final p = people.data;
    return PaperBox(
      child: sectionBody(
        loading: people.status == LoadStatus.loading || people.idle,
        error: people.status == LoadStatus.error ? people.error : null,
        onRetry: onRetry,
        empty: p == null || (p.teachers.isEmpty && p.students.isEmpty),
        emptyState: const QuietEmpty(icon: LucideIcons.users, title: 'No one here yet', body: 'Your teacher and classmates show up here.'),
        loaded: () => LayoutBuilder(
          builder: (context, c) {
            final cols = (c.maxWidth / 190).floor().clamp(1, 4);
            final w = (c.maxWidth - 8 * (cols - 1)) / cols;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BoxHeading(p!.teachers.length == 1 ? 'Teacher' : 'Teachers'),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final t in p.teachers)
                      SizedBox(
                        width: w,
                        child: _Person(
                          avatar: TkAvatar(initials: t.user.initials, tone: TkTone.neutral, size: 30),
                          name: t.user.name,
                          note: t.label.isEmpty ? null : t.label,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                BoxHeading('Classmates', count: p.students.length),
                const SizedBox(height: 10),
                if (p.students.isEmpty) Text('No classmates yet.', style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final s in p.students)
                      SizedBox(
                        width: w,
                        child: _Person(
                          avatar: TkAvatar(initials: s.initials, tone: TkTone.cobalt, size: 30),
                          name: s.firstName,
                          note: s.id == meId ? '(you)' : null,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Icon(LucideIcons.lockKeyhole, size: 15, color: tk.inkMuted),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text('Classmates see your first name only. Your marks and Pilo chats are private.', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Person extends StatelessWidget {
  const _Person({required this.avatar, required this.name, this.note});

  final Widget avatar;
  final String name;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusMd)),
      child: Row(
        children: [
          avatar,
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TkType.sans(fontSize: 14, color: tk.ink),
            ),
          ),
          if (note != null) ...[
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                note!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 12, color: tk.inkMuted),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
