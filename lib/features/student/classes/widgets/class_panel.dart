import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/class_detail_cubit.dart';
import '../state/classes_logic.dart';
import '../state/material_opener.dart';
import 'class_header.dart';
import 'classwork_tab.dart';
import 'common.dart';
import 'materials_tab.dart';
import 'people_tab.dart';
import 'stream_tab.dart';

/// The chosen class: its header, then Stream, Classwork, Materials and People. Give it a key per
/// class so each class loads its own stream.
class ClassPanel extends StatefulWidget {
  const ClassPanel({
    super.key,
    required this.klass,
    required this.tab,
    required this.assignments,
    required this.sessions,
    required this.api,
    required this.opener,
    required this.me,
    required this.notice,
    required this.onDismissNotice,
    required this.onTab,
    required this.onToggleMute,
    required this.onLeave,
    required this.onOpenAssignment,
  });

  final ClassSummary klass;
  final StudentClassTab tab;
  final List<StudentAssignment> assignments;
  final List<Session>? sessions;
  final TarkloApi api;
  final MaterialOpener opener;
  final UserRef? me;
  final String? notice;
  final VoidCallback onDismissNotice;
  final ValueChanged<StudentClassTab> onTab;
  final VoidCallback onToggleMute;
  final VoidCallback onLeave;
  final ValueChanged<int> onOpenAssignment;

  @override
  State<ClassPanel> createState() => _ClassPanelState();
}

class _ClassPanelState extends State<ClassPanel> {
  late final ClassDetailCubit _cubit = ClassDetailCubit(classId: widget.klass.id, api: widget.api)..ensure(widget.tab);
  String? _attachmentError;

  @override
  void didUpdateWidget(covariant ClassPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tab != widget.tab) _cubit.ensure(widget.tab);
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  Future<void> _openAttachment(String name) async {
    setState(() => _attachmentError = null);
    final m = await _cubit.materialFor(name);
    if (!mounted) return;
    if (m == null) {
      // Not shared as a material: Materials is where the teacher's files live.
      widget.onTab(StudentClassTab.materials);
      return;
    }
    try {
      await widget.opener(m);
    } catch (_) {
      if (mounted) setState(() => _attachmentError = t.student.classes.errors.openFile(name: name));
    }
  }

  @override
  Widget build(BuildContext context) {
    final k = widget.klass;
    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<ClassDetailCubit, ClassDetailState>(
        builder: (context, s) {
          final body = switch (widget.tab) {
            StudentClassTab.stream => StreamTab(
              klass: k,
              posts: s.posts,
              commentErrors: s.commentErrors,
              comingUp: comingUp(widget.assignments, k.id),
              sessions: widget.sessions,
              meId: widget.me?.id,
              onRetry: _cubit.loadPosts,
              onComment: (postId, body) => _cubit.addComment(postId, body, me: widget.me),
              onCommentEdited: _cubit.clearCommentError,
              onOpenAssignment: widget.onOpenAssignment,
              onOpenAttachment: _openAttachment,
            ),
            StudentClassTab.classwork => ClassworkTab(items: classworkFor(widget.assignments, k.id), onOpen: widget.onOpenAssignment),
            StudentClassTab.materials => MaterialsTab(materials: s.materials, onRetry: _cubit.loadMaterials, opener: widget.opener),
            StudentClassTab.people => PeopleTab(people: s.people, meId: widget.me?.id, onRetry: _cubit.loadPeople),
          };
          final notice = widget.notice ?? _attachmentError;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Reveal(
                child: notice == null
                    ? null
                    : Padding(
                        key: ValueKey(notice),
                        padding: const EdgeInsets.only(bottom: 12),
                        child: InlineNotice(message: notice, onDismiss: widget.notice != null ? widget.onDismissNotice : () => setState(() => _attachmentError = null)),
                      ),
              ),
              TkEntrance(
                offset: 10,
                child: ClassHeader(klass: k, onToggleMute: widget.onToggleMute, onLeave: widget.onLeave),
              ),
              const SizedBox(height: 14),
              TkEntrance(
                index: 1,
                offset: 10,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: TkTabs<StudentClassTab>(
                      tabs: [for (final t in StudentClassTab.values) TkTab(value: t, label: t.label, icon: t.icon)],
                      selected: widget.tab,
                      onChanged: (t) {
                        if (t != widget.tab) widget.onTab(t);
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              PanelSwitcher(
                child: KeyedSubtree(key: ValueKey(widget.tab), child: body),
              ),
            ],
          );
        },
      ),
    );
  }
}
