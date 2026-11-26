import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignments_cubit.dart';
import '../state/attendance_cubit.dart';
import '../state/classes_cubit.dart';
import '../state/classes_logic.dart';
import '../state/marks_cubit.dart';
import '../state/materials_cubit.dart';
import '../state/stream_cubit.dart';
import '../state/students_cubit.dart';
import 'assignments_tab.dart';
import 'attendance_tab.dart';
import 'class_header.dart';
import 'common.dart';
import 'invite_drawer.dart';
import 'marks_tab.dart';
import 'materials_tab.dart';
import 'stream_tab.dart';
import 'students_tab.dart';

/// The chosen class's sheet: header, tabs and the open tab. Owns the class's stream,
/// assignments, students and marks cubits for as long as the class is chosen.
class ClassDetail extends StatefulWidget {
  const ClassDetail({
    super.key,
    required this.klass,
    required this.tab,
    required this.assignmentId,
    required this.onNavigate,
    required this.onEdit,
    required this.onArchive,
    required this.onDelete,
    this.autoMarkId,
    this.onAutoMarkHandled,
  });

  final ClassSummary klass;
  final ClassTab tab;
  final int? assignmentId;

  /// Changes the tab (and the opened assignment) through the URL.
  final void Function(ClassTab tab, int? assignmentId) onNavigate;
  final VoidCallback onEdit;
  final VoidCallback onArchive;
  final VoidCallback onDelete;
  final int? autoMarkId;
  final VoidCallback? onAutoMarkHandled;

  @override
  State<ClassDetail> createState() => _ClassDetailState();
}

class _ClassDetailState extends State<ClassDetail> {
  late final int _id = widget.klass.id;
  late final TarkloApi _api = context.read<TarkloApi>();
  late final StreamCubit _stream = StreamCubit(classId: _id, api: _api)..load();
  late final AssignmentsCubit _assignments = AssignmentsCubit(classId: _id, api: _api)..load();
  late final MarksCubit _marks = MarksCubit(classId: _id, api: _api)..load();
  late final StudentsCubit _students = StudentsCubit(classId: _id, api: _api, onRemoved: _afterRemoval)..load();

  // Made the first time their tab opens.
  AttendanceCubit? _attendanceCubit;
  MaterialsCubit? _materialsCubit;
  AttendanceCubit get _attendance => _attendanceCubit ??= AttendanceCubit(classId: _id, api: _api)..load();
  MaterialsCubit get _materials => _materialsCubit ??= MaterialsCubit(classId: _id, api: _api)..load();

  // Read once: a removal can reach the server after this class is no longer on screen.
  late final ClassesCubit _classes;

  @override
  void initState() {
    super.initState();
    _classes = context.read<ClassesCubit>();
  }

  void _afterRemoval() {
    if (!_classes.isClosed) _classes.refreshClass(_id);
    if (!_marks.isClosed) _marks.load(silent: true);
    if (!_assignments.isClosed) _assignments.load(silent: true);
  }

  @override
  void dispose() {
    _stream.close();
    _assignments.close();
    _marks.close();
    _students.close();
    _attendanceCubit?.close();
    _materialsCubit?.close();
    super.dispose();
  }

  void _invite() => showInviteDrawer(context, classId: _id);

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final phone = MediaQuery.sizeOf(context).width < 720;
    final Widget panel = switch (widget.tab) {
      ClassTab.stream => StreamTab(klass: widget.klass, onOpenAssignment: (id) => widget.onNavigate(ClassTab.assignments, id)),
      ClassTab.assignments => AssignmentsTab(
        klass: widget.klass,
        openId: widget.assignmentId,
        onOpen: (id) => widget.onNavigate(ClassTab.assignments, id),
        autoMarkId: widget.autoMarkId,
        onAutoMarkHandled: widget.onAutoMarkHandled,
      ),
      ClassTab.students => StudentsTab(klass: widget.klass, onInvite: _invite),
      ClassTab.attendance => BlocProvider.value(
        value: _attendance,
        child: AttendanceTab(klass: widget.klass),
      ),
      ClassTab.marks => MarksTab(klass: widget.klass),
      ClassTab.materials => BlocProvider.value(
        value: _materials,
        child: MaterialsTab(klass: widget.klass),
      ),
    };
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _stream),
        BlocProvider.value(value: _assignments),
        BlocProvider.value(value: _students),
        BlocProvider.value(value: _marks),
      ],
      child: Container(
        constraints: const BoxConstraints(minHeight: 480),
        padding: phone ? const EdgeInsets.fromLTRB(16, 20, 16, 20) : const EdgeInsets.fromLTRB(28, 26, 28, 28),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: tk.rule),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClassHeader(
              klass: widget.klass,
              tab: widget.tab,
              onTab: (t) => widget.onNavigate(t, null),
              onInvite: _invite,
              onNewAssignment: () => context.go('/assignments/new?class=$_id'),
              onEdit: widget.onEdit,
              onArchive: widget.onArchive,
              onDelete: widget.onDelete,
            ),
            PanelSwitcher(
              child: KeyedSubtree(key: ValueKey(widget.tab), child: panel),
            ),
          ],
        ),
      ),
    );
  }
}
