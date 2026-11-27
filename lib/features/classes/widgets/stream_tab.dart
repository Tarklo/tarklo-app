import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignments_cubit.dart';
import '../state/classes_logic.dart';
import '../state/load_status.dart';
import '../state/stream_cubit.dart';
import 'common.dart';
import 'post_card.dart';
import 'zuro_nudge.dart';

/// Stream: Zuro's nudge, the composer and the posts; beside them what's coming up, the join
/// code and the class's teachers.
class StreamTab extends StatefulWidget {
  const StreamTab({super.key, required this.klass, required this.onOpenAssignment});

  final ClassSummary klass;
  final ValueChanged<int> onOpenAssignment;

  @override
  State<StreamTab> createState() => _StreamTabState();
}

class _StreamTabState extends State<StreamTab> {
  int? _freshId;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final state = context.watch<StreamCubit>().state;
    final cubit = context.read<StreamCubit>();
    final Widget posts = switch (state.status) {
      LoadStatus.loading => const TkLoading(label: 'Loading the stream…'),
      LoadStatus.error => TkErrorState(message: state.error ?? '', onRetry: cubit.load),
      LoadStatus.loaded when state.posts.isEmpty => Padding(
        padding: const EdgeInsets.symmetric(vertical: 30),
        child: Text(
          'Nothing posted yet. Share a note to get the class started.',
          textAlign: TextAlign.center,
          style: TkType.sans(fontSize: 15, color: tk.inkMuted),
        ),
      ),
      LoadStatus.loaded => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [for (final p in state.posts) PostCard(key: ValueKey(p.id), post: p, fresh: p.id == _freshId, onOpenAssignment: widget.onOpenAssignment)],
      ),
    };
    final main = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const ZuroNudge(),
        _Composer(klass: widget.klass, onPosted: (p) => setState(() => _freshId = p.id)),
        RevealNotice(message: state.notice, onDismiss: cubit.dismissNotice),
        posts,
      ],
    );
    final side = _SideColumn(klass: widget.klass, onOpenAssignment: widget.onOpenAssignment);
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 860) {
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [main, const SizedBox(height: 20), side]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: main),
            const SizedBox(width: 20),
            SizedBox(width: 300, child: side),
          ],
        );
      },
    );
  }
}

/// The composer opens when focused: optional title, the note, an optional attachment name and a pin.
class _Composer extends StatefulWidget {
  const _Composer({required this.klass, required this.onPosted});

  final ClassSummary klass;
  final ValueChanged<Post> onPosted;

  @override
  State<_Composer> createState() => _ComposerState();
}

class _ComposerState extends State<_Composer> {
  final _title = TextEditingController();
  final _body = TextEditingController();
  final _attach = TextEditingController();
  final _bodyFocus = FocusNode();
  final _attachFocus = FocusNode();
  bool _focusWithin = false;
  bool _showAttach = false;
  bool _pinned = false;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    for (final c in [_title, _body, _attach]) {
      c.addListener(_changed);
    }
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    for (final c in [_title, _body, _attach]) {
      c.dispose();
    }
    _bodyFocus.dispose();
    _attachFocus.dispose();
    super.dispose();
  }

  bool get _open => _focusWithin || _title.text.isNotEmpty || _body.text.isNotEmpty || _attach.text.isNotEmpty || _showAttach || _pinned;

  void _cancel() {
    _title.clear();
    _body.clear();
    _attach.clear();
    setState(() {
      _showAttach = false;
      _pinned = false;
      _error = null;
    });
    FocusScope.of(context).unfocus();
  }

  Future<void> _post() async {
    if (_body.text.trim().isEmpty || _busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final post = await context.read<StreamCubit>().createPost(title: _title.text, body: _body.text, attachmentName: _attach.text, pinned: _pinned);
      if (!mounted) return;
      widget.onPosted(post);
      _cancel();
      TkToast.show(context, 'Posted to ${widget.klass.name}');
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) setState(() => _error = "Couldn't post that. Check your connection and try again.");
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  InputDecoration _bare(String hint, TextStyle style) => InputDecoration(
    isDense: true,
    filled: false,
    hintText: hint,
    hintStyle: style.copyWith(color: context.tk.inkMuted),
    border: InputBorder.none,
    enabledBorder: InputBorder.none,
    focusedBorder: InputBorder.none,
    contentPadding: const EdgeInsets.symmetric(vertical: 4),
  );

  Widget _reveal(bool show, Widget child) => SmoothSize(
    duration: TkMotion.of(context, TkMotion.field),
    curve: TkMotion.easeOut,
    alignment: Alignment.topLeft,
    child: show
        ? TweenAnimationBuilder<double>(
            tween: Tween(begin: TkMotion.reduced(context) ? 1 : 0, end: 1),
            duration: TkMotion.of(context, const Duration(milliseconds: 200)),
            builder: (context, v, c) => Opacity(opacity: v, child: c),
            child: child,
          )
        : const SizedBox(width: double.infinity),
  );

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final open = _open;
    final bodyStyle = TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 22 / 15);
    final titleStyle = TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFieldTapRegion(
            child: Focus(
              canRequestFocus: false,
              skipTraversal: true,
              onFocusChange: (f) => setState(() => _focusWithin = f),
              child: AnimatedContainer(
                duration: TkMotion.of(context, TkMotion.hover),
                padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
                decoration: BoxDecoration(
                  color: tk.paperRaised,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _focusWithin ? tk.cobalt : tk.rule, width: 1.5),
                  boxShadow: _focusWithin ? [BoxShadow(color: tk.cobaltSoft, spreadRadius: 3)] : null,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _reveal(
                      open,
                      TextField(
                        controller: _title,
                        style: titleStyle,
                        cursorColor: tk.cobalt,
                        textInputAction: TextInputAction.next,
                        decoration: _bare('Title (optional)', titleStyle),
                      ),
                    ),
                    SmoothSize(
                      duration: TkMotion.of(context, const Duration(milliseconds: 220)),
                      curve: TkMotion.easeOut,
                      alignment: Alignment.topLeft,
                      child: TextField(
                        controller: _body,
                        focusNode: _bodyFocus,
                        style: bodyStyle,
                        cursorColor: tk.cobalt,
                        minLines: open ? 4 : 1,
                        maxLines: open ? 10 : 1,
                        decoration: _bare('Share something with the class', bodyStyle),
                      ),
                    ),
                    _reveal(
                      _showAttach,
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(12)),
                          child: Row(
                            children: [
                              Icon(LucideIcons.paperclip, size: 16, color: tk.inkMuted),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  controller: _attach,
                                  focusNode: _attachFocus,
                                  style: TkType.sans(fontSize: 14, color: tk.ink),
                                  cursorColor: tk.cobalt,
                                  decoration: _bare('Attachment name, e.g. Unit test syllabus.pdf', TkType.sans(fontSize: 14, color: tk.ink)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    _reveal(
                      open,
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Wrap(
                          spacing: 4,
                          runSpacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          alignment: WrapAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TkIconButton(
                                  icon: LucideIcons.paperclip,
                                  label: _showAttach ? 'Remove the attachment name' : 'Add an attachment name',
                                  active: _showAttach,
                                  color: _showAttach ? tk.cobalt : null,
                                  onPressed: () {
                                    setState(() => _showAttach = !_showAttach);
                                    if (_showAttach) {
                                      Future.delayed(TkMotion.of(context, const Duration(milliseconds: 200)), () => mounted ? _attachFocus.requestFocus() : null);
                                    } else {
                                      _attach.clear();
                                    }
                                  },
                                ),
                                TkIconButton(
                                  icon: _pinned ? LucideIcons.pinOff : LucideIcons.pin,
                                  label: _pinned ? "Don't pin" : 'Pin to top',
                                  active: _pinned,
                                  color: _pinned ? tk.cobalt : null,
                                  onPressed: () => setState(() => _pinned = !_pinned),
                                ),
                                AnimatedOpacity(
                                  opacity: _pinned ? 1 : 0,
                                  duration: TkMotion.of(context, TkMotion.hover),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 4),
                                    child: Text(
                                      'Pinned to top',
                                      style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: tk.cobalt),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TkButton(label: 'Cancel', variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: _busy ? null : _cancel),
                                const SizedBox(width: 8),
                                TkButton(label: 'Post', size: TkButtonSize.sm, busy: _busy, busyLabel: 'Posting…', onPressed: _body.text.trim().isEmpty ? null : _post),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          RevealNotice(message: _error, padding: const EdgeInsets.only(top: 10), onDismiss: () => setState(() => _error = null)),
        ],
      ),
    );
  }
}

class _SideColumn extends StatelessWidget {
  const _SideColumn({required this.klass, required this.onOpenAssignment});

  final ClassSummary klass;
  final ValueChanged<int> onOpenAssignment;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final state = context.watch<AssignmentsCubit>().state;
    final far = DateTime(9999);
    final upcoming = state.items.where((a) => a.status == AssignmentStatus.comingUp).toList()..sort((a, b) => (a.dueAt ?? far).compareTo(b.dueAt ?? far));
    final teachers = [(klass.teacher, 'Owner'), for (final c in klass.coTeachers) (c.user, c.label.isEmpty ? 'Co-teacher' : c.label)];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SideCard(
          title: 'Coming up',
          child: switch (state.status) {
            LoadStatus.loading => const TkLoading(padding: EdgeInsets.all(8)),
            LoadStatus.error => Text("Couldn't load what's due.", style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
            LoadStatus.loaded when upcoming.isEmpty => Text('Nothing due.', style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
            LoadStatus.loaded => Column(
              children: [
                for (var i = 0; i < upcoming.length && i < 5; i++)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      border: i == 0 ? null : Border(top: BorderSide(color: tk.rule)),
                    ),
                    child: TkPressable(
                      onTap: () => onOpenAssignment(upcoming[i].id),
                      semanticLabel: '${upcoming[i].title}, ${dueInLabel(upcoming[i].dueAt)}',
                      focusRadius: 6,
                      pressScale: .99,
                      builder: (context, s) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                upcoming[i].title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TkType.sans(fontSize: 14, color: s.hovered ? tk.cobalt : tk.ink),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(upcoming[i].dueAt == null ? 'No date' : tkRelDay(upcoming[i].dueAt!), style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          },
        ),
        if (klass.joinCode.isNotEmpty) ...[
          const SizedBox(height: 14),
          _SideCard(
            title: 'Join code',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  splitJoinCode(klass.joinCode),
                  style: TkType.mono(fontSize: 26, fontWeight: FontWeight.w600, color: tk.ink).copyWith(letterSpacing: 3.6),
                ),
                const SizedBox(height: 10),
                TkButton(
                  label: 'Copy code',
                  icon: LucideIcons.copy,
                  variant: TkButtonVariant.outline,
                  size: TkButtonSize.sm,
                  onPressed: () => copyJoinCode(context, klass.joinCode),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 14),
        _SideCard(
          title: 'Teachers',
          child: Column(
            children: [
              for (final (u, role) in teachers)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      TkAvatar(initials: u.initials, seed: u.id, size: 34),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              u.name,
                              style: TkType.sans(fontSize: 14, color: tk.ink),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(role, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SideCard extends StatelessWidget {
  const _SideCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tk.rule),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [TkOverline(title), const SizedBox(height: 10), child]),
    );
  }
}
