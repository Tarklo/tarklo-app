import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignments_cubit.dart';
import '../state/classes_logic.dart';
import '../state/classes_text.dart';
import 'common.dart';
import 'hand_in_drawer.dart';

/// An opened assignment: a chip per student (in, late, missing, not in, with the score), and
/// Remind, Release marks, Review marks and Delete. A draft offers Assign with a due date.
class AssignmentDetailPanel extends StatelessWidget {
  const AssignmentDetailPanel({super.key, required this.summary, required this.klass, required this.onMark});

  final AssignmentSummary summary;
  final ClassSummary klass;
  final VoidCallback onMark;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cubit = context.read<AssignmentsCubit>();
    final detail = context.select<AssignmentsCubit, AssignmentDetail?>((c) => c.state.details[summary.id]);
    final error = context.select<AssignmentsCubit, String?>((c) => c.state.detailErrors[summary.id]);
    final reminded = context.select<AssignmentsCubit, Set<String>>((c) => c.state.reminded[summary.id] ?? const {});
    final Widget body;
    if (error != null) {
      body = Row(
        children: [
          Icon(LucideIcons.circleAlert, size: 16, color: tk.danger),
          const SizedBox(width: 8),
          Expanded(
            child: Text(error, style: TkType.sans(fontSize: 14, color: tk.ink)),
          ),
          TkButton(
            label: context.t.classes.assignment.detail.tryAgain,
            icon: LucideIcons.refreshCw,
            variant: TkButtonVariant.outline,
            size: TkButtonSize.sm,
            onPressed: () => cubit.ensureDetail(summary.id, force: true),
          ),
        ],
      );
    } else if (detail == null) {
      body = const TkLoading(padding: EdgeInsets.all(16));
    } else if (summary.status == AssignmentStatus.draft) {
      body = _AssignDraft(summary: summary, detail: detail, klass: klass);
    } else {
      final late = lateWorkLabel(detail);
      final anyIn = detail.students.any((s) => s.status == SubmissionStatus.handedIn || s.status == SubmissionStatus.late);
      final muted = TkType.sans(fontSize: 13, color: tk.inkMuted);
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TkPill(label: detail.kind.text, icon: LucideIcons.clipboardList),
              if (late != null)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.clock, size: 14, color: tk.inkMuted),
                    const SizedBox(width: 5),
                    Text(late, style: muted),
                  ],
                ),
              if (anyIn) Text(context.t.classes.assignment.detail.openName, style: muted),
            ],
          ),
          const SizedBox(height: 10),
          if (detail.students.isEmpty)
            Text(
              context.t.classes.assignment.detail.noStudents(name: klass.name),
              style: TkType.sans(fontSize: 14, color: tk.inkMuted),
            )
          else
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final s in detail.students)
                  StudentChip(
                    student: s,
                    points: detail.points,
                    reminded: reminded.contains(s.student.id),
                    onTap: s.status == SubmissionStatus.handedIn || s.status == SubmissionStatus.late
                        ? () => openHandInDrawer(context, assignment: detail, student: s, classId: klass.id)
                        : null,
                  ),
              ],
            ),
          const SizedBox(height: 14),
          _Actions(summary: summary, detail: detail, onMark: onMark),
        ],
      );
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tk.rule)),
      ),
      child: body,
    );
  }
}

class _Actions extends StatefulWidget {
  const _Actions({required this.summary, required this.detail, required this.onMark});

  final AssignmentSummary summary;
  final AssignmentDetail detail;
  final VoidCallback onMark;

  @override
  State<_Actions> createState() => _ActionsState();
}

class _ActionsState extends State<_Actions> {
  bool _reminding = false;
  bool _releasing = false;

  Future<void> _remind() async {
    setState(() => _reminding = true);
    final count = await context.read<AssignmentsCubit>().remind(widget.summary.id);
    if (!mounted) return;
    setState(() => _reminding = false);
    if (count != null) TkToast.show(context, context.t.classes.folio.reminded(n: count), icon: LucideIcons.bellRing);
  }

  Future<void> _release() async {
    setState(() => _releasing = true);
    final count = await context.read<AssignmentsCubit>().release(widget.summary.id);
    if (!mounted) return;
    setState(() => _releasing = false);
    if (count != null) TkToast.show(context, count == 0 ? context.t.classes.assignment.detail.noNewMarks : context.t.classes.assignment.detail.releasedTo(n: count));
  }

  void _delete() {
    final cubit = context.read<AssignmentsCubit>();
    final id = widget.summary.id;
    TkToast.undo(context, context.t.classes.assignment.detail.deleted(title: widget.summary.title), () => cubit.undoDelete(id));
    cubit.delete(id);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.assignment.detail;
    final s = widget.summary;
    final notIn = widget.detail.students.where((x) => x.status == SubmissionStatus.none || x.status == SubmissionStatus.missing).length;
    final releasable = releasableCount(widget.detail);
    final released = widget.detail.students.where((x) => x.released).length;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (notIn > 0)
          TkButton(
            label: l.remind(n: notIn),
            icon: LucideIcons.bellRing,
            variant: TkButtonVariant.outline,
            size: TkButtonSize.sm,
            busy: _reminding,
            busyLabel: l.reminding,
            onPressed: _remind,
          ),
        if (releasable > 0)
          TkButton(
            label: l.release(n: releasable),
            icon: LucideIcons.send,
            variant: TkButtonVariant.outline,
            size: TkButtonSize.sm,
            busy: _releasing,
            busyLabel: l.releasing,
            onPressed: _release,
          )
        else if (released > 0)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.check, size: 16, color: tk.mintInk),
              const SizedBox(width: 6),
              Text(
                l.marksReleasedTo(n: released),
                style: TkType.sans(fontSize: 13, color: tk.inkMuted),
              ),
            ],
          ),
        if (s.status == AssignmentStatus.done && s.handedIn > 0)
          TkButton(label: l.review, icon: LucideIcons.penLine, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: widget.onMark),
        TkMenu(
          width: 220,
          alignRight: false,
          items: [TkMenuItem(label: l.delete, icon: LucideIcons.trash2, danger: true, onTap: _delete)],
          builder: (context, open, isOpen) => TkIconButton(icon: LucideIcons.ellipsis, label: l.options, active: isOpen, onPressed: open),
        ),
      ],
    );
  }
}

/// One student's hand-in: name, then the score, or a word for what's missing.
class StudentChip extends StatelessWidget {
  const StudentChip({super.key, required this.student, required this.points, this.reminded = false, this.onTap});

  final AssignmentStudent student;
  final int points;
  final bool reminded;

  /// Opens the hand-in (only for students who handed in).
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.assignment.chip;
    final s = student;
    final handedIn = s.status == SubmissionStatus.handedIn || s.status == SubmissionStatus.late;
    final marked = handedIn && s.score != null && s.toMark == 0;
    final (Color bg, Color fg, Color? border, String? word) = switch (s.status) {
      SubmissionStatus.missing => (Colors.transparent, tk.inkMuted, tk.ruleStrong, l.missing),
      SubmissionStatus.none => (Colors.transparent, tk.inkMuted, tk.rule, l.notIn),
      _ when marked => (tk.mintSoft, tk.mintInk, null, null),
      _ => (tk.coralSoft, tk.coralInk, null, l.toMark),
    };
    final name = firstName(s.student.name);
    final tip = [
      s.student.name,
      switch (s.status) {
        SubmissionStatus.handedIn => l.handedIn,
        SubmissionStatus.late => l.handedInLate,
        SubmissionStatus.missing => l.missing,
        SubmissionStatus.none => l.notHandedIn,
      },
      if (marked) l.scoreOf(score: tkMarks(s.score!), points: points) else if (handedIn) l.toMark,
      if (s.released) l.released,
      if (reminded) l.reminded,
    ].join(' · ');
    Widget chip(bool hovered) => Container(
      padding: const EdgeInsets.fromLTRB(4, 4, 10, 4),
      decoration: BoxDecoration(
        color: bg == Colors.transparent ? null : bg,
        borderRadius: BorderRadius.circular(TkSize.radiusPill),
        border: hovered ? Border.all(color: tk.ruleStrong) : (border == null ? null : Border.all(color: border)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: tk.paperRaised, shape: BoxShape.circle),
            child: Text(
              s.student.initials,
              style: TkType.sans(fontSize: 9, fontWeight: FontWeight.w700, color: tk.inkMuted),
            ),
          ),
          const SizedBox(width: 6),
          if (marked) ...[Icon(LucideIcons.check, size: 13, color: fg), const SizedBox(width: 4)],
          if (!marked && handedIn) ...[Icon(LucideIcons.penLine, size: 13, color: fg), const SizedBox(width: 4)],
          Text(
            name,
            style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: marked || handedIn ? fg : tk.ink),
          ),
          const SizedBox(width: 6),
          if (marked) Text('${tkMarks(s.score!)}/$points', style: TkType.mono(fontSize: 12, color: fg)) else Text(word!, style: TkType.sans(fontSize: 12, color: fg)),
          if (s.status == SubmissionStatus.late) ...[const SizedBox(width: 4), Icon(LucideIcons.clock, size: 13, color: fg)],
          if (reminded) ...[const SizedBox(width: 4), Icon(LucideIcons.bellRing, size: 13, color: fg)],
        ],
      ),
    );
    return Tooltip(
      message: tip,
      waitDuration: const Duration(milliseconds: 400),
      child: onTap == null
          ? Semantics(
              label: tip,
              child: ExcludeSemantics(child: chip(false)),
            )
          : TkPressable(
              onTap: onTap,
              semanticLabel: l.openAnswers(tip: tip),
              pressScale: .97,
              builder: (context, st) => ExcludeSemantics(child: chip(st.hovered)),
            ),
    );
  }
}

/// A draft: pick a due date and assign it to the class.
class _AssignDraft extends StatefulWidget {
  const _AssignDraft({required this.summary, required this.detail, required this.klass});

  final AssignmentSummary summary;
  final AssignmentDetail detail;
  final ClassSummary klass;

  @override
  State<_AssignDraft> createState() => _AssignDraftState();
}

class _AssignDraftState extends State<_AssignDraft> {
  late final List<(String, DateTime)> _presets = [
    if (widget.detail.dueAt != null && widget.detail.dueAt!.isAfter(DateTime.now())) (context.t.classes.assignment.draft.asSet, widget.detail.dueAt!),
    ...duePresets(),
  ];
  late DateTime _due = _presets.first.$2;
  bool _busy = false;
  String? _error;

  Future<void> _assign() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final error = await context.read<AssignmentsCubit>().assign(widget.summary.id, _due);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = error;
    });
    if (error == null) TkToast.show(context, context.t.classes.assignment.draft.assigned(name: widget.klass.name, date: tkDate(_due)));
  }

  void _delete() {
    final cubit = context.read<AssignmentsCubit>();
    final id = widget.summary.id;
    TkToast.undo(context, context.t.classes.assignment.draft.deleted, () => cubit.undoDelete(id));
    cubit.delete(id);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.assignment.draft;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l.hint(name: widget.klass.name),
          style: TkType.sans(fontSize: 14, color: tk.inkMuted),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (label, at) in _presets)
              TkChoiceChip(
                label: label,
                icon: LucideIcons.calendar,
                selected: at == _due,
                onTap: () => setState(() => _due = at),
                trailing: Text('${tkDate(at)}, ${tkTime(at)}', style: TkType.mono(fontSize: 12, color: at == _due ? tk.cobalt : tk.inkMuted)),
              ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TkButton(
              label: l.assign(name: widget.klass.name),
              icon: LucideIcons.send,
              variant: TkButtonVariant.outline,
              size: TkButtonSize.sm,
              busy: _busy,
              busyLabel: l.assigning,
              onPressed: _assign,
            ),
            TkMenu(
              width: 200,
              alignRight: false,
              items: [TkMenuItem(label: l.delete, icon: LucideIcons.trash2, danger: true, onTap: _delete)],
              builder: (context, open, isOpen) => TkIconButton(icon: LucideIcons.ellipsis, label: l.options, active: isOpen, onPressed: open),
            ),
          ],
        ),
        SmoothSize(
          duration: TkMotion.of(context, TkMotion.field),
          alignment: Alignment.topLeft,
          child: _error == null
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    children: [
                      Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(_error!, style: TkType.sans(fontSize: 13, color: tk.danger)),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}
