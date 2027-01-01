import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/folio_cubit.dart';
import '../state/folio_models.dart';
import '../state/folio_text.dart';
import 'folio_bits.dart';
import 'folio_popover.dart';

enum _Kind { root, classes, students, assignments, documents }

class _Step {
  const _Step(this.kind, {this.target, this.cls});

  final _Kind kind;

  /// What a class step is choosing for: the class itself, one of its students or assignments.
  final ContextChipKind? target;
  final ClassSummary? cls;
}

/// The + menu in the composer. Steps, not popups: choosing "A student" slides to the classes,
/// then to that class's students, with Back at the top of each step.
class ContextPicker extends StatefulWidget {
  const ContextPicker({super.key, required this.onPick, required this.onUpload});

  final ValueChanged<ContextChip> onPick;
  final VoidCallback onUpload;

  @override
  State<ContextPicker> createState() => _ContextPickerState();
}

class _ContextPickerState extends State<ContextPicker> {
  final List<_Step> _stack = [const _Step(_Kind.root)];
  bool _forward = true;
  Future<Object>? _future;

  _Step get _step => _stack.last;

  void _go(_Step step) {
    setState(() {
      _forward = true;
      _stack.add(step);
      _future = _load(step);
    });
  }

  void _back() {
    if (_stack.length == 1) return;
    setState(() {
      _forward = false;
      _stack.removeLast();
      _future = _load(_step);
    });
  }

  Future<Object>? _load(_Step step) {
    final cubit = context.read<FolioCubit>();
    return switch (step.kind) {
      _Kind.classes => cubit.classes(),
      _Kind.students => cubit.students(step.cls!.id),
      _Kind.assignments => cubit.assignments(step.cls!.id),
      _ => null,
    };
  }

  void _retry() => setState(() => _future = _load(_step));

  @override
  Widget build(BuildContext context) {
    final added = context.select((FolioCubit c) => c.state.context);
    bool has(ContextChipKind kind, String id) => added.any((c) => c.kind == kind && c.id == id);
    final dir = _forward ? 1.0 : -1.0;
    final key = ValueKey('${_stack.length}-${_step.kind}-${_step.cls?.id}');
    return AnimatedSize(
      duration: sizeDuration(context, const Duration(milliseconds: 240)),
      curve: TkMotion.easeOut,
      alignment: Alignment.bottomLeft,
      child: AnimatedSwitcher(
        duration: TkMotion.of(context, const Duration(milliseconds: 240)),
        reverseDuration: TkMotion.of(context, const Duration(milliseconds: 140)),
        layoutBuilder: (current, previous) => Stack(alignment: Alignment.bottomLeft, children: [...previous, ?current]),
        transitionBuilder: (child, anim) {
          final incoming = child.key == key;
          return AnimatedBuilder(
            animation: anim,
            builder: (context, c) => Opacity(
              opacity: anim.value,
              // Slides 16px in the direction of travel; back slides the other way.
              child: Transform.translate(offset: Offset((incoming ? 1 : -1) * dir * 16 * (1 - anim.value), 0), child: c),
            ),
            child: child,
          );
        },
        child: KeyedSubtree(key: key, child: _body(context, has)),
      ),
    );
  }

  Widget _body(BuildContext context, bool Function(ContextChipKind, String) has) {
    final step = _step;
    final l = context.t.folio.picker;
    final errors = context.t.folio.errors;
    switch (step.kind) {
      case _Kind.root:
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Stagger(index: 0, child: _next(l.aClass, LucideIcons.usersRound, () => _go(const _Step(_Kind.classes, target: ContextChipKind.classroom)))),
            _Stagger(index: 1, child: _next(l.aStudent, LucideIcons.userRound, () => _go(const _Step(_Kind.classes, target: ContextChipKind.student)))),
            _Stagger(index: 2, child: _next(l.anAssignment, LucideIcons.clipboardList, () => _go(const _Step(_Kind.classes, target: ContextChipKind.assignment)))),
            _Stagger(index: 3, child: _next(l.aDocument, LucideIcons.paperclip, () => _go(const _Step(_Kind.documents)))),
          ],
        );
      case _Kind.classes:
        final title = switch (step.target) {
          ContextChipKind.student => l.pickClassForStudent,
          ContextChipKind.assignment => l.pickClassForAssignment,
          _ => l.pickClass,
        };
        return _list<List<ClassSummary>>(
          title: title,
          empty: l.noClasses,
          error: errors.classesLoad,
          rows: (classes) => [
            for (final c in classes)
              step.target == ContextChipKind.classroom
                  ? FolioPopoverRow(
                      label: c.name,
                      subtitle: _classLine(c),
                      icon: LucideIcons.usersRound,
                      checked: has(ContextChipKind.classroom, '${c.id}'),
                      onTap: () => widget.onPick(ContextChip(kind: ContextChipKind.classroom, id: '${c.id}', label: c.name)),
                    )
                  : _next(
                      c.name,
                      LucideIcons.usersRound,
                      () => _go(_Step(step.target == ContextChipKind.student ? _Kind.students : _Kind.assignments, cls: c)),
                      subtitle: _classLine(c),
                    ),
          ],
        );
      case _Kind.students:
        final cls = step.cls!;
        return _list<List<ClassStudent>>(
          title: l.studentsIn(name: cls.name),
          empty: l.noStudents(name: cls.name),
          error: errors.studentsLoad,
          rows: (students) => [
            for (final s in students)
              FolioPopoverRow(
                label: s.student.name,
                subtitle: s.rollNo.isEmpty ? null : l.rollNo(rollNo: s.rollNo),
                leading: TkAvatar(initials: s.student.initials.isEmpty ? initialsOf(s.student.name) : s.student.initials, seed: s.student.id, size: 26),
                checked: has(ContextChipKind.student, s.student.id),
                onTap: () => widget.onPick(ContextChip(kind: ContextChipKind.student, id: s.student.id, label: s.student.name)),
              ),
          ],
        );
      case _Kind.assignments:
        final cls = step.cls!;
        return _list<List<AssignmentSummary>>(
          title: l.assignmentsIn(name: cls.name),
          empty: l.noAssignments(name: cls.name),
          error: errors.assignmentsLoad,
          rows: (list) => [
            for (final a in list)
              FolioPopoverRow(
                label: a.title,
                subtitle: a.status == AssignmentStatus.draft ? l.draft : folioDue(a.dueAt),
                icon: LucideIcons.clipboardList,
                checked: has(ContextChipKind.assignment, '${a.id}'),
                onTap: () => widget.onPick(ContextChip(kind: ContextChipKind.assignment, id: '${a.id}', label: a.title)),
              ),
          ],
        );
      case _Kind.documents:
        final docs = context.select((FolioCubit c) => c.state.docs);
        final tk = context.tk;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _header(l.documents),
            if (docs.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
                child: Text(l.noDocuments, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
              )
            else
              _scroll([
                for (final d in docs)
                  FolioPopoverRow(
                    label: d.name,
                    subtitle: formatBytes(d.sizeBytes),
                    icon: LucideIcons.fileText,
                    checked: has(ContextChipKind.document, '${d.id}'),
                    onTap: () => widget.onPick(ContextChip(kind: ContextChipKind.document, id: '${d.id}', label: d.name)),
                  ),
              ]),
            Divider(height: 9, color: tk.rule, indent: 6, endIndent: 6),
            FolioPopoverRow(label: l.uploadFile, icon: LucideIcons.upload, onTap: widget.onUpload),
          ],
        );
    }
  }

  String _classLine(ClassSummary c) => [if (c.subject.isNotEmpty) c.subject, context.t.folio.picker.students(n: c.studentCount)].join(' · ');

  Widget _next(String label, IconData icon, VoidCallback onTap, {String? subtitle}) {
    final tk = context.tk;
    return FolioPopoverRow(
      label: label,
      subtitle: subtitle,
      icon: icon,
      trailing: Icon(LucideIcons.chevronRight, size: 16, color: tk.inkMuted),
      onTap: onTap,
    );
  }

  Widget _header(String title) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          TkIconButton(icon: LucideIcons.chevronLeft, label: context.t.folio.picker.back, size: 30, onPressed: _back),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.ink),
            ),
          ),
        ],
      ),
    );
  }

  Widget _scroll(List<Widget> rows) => ConstrainedBox(
    constraints: const BoxConstraints(maxHeight: 300),
    child: SingleChildScrollView(
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: rows),
    ),
  );

  Widget _list<T extends List<Object>>({required String title, required String empty, required String error, required List<Widget> Function(T data) rows}) {
    final tk = context.tk;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _header(title),
        FutureBuilder<Object>(
          future: _future,
          builder: (context, snap) {
            if (snap.hasError) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(error, style: TkType.sans(fontSize: 13, color: tk.danger)),
                    const SizedBox(height: 6),
                    TkLink(label: context.t.folio.picker.tryAgain, onPressed: _retry, fontSize: 13),
                  ],
                ),
              );
            }
            if (!snap.hasData) return const TkLoading(padding: EdgeInsets.all(18));
            final data = snap.data as T;
            if (data.isEmpty) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(10, 4, 10, 8),
                child: Text(empty, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
              );
            }
            return _scroll(rows(data));
          },
        ),
      ],
    );
  }
}

/// Menu items follow each other in, 30ms apart.
class _Stagger extends StatelessWidget {
  const _Stagger({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final reduced = TkMotion.reduced(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: reduced ? 1 : 0, end: 1),
      duration: reduced ? Duration.zero : Duration(milliseconds: 220 + 30 * index + 40),
      curve: Interval((30 * index + 40) / (220 + 30 * index + 40), 1, curve: TkMotion.easeOut),
      builder: (context, v, c) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, -4 * (1 - v)), child: c),
      ),
      child: child,
    );
  }
}
