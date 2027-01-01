import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../api/api.dart';
import '../../../../i18n/app_locale.dart';
import '../../../../ui/ui.dart';
import '../state/today_copy.dart';
import '../state/today_text.dart';
import '../../progress/progress_logic.dart';
import 'today_parts.dart';

/// The next three pieces of homework. In-progress work shows how far along it is; the first one
/// carries the page's one cobalt button.
class HomeworkSection extends StatelessWidget {
  const HomeworkSection({super.key, required this.homework, this.resume});

  final List<StudentAssignment> homework;
  final ResumePoint? resume;

  @override
  Widget build(BuildContext context) {
    final l = context.t.student.today.homework;
    return TodayBox(
      title: l.title,
      linkLabel: l.all,
      linkTo: '/student/homework',
      child: homework.isEmpty
          ? TodayEmpty(text: l.empty)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [for (var i = 0; i < homework.length; i++) _HomeworkRow(item: homework[i], first: i == 0, resume: i == 0 ? resume : null)],
            ),
    );
  }
}

class _HomeworkRow extends StatelessWidget {
  const _HomeworkRow({required this.item, required this.first, this.resume});

  final StudentAssignment item;
  final bool first;
  final ResumePoint? resume;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.today.homework;
    final doing = item.status == StudentAssignmentStatus.inProgress;
    final TodayAction action = first ? primaryActionFor(item, resume) : (label: doing ? l.continueWork : l.start, location: '/student/assignments/${item.id}');
    final button = TkButton(
      label: action.label,
      trailingIcon: first ? LucideIcons.arrowRight : null,
      variant: first ? TkButtonVariant.primary : TkButtonVariant.outline,
      size: first ? TkButtonSize.md : TkButtonSize.sm,
      onPressed: () => context.go(action.location),
    );
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title,
          style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
        ),
        const SizedBox(height: 2),
        Text(homeworkMeta(item), style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
        if (doing) ...[
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 300),
            child: TkMeter(value: item.questionCount == 0 ? 0 : item.answered / item.questionCount, color: tk.mint),
          ),
        ],
      ],
    );
    return Container(
      padding: EdgeInsets.only(top: first ? 2 : 13, bottom: 13),
      decoration: BoxDecoration(
        border: first ? null : Border(top: BorderSide(color: tk.rule)),
      ),
      child: LayoutBuilder(
        builder: (context, c) {
          final badge = SubjectBadge(classId: item.classId, subject: classLabel(item.classSubject, item.className), size: 46);
          if (c.maxWidth < 460) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    badge,
                    const SizedBox(width: 14),
                    Expanded(child: text),
                  ],
                ),
                const SizedBox(height: 12),
                Padding(padding: const EdgeInsets.only(left: 60), child: button),
              ],
            );
          }
          return Row(
            children: [
              badge,
              const SizedBox(width: 14),
              Expanded(child: text),
              const SizedBox(width: 14),
              button,
            ],
          );
        },
      ),
    );
  }
}

/// The latest marked work from the last week: the score ring and the teacher's note.
class JustMarkedSection extends StatelessWidget {
  const JustMarkedSection({super.key, required this.item});

  final StudentAssignment item;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final score = item.score;
    final ratio = score == null || item.points == 0 ? 0.0 : score / item.points;
    final l = context.t.student.today.marked;
    final teacher = item.teacherName.isEmpty ? l.yourTeacher : item.teacherName;
    final note = item.note.trim();
    final ring = TkProgressRing(
      value: ratio,
      size: 76,
      stroke: 8,
      color: score == null ? tk.mint : scoreColor(tk, ratio * 100),
      center: Text(
        score == null ? '–' : '${tkMarks(score)}/${item.points}',
        style: TkType.mono(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
      ),
    );
    final words = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title,
          style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
        ),
        const SizedBox(height: 4),
        Text.rich(
          note.isEmpty
              ? TextSpan(text: l.markedIt(teacher: teacher))
              : TextSpan(
                  children: [
                    TextSpan(text: l.teacherSays(teacher: teacher)),
                    TextSpan(
                      text: '“$note”',
                      style: const TextStyle(fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
          style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
        ),
      ],
    );
    final button = TkButton(label: l.seeFeedback, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: () => context.go('/student/assignments/${item.id}'));
    return TodayBox(
      title: l.title,
      child: LayoutBuilder(
        builder: (context, c) {
          if (c.maxWidth < 460) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ring,
                    const SizedBox(width: 16),
                    Expanded(child: words),
                  ],
                ),
                const SizedBox(height: 12),
                button,
              ],
            );
          }
          return Row(
            children: [
              ring,
              const SizedBox(width: 16),
              Expanded(child: words),
              const SizedBox(width: 16),
              button,
            ],
          );
        },
      ),
    );
  }
}

/// The latest posts across the student's classes; each opens its class.
class PostsSection extends StatelessWidget {
  const PostsSection({super.key, required this.posts});

  final List<ClassPostItem> posts;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.today.posts;
    return TodayBox(
      title: l.title,
      linkLabel: l.all,
      linkTo: '/student/classes',
      child: posts.isEmpty
          ? TodayEmpty(text: l.empty, icon: LucideIcons.usersRound)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < posts.length; i++)
                  TodayRow(
                    first: i == 0,
                    label: l.open(name: posts[i].classInfo.name),
                    onTap: () => context.go('/student/classes?class=${posts[i].classInfo.id}'),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TkAvatar(initials: posts[i].post.author.initials, tone: TkTone.neutral, size: 36),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _PostText(item: posts[i], tk: tk),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }
}

class _PostText extends StatelessWidget {
  const _PostText({required this.item, required this.tk});

  final ClassPostItem item;
  final TarkloColors tk;

  @override
  Widget build(BuildContext context) {
    final post = item.post;
    final title = post.title.trim();
    final pinned = context.t.student.today.posts.pinned;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: post.author.name,
                style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              TextSpan(
                text: '  ·  ${classLabel(item.classInfo.subject, item.classInfo.name)} · ${todayAgo(post.createdAt)}',
                style: TkType.sans(fontSize: 12.5, color: tk.inkMuted),
              ),
              if (post.pinned)
                TextSpan(
                  text: ' · $pinned',
                  style: TkType.sans(fontSize: 12.5, color: tk.inkMuted),
                ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        if (title.isNotEmpty)
          Text(
            title,
            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
          ),
        Text(
          post.body,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
        ),
        if (post.attachmentName.isNotEmpty) ...[
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(LucideIcons.paperclip, size: 14, color: tk.inkMuted),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  post.attachmentName,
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
