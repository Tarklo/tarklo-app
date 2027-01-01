import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/class_detail_cubit.dart';
import '../state/classes_logic.dart';
import '../state/classes_text.dart';
import '../state/student_classes_cubit.dart' show LoadStatus;
import 'common.dart';

/// Stream: the teacher's posts (pinned first) with attachments and class comments; coming up and
/// the timetable on the side.
class StreamTab extends StatelessWidget {
  const StreamTab({
    super.key,
    required this.klass,
    required this.posts,
    required this.commentErrors,
    required this.comingUp,
    required this.sessions,
    required this.meId,
    required this.onRetry,
    required this.onComment,
    required this.onCommentEdited,
    required this.onOpenAssignment,
    required this.onOpenAttachment,
  });

  final ClassSummary klass;
  final Section<List<Post>> posts;
  final Map<int, String> commentErrors;
  final List<StudentAssignment> comingUp;

  /// Null when the timetable couldn't be loaded.
  final List<Session>? sessions;
  final String? meId;
  final VoidCallback onRetry;
  final Future<bool> Function(int postId, String body) onComment;
  final ValueChanged<int> onCommentEdited;
  final ValueChanged<int> onOpenAssignment;
  final ValueChanged<String> onOpenAttachment;

  @override
  Widget build(BuildContext context) {
    final list = posts.data ?? const <Post>[];
    final l = context.t.student.classes.stream;
    final feed = sectionBody(
      loading: posts.status == LoadStatus.loading || posts.idle,
      error: posts.status == LoadStatus.error ? posts.error : null,
      onRetry: onRetry,
      empty: list.isEmpty,
      emptyState: PaperBox(
        child: QuietEmpty(icon: LucideIcons.messagesSquare, title: l.emptyTitle, body: l.emptyBody),
      ),
      loaded: () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < list.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TkEntrance(
                key: ValueKey(list[i].id),
                index: i,
                offset: 10,
                child: PostCard(
                  post: list[i],
                  klass: klass,
                  meId: meId,
                  error: commentErrors[list[i].id],
                  onComment: (body) => onComment(list[i].id, body),
                  onEdited: () => onCommentEdited(list[i].id),
                  onOpenAssignment: onOpenAssignment,
                  onOpenAttachment: onOpenAttachment,
                ),
              ),
            ),
        ],
      ),
    );
    final side = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ComingUp(items: comingUp, onOpen: onOpenAssignment),
        const SizedBox(height: 12),
        _Timetable(rows: sessions == null ? null : timetableFor(sessions!, klass.id)),
      ],
    );
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 720) {
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [feed, const SizedBox(height: 6), side]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: feed),
            const SizedBox(width: 16),
            SizedBox(width: 260, child: side),
          ],
        );
      },
    );
  }
}

/// One teacher post: who and when, pinned, the text, its attachment or homework, the class
/// comments and a box to add one.
class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.post,
    required this.klass,
    required this.meId,
    required this.error,
    required this.onComment,
    required this.onEdited,
    required this.onOpenAssignment,
    required this.onOpenAttachment,
  });

  final Post post;
  final ClassSummary klass;
  final String? meId;
  final String? error;
  final Future<bool> Function(String body) onComment;
  final VoidCallback onEdited;
  final ValueChanged<int> onOpenAssignment;
  final ValueChanged<String> onOpenAttachment;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  final _text = TextEditingController();
  final _focus = FocusNode();

  @override
  void dispose() {
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final body = _text.text.trim();
    if (body.isEmpty) {
      _focus.requestFocus();
      return;
    }
    _text.clear();
    final ok = await widget.onComment(body);
    if (!mounted) return;
    if (ok) {
      TkToast.show(context, context.t.student.classes.toasts.commentPosted);
    } else if (_text.text.isEmpty) {
      // Give the words back so nothing is lost.
      _text.text = body;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final p = widget.post;
    final a = p.assignment;
    final l = context.t.student.classes.stream;
    return PaperBox(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TkAvatar(initials: p.author.initials, tone: TkTone.neutral, size: 36),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.author.name,
                      style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
                    ),
                    Text(postWhen(p.createdAt), style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                  ],
                ),
              ),
              if (p.pinned) TkPill(label: l.pinned, icon: LucideIcons.pin),
            ],
          ),
          if (p.title.trim().isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              p.title,
              style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
            ),
          ],
          if (p.body.trim().isNotEmpty) ...[
            SizedBox(height: p.title.trim().isNotEmpty ? 4 : 10),
            Text(p.body, style: TkType.sans(fontSize: 16, color: tk.ink).copyWith(height: 1.5)),
          ],
          if (p.kind == PostKind.assignment && a != null) ...[
            const SizedBox(height: 10),
            _Chip(icon: LucideIcons.clipboardList, label: [a.title, if (a.dueAt != null) dueText(a.dueAt)].join(' · '), onTap: () => widget.onOpenAssignment(a.id)),
          ],
          if (p.attachmentName.trim().isNotEmpty) ...[
            const SizedBox(height: 10),
            _Chip(icon: LucideIcons.fileText, label: p.attachmentName, onTap: () => widget.onOpenAttachment(p.attachmentName)),
          ],
          const SizedBox(height: 12),
          Divider(height: 1, color: tk.rule),
          const SizedBox(height: 8),
          for (final c in p.comments)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: commenterName(c.author, widget.klass, meId: widget.meId),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(text: '  ${c.body}'),
                    TextSpan(
                      text: '  · ${c.id < 0 ? l.posting : postWhen(c.createdAt)}',
                      style: TextStyle(color: tk.inkMuted, fontSize: 12.5),
                    ),
                  ],
                ),
                style: TkType.sans(fontSize: 14, color: tk.ink),
              ),
            ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: TkTextField(
                  controller: _text,
                  focusNode: _focus,
                  hint: l.addComment,
                  dense: true,
                  textInputAction: TextInputAction.send,
                  onChanged: (_) => widget.onEdited(),
                  onSubmitted: (_) => _send(),
                ),
              ),
              const SizedBox(width: 8),
              TkButton(label: l.post, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: _send),
            ],
          ),
          Reveal(
            child: widget.error == null
                ? null
                : Padding(
                    key: ValueKey(widget.error),
                    padding: const EdgeInsets.only(top: 8),
                    child: TkShake(trigger: widget.error, child: ErrorLine(widget.error!)),
                  ),
          ),
        ],
      ),
    );
  }
}

/// An attachment or a piece of homework inside a post. Hover lifts it a little.
class _Chip extends StatelessWidget {
  const _Chip({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: context.t.student.classes.stream.open(label: label),
      focusRadius: TkSize.radiusMd,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        curve: TkMotion.easeOut,
        transform: Matrix4.translationValues(0, s.hovered ? -2 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(color: s.hovered ? tk.actionSoft : tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusMd)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: s.hovered ? tk.actionInk : tk.inkMuted),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 13, color: tk.ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ComingUp extends StatelessWidget {
  const _ComingUp({required this.items, required this.onOpen});

  final List<StudentAssignment> items;
  final ValueChanged<int> onOpen;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.classes.stream;
    return PaperBox(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BoxHeading(l.comingUp, size: 14),
          const SizedBox(height: 6),
          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(l.nothingDue, style: TkType.sans(fontSize: 13.5, color: tk.inkMuted)),
            ),
          for (var i = 0; i < items.length; i++)
            _SideRow(first: i == 0, label: items[i].title, value: items[i].dueAt == null ? '' : relDayText(items[i].dueAt!.toLocal()), onTap: () => onOpen(items[i].id)),
        ],
      ),
    );
  }
}

class _Timetable extends StatelessWidget {
  const _Timetable({required this.rows});

  /// Null when the sessions couldn't be loaded.
  final List<TimetableRow>? rows;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final r = rows;
    final l = context.t.student.classes;
    return PaperBox(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BoxHeading(l.stream.timetable, size: 14),
          const SizedBox(height: 6),
          if (r == null || r.isEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(r == null ? l.errors.timetable : l.stream.noTimetable, style: TkType.sans(fontSize: 13.5, color: tk.inkMuted)),
            )
          else
            for (var i = 0; i < r.length; i++) _SideRow(first: i == 0, label: r[i].label, value: r[i].time),
        ],
      ),
    );
  }
}

class _SideRow extends StatelessWidget {
  const _SideRow({required this.first, required this.label, required this.value, this.onTap});

  final bool first;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    Widget row(bool hovered) => Container(
      padding: const EdgeInsets.symmetric(vertical: 7),
      decoration: BoxDecoration(
        border: first ? null : Border(top: BorderSide(color: tk.rule)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(label, style: TkType.sans(fontSize: 13.5, color: hovered ? tk.actionInk : tk.ink)),
          ),
          const SizedBox(width: 8),
          Text(value, style: TkType.mono(fontSize: 12.5, color: tk.inkMuted)),
        ],
      ),
    );
    if (onTap == null) return row(false);
    return TkPressable(onTap: onTap, semanticLabel: label, focusRadius: TkSize.radiusXs, pressScale: .99, builder: (context, s) => row(s.hovered));
  }
}
