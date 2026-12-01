import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../ui/ui.dart';
import 'state/classes_cubit.dart';
import 'state/classes_logic.dart';
import 'state/load_status.dart';
import 'widgets/class_cards.dart';
import 'widgets/class_detail.dart';
import 'widgets/class_form_drawer.dart';
import 'widgets/common.dart';

/// The teacher's classes: a card per class, then the chosen class with Stream, Assignments,
/// Students, Attendance, Marks and Materials. The choice lives in the URL: `/classes?class=4&tab=assignments&assignment=9`.
/// Opened with an assignment that has work to mark (Today's "Start marking"), the marking drawer
/// opens straight away.
class ClassesPage extends StatelessWidget {
  const ClassesPage({super.key, this.classId, this.tab, this.assignmentId});

  final int? classId;

  /// stream | assignments | students | attendance | marks | materials
  final String? tab;

  /// Opens that assignment in the Assignments tab.
  final int? assignmentId;

  @override
  Widget build(BuildContext context) => ClassesView(classId: classId, tab: tab, assignmentId: assignmentId);
}

/// The Classes screen itself; [api] is for tests (defaults to [TarkloApi.instance]).
class ClassesView extends StatefulWidget {
  const ClassesView({super.key, this.classId, this.tab, this.assignmentId, this.api});

  final int? classId;
  final String? tab;
  final int? assignmentId;
  final TarkloApi? api;

  @override
  State<ClassesView> createState() => _ClassesViewState();
}

class _ClassesViewState extends State<ClassesView> {
  late final TarkloApi _api = widget.api ?? TarkloApi.instance;
  late final ClassesCubit _cubit = ClassesCubit(api: _api)..load();

  /// Consumed once: the deep link's assignment, ready to mark.
  late int? _autoMarkId = widget.assignmentId;

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  ClassTab get _tab => widget.tab == null && widget.assignmentId != null ? ClassTab.assignments : ClassTab.fromWire(widget.tab);

  void _go({int? classId, ClassTab tab = ClassTab.stream, int? assignmentId}) => context.go(classesLocation(classId: classId, tab: tab, assignmentId: assignmentId));

  void _newClass() => showClassFormDrawer(
    context,
    cubit: _cubit,
    onSaved: (c) => _go(classId: c.id),
  );

  void _edit(ClassSummary klass) => showClassFormDrawer(context, cubit: _cubit, editing: klass, onSaved: (_) {});

  void _archive(ClassSummary klass) {
    final index = _cubit.state.classes.indexWhere((c) => c.id == klass.id);
    TkToast.undo(context, context.t.classes.page.archived(name: klass.name), () => _cubit.undoArchive(klass, index));
    _cubit.archive(klass.id);
  }

  Future<void> _delete(ClassSummary klass) async {
    final ok = await confirmTk(
      context,
      title: context.t.classes.page.deleteTitle(name: klass.name),
      body: context.t.classes.page.deleteBody,
      confirmLabel: context.t.classes.page.deleteConfirm,
      danger: true,
    );
    if (!ok || !mounted) return;
    if (await _cubit.deleteClass(klass.id) && mounted) {
      TkToast.show(context, context.t.classes.page.deleted(name: klass.name), icon: LucideIcons.trash2);
      _go();
    }
  }

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: _api,
      child: BlocProvider.value(
        value: _cubit,
        child: BlocBuilder<ClassesCubit, ClassesState>(
          builder: (context, state) {
            final selected = state.byId(widget.classId) ?? (state.classes.isEmpty ? null : state.classes.first);
            return SingleChildScrollView(
              child: TkPageFrame(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TkEntrance(child: _Head(state: state)),
                    const SizedBox(height: 24),
                    ...switch (state.status) {
                      LoadStatus.loading => [TkLoading(label: context.t.classes.page.loading)],
                      LoadStatus.error => [TkErrorState(message: state.error ?? loadClassesError, onRetry: _cubit.load)],
                      LoadStatus.loaded when selected == null => [
                        RevealNotice(message: state.notice, onDismiss: _cubit.dismissNotice),
                        TkEntrance(index: 1, child: _NoClasses(onNewClass: _newClass)),
                      ],
                      LoadStatus.loaded => [
                        RevealNotice(message: state.notice, onDismiss: _cubit.dismissNotice),
                        ClassCardsRow(
                          classes: state.classes,
                          selectedId: selected!.id,
                          onSelect: (c) {
                            if (c.id != selected.id) _go(classId: c.id, tab: _tab);
                          },
                          onNewClass: _newClass,
                        ),
                        const SizedBox(height: 24),
                        TkEntrance(
                          index: 3,
                          child: PanelSwitcher(
                            rise: 6,
                            duration: const Duration(milliseconds: 260),
                            child: ClassDetail(
                              key: ValueKey(selected.id),
                              klass: selected,
                              tab: _tab,
                              assignmentId: _tab == ClassTab.assignments ? widget.assignmentId : null,
                              onNavigate: (tab, assignmentId) => _go(classId: selected.id, tab: tab, assignmentId: assignmentId),
                              onEdit: () => _edit(selected),
                              onArchive: () => _archive(selected),
                              onDelete: () => _delete(selected),
                              autoMarkId: selected.id == widget.classId ? _autoMarkId : null,
                              onAutoMarkHandled: () => setState(() => _autoMarkId = null),
                            ),
                          ),
                        ),
                      ],
                    },
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Head extends StatelessWidget {
  const _Head({required this.state});

  final ClassesState state;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final phone = MediaQuery.sizeOf(context).width < 720;
    final classes = state.classes;
    final students = classes.fold(0, (n, c) => n + c.studentCount);
    final toMark = classes.fold(0, (n, c) => n + c.toMarkCount);
    final mono = TkType.mono(fontSize: 15, color: tk.ink);
    final s = context.t.classes.page;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TkOverline(s.overline, color: tk.cobalt),
          const SizedBox(height: 6),
          Text(
            s.title,
            style: TkType.display(fontSize: phone ? 34 : 44, color: tk.ink).copyWith(height: 1.05),
          ),
          if (state.status == LoadStatus.loaded && classes.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '${classes.length}', style: mono),
                  TextSpan(text: ' ${s.classWord(n: classes.length)} · '),
                  TextSpan(text: '$students', style: mono),
                  TextSpan(text: ' ${s.studentWord(n: students)}'),
                  if (toMark > 0) ...[const TextSpan(text: ' · '), TextSpan(text: '$toMark', style: mono), TextSpan(text: ' ${s.toMarkWord}')],
                ],
              ),
              style: TkType.sans(fontSize: 15, color: tk.inkMuted),
            ),
          ],
        ],
      ),
    );
  }
}

class _NoClasses extends StatelessWidget {
  const _NoClasses({required this.onNewClass});

  final VoidCallback onNewClass;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = context.t.classes.page;
    return Container(
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: tk.rule),
      ),
      child: TkEmptyState(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
        art: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(color: tk.cobaltSoft, shape: BoxShape.circle),
          child: Icon(LucideIcons.usersRound, size: 24, color: tk.cobalt),
        ),
        title: s.noneTitle,
        body: s.noneBody,
        action: TkButton(label: s.newClass, icon: LucideIcons.plus, onPressed: onNewClass),
      ),
    );
  }
}
