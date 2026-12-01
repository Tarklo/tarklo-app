import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_text.dart';
import '../state/stream_cubit.dart';
import 'common.dart';

/// A post on the class stream: author, pin, title, body, attachment and comments. Assignment
/// posts read as a compact row that opens the assignment. A [fresh] post drops in with a
/// cobalt-soft halo once.
class PostCard extends StatefulWidget {
  const PostCard({super.key, required this.post, required this.onOpenAssignment, this.fresh = false});

  final Post post;
  final ValueChanged<int> onOpenAssignment;
  final bool fresh;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> with SingleTickerProviderStateMixin {
  late final AnimationController _fresh = AnimationController(vsync: this, duration: const Duration(milliseconds: 900), value: 1);
  final _reply = TextEditingController();
  final _replyFocus = FocusNode();
  bool _open = false;
  bool _sending = false;
  String? _replyError;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.fresh && _fresh.value == 1 && !TkMotion.reduced(context)) _fresh.forward(from: 0);
  }

  @override
  void dispose() {
    _fresh.dispose();
    _reply.dispose();
    _replyFocus.dispose();
    super.dispose();
  }

  void _toggleComments() {
    setState(() => _open = !_open);
    if (_open) Future.delayed(TkMotion.of(context, const Duration(milliseconds: 200)), () => mounted ? _replyFocus.requestFocus() : null);
  }

  Future<void> _send() async {
    final text = _reply.text.trim();
    if (text.isEmpty || _sending) return;
    setState(() {
      _sending = true;
      _replyError = null;
    });
    final error = await context.read<StreamCubit>().addComment(widget.post.id, text);
    if (!mounted) return;
    setState(() {
      _sending = false;
      _replyError = error;
      if (error == null) _reply.clear();
    });
  }

  void _togglePin() => context.read<StreamCubit>().togglePin(widget.post.id);

  void _delete() {
    final cubit = context.read<StreamCubit>();
    final id = widget.post.id;
    TkToast.undo(context, context.t.classes.post.deleted, () => cubit.undoDeletePost(id));
    cubit.deletePost(id);
  }

  void _deleteComment(Comment c) {
    final cubit = context.read<StreamCubit>();
    TkToast.undo(context, context.t.classes.post.commentDeleted, () => cubit.undoDeleteComment(c.id));
    cubit.deleteComment(widget.post.id, c.id);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final post = widget.post;
    final isAssignment = post.kind == PostKind.assignment && post.assignment != null;
    final a = CurvedAnimation(parent: _fresh, curve: TkMotion.easeOut);
    return AnimatedBuilder(
      animation: a,
      builder: (context, child) {
        final t = _fresh.value;
        final rise = (t / .4).clamp(0.0, 1.0);
        final halo = t < .4 ? rise : 1 - ((t - .4) / .6);
        return Opacity(
          opacity: rise,
          child: Transform.translate(
            offset: Offset(0, -8 * (1 - rise)),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                boxShadow: t >= 1 ? null : [BoxShadow(color: tk.cobaltSoft, spreadRadius: 5 * halo)],
              ),
              child: child,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: isAssignment ? const EdgeInsets.fromLTRB(16, 12, 10, 12) : const EdgeInsets.fromLTRB(18, 16, 12, 16),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: tk.rule),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [if (isAssignment) _assignmentHead(context) else ..._postHead(context), if (!isAssignment || post.comments.isNotEmpty) _comments(context)],
        ),
      ),
    );
  }

  Widget _menu() {
    final post = widget.post;
    final l = context.t.classes.post;
    return TkMenu(
      width: 200,
      items: [
        TkMenuItem(label: post.pinned ? l.unpin : l.pinToTop, icon: post.pinned ? LucideIcons.pinOff : LucideIcons.pin, onTap: _togglePin),
        const TkMenuItem.divider(),
        TkMenuItem(label: l.delete, icon: LucideIcons.trash2, danger: true, onTap: _delete),
      ],
      builder: (context, open, isOpen) => TkIconButton(icon: LucideIcons.ellipsis, label: l.options, active: isOpen, onPressed: open),
    );
  }

  Widget _pinned() {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(right: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.pin, size: 14, color: tk.inkMuted),
          const SizedBox(width: 4),
          Text(context.t.classes.post.pinned, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
        ],
      ),
    );
  }

  List<Widget> _postHead(BuildContext context) {
    final tk = context.tk;
    final post = widget.post;
    return [
      Row(
        children: [
          TkAvatar(initials: post.author.initials, seed: post.author.id, size: 34),
          const SizedBox(width: 10),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: post.author.name,
                    style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
                  ),
                  TextSpan(text: '  ·  ${classesAgo(post.createdAt)}'),
                ],
              ),
              style: TkType.sans(fontSize: 13, color: tk.inkMuted),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (post.pinned) _pinned(),
          _menu(),
        ],
      ),
      if (post.title.isNotEmpty) ...[
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(right: 6),
          child: Text(
            post.title,
            style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
          ),
        ),
      ],
      if (post.body.isNotEmpty) ...[
        SizedBox(height: post.title.isEmpty ? 10 : 4),
        Padding(
          padding: const EdgeInsets.only(right: 6),
          child: Text(
            post.body,
            style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 23 / 15),
          ),
        ),
      ],
      if (post.attachmentName.isNotEmpty) ...[
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: tk.rule),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.fileText, size: 16, color: tk.inkMuted),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  post.attachmentName,
                  style: TkType.sans(fontSize: 13, color: tk.ink),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    ];
  }

  Widget _assignmentHead(BuildContext context) {
    final tk = context.tk;
    final post = widget.post;
    final a = post.assignment!;
    final l = context.t.classes.post;
    final meta = [
      a.dueAt == null ? context.t.classes.format.due.none : context.t.classes.format.due.on(date: tkDate(a.dueAt!)),
      classesMarks(a.points),
      l.postedAgo(ago: classesAgo(post.createdAt).toLowerCase()),
    ].join(' · ');
    return Row(
      children: [
        Expanded(
          child: TkPressable(
            onTap: () => widget.onOpenAssignment(a.id),
            semanticLabel: l.openIn(title: a.title),
            focusRadius: 12,
            pressScale: .99,
            builder: (context, s) => Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(color: tk.cobaltSoft, borderRadius: BorderRadius.circular(10)),
                  child: Icon(LucideIcons.clipboardList, size: 18, color: tk.cobalt),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(text: '${l.newAssignment} '),
                            TextSpan(
                              text: a.title,
                              style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: s.hovered ? tk.cobalt : tk.ink),
                            ),
                          ],
                        ),
                        style: TkType.sans(fontSize: 14, color: tk.ink),
                      ),
                      const SizedBox(height: 2),
                      Text(meta, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                    ],
                  ),
                ),
                AnimatedSlide(
                  offset: Offset(s.hovered ? .2 : 0, 0),
                  duration: TkMotion.of(context, TkMotion.hover),
                  child: Icon(LucideIcons.arrowRight, size: 18, color: s.hovered ? tk.cobalt : tk.inkMuted),
                ),
                const SizedBox(width: 6),
              ],
            ),
          ),
        ),
        if (post.pinned) _pinned(),
        _menu(),
      ],
    );
  }

  Widget _comments(BuildContext context) {
    final tk = context.tk;
    final comments = widget.post.comments;
    final l = context.t.classes.post;
    final label = comments.isEmpty ? l.comment : context.t.classes.counts.comment(n: comments.length);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        TkPressable(
          onTap: _toggleComments,
          semanticLabel: _open ? l.hideComments : label,
          focusRadius: 8,
          builder: (context, s) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(LucideIcons.messageCircle, size: 15, color: s.hovered ? tk.ink : tk.inkMuted),
                const SizedBox(width: 6),
                Text(label, style: TkType.sans(fontSize: 13, color: s.hovered ? tk.ink : tk.inkMuted)),
              ],
            ),
          ),
        ),
        SmoothSize(
          duration: TkMotion.of(context, const Duration(milliseconds: 260)),
          curve: TkMotion.easeOut,
          alignment: Alignment.topCenter,
          child: !_open
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final c in comments)
                        StaggerRise(
                          key: ValueKey(c.id),
                          index: 0,
                          child: _CommentRow(comment: c, onDelete: () => _deleteComment(c)),
                        ),
                      const SizedBox(height: 10),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: TkTextField(
                              controller: _reply,
                              focusNode: _replyFocus,
                              hint: l.writeComment,
                              dense: true,
                              error: _replyError,
                              textInputAction: TextInputAction.send,
                              onSubmitted: (_) => _send(),
                              onChanged: (_) {
                                if (_replyError != null) setState(() => _replyError = null);
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: TkButton(label: l.send, variant: TkButtonVariant.outline, size: TkButtonSize.sm, busy: _sending, busyLabel: l.sending, onPressed: _send),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

class _CommentRow extends StatelessWidget {
  const _CommentRow({required this.comment, required this.onDelete});

  final Comment comment;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TkAvatar(initials: comment.author.initials, seed: comment.author.id, size: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: comment.author.name,
                        style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
                      ),
                      TextSpan(
                        text: '  ${classesAgo(comment.createdAt)}',
                        style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  comment.body,
                  style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
                ),
              ],
            ),
          ),
          TkIconButton(icon: LucideIcons.trash2, label: context.t.classes.post.deleteComment, size: 30, onPressed: onDelete),
        ],
      ),
    );
  }
}
