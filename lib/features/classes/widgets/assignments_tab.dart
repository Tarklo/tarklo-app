import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignments_cubit.dart';
import '../state/classes_logic.dart';
import '../state/classes_text.dart';
import '../state/load_status.dart';
import 'assignment_detail.dart';
import 'common.dart';
import 'marking_drawer.dart';

/// Assignments grouped To mark / Coming up / Done / Drafts, each with its hand-in bar.
/// [openId] is the one opened (it lives in the URL). [autoMarkId] opens Folio's marking drawer
/// once for a deep link from Today ("Start marking").
class AssignmentsTab extends StatefulWidget {
  const AssignmentsTab({super.key, required this.klass, required this.openId, required this.onOpen, this.autoMarkId, this.onAutoMarkHandled});

  final ClassSummary klass;
  final int? openId;
  final ValueChanged<int?> onOpen;
  final int? autoMarkId;
  final VoidCallback? onAutoMarkHandled;

  @override
  State<AssignmentsTab> createState() => _AssignmentsTabState();
}

class _AssignmentsTabState extends State<AssignmentsTab> {
  late final int? _scrollTo = widget.openId;
  int? _flashId;
  int _flashTick = 0;

  @override
  void initState() {
    super.initState();
    if (widget.openId != null) context.read<AssignmentsCubit>().ensureDetail(widget.openId!);
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeAutoMark());
  }

  @override
  void didUpdateWidget(covariant AssignmentsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.openId != null && widget.openId != oldWidget.openId) context.read<AssignmentsCubit>().ensureDetail(widget.openId!);
  }

  void _maybeAutoMark() {
    if (!mounted || widget.autoMarkId == null) return;
    final state = context.read<AssignmentsCubit>().state;
    if (state.status == LoadStatus.loading) return;
    widget.onAutoMarkHandled?.call();
    final a = state.byId(widget.autoMarkId);
    if (a != null && a.toMark > 0 && a.status != AssignmentStatus.draft) _mark(a);
  }

  Future<void> _mark(AssignmentSummary a) async {
    final saved = await openMarkingDrawer(context, assignment: a, classId: widget.klass.id);
    if (!mounted || saved == 0) return;
    setState(() {
      _flashId = a.id;
      _flashTick++;
    });
    TkToast.show(context, context.t.classes.assignments.marksSaved(n: saved, title: a.title));
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AssignmentsCubit>();
    return BlocConsumer<AssignmentsCubit, AssignmentsState>(
      listenWhen: (a, b) => a.status != b.status,
      listener: (context, state) => _maybeAutoMark(),
      builder: (context, state) {
        switch (state.status) {
          case LoadStatus.loading:
            return TkLoading(label: context.t.classes.assignments.loading);
          case LoadStatus.error:
            return TkErrorState(message: state.error ?? '', onRetry: cubit.load);
          case LoadStatus.loaded:
            break;
        }
        if (state.items.isEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              RevealNotice(message: state.notice, onDismiss: cubit.dismissNotice),
              TkEmptyState(
                art: Icon(LucideIcons.clipboardList, size: 28, color: context.tk.inkMuted),
                title: context.t.classes.assignments.noneTitle,
                body: context.t.classes.assignments.noneBody,
                action: TkButton(
                  label: context.t.classes.header.newAssignment,
                  icon: LucideIcons.plus,
                  variant: TkButtonVariant.outline,
                  onPressed: () => context.go('/assignments/new?class=${widget.klass.id}'),
                ),
              ),
            ],
          );
        }
        final groups = groupAssignments(state.items);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RevealNotice(message: state.notice, onDismiss: cubit.dismissNotice),
            for (var g = 0; g < groups.length; g++) ...[
              Padding(
                padding: EdgeInsets.only(top: g == 0 ? 0 : 18, bottom: 8),
                child: GroupLabel(groups[g].$1.label, count: groups[g].$2.length),
              ),
              for (final a in groups[g].$2)
                AssignmentRow(
                  key: ValueKey(a.id),
                  summary: a,
                  klass: widget.klass,
                  open: a.id == widget.openId,
                  scrollIntoView: a.id == _scrollTo,
                  flashTick: a.id == _flashId ? _flashTick : 0,
                  onToggle: () => widget.onOpen(a.id == widget.openId ? null : a.id),
                  onMark: () => _mark(a),
                ),
            ],
          ],
        );
      },
    );
  }
}

/// One assignment: icon, title and meta, hand-in bar, status, Mark with Folio and the chevron.
/// Opens into [AssignmentDetailPanel]. Flashes mint when [flashTick] changes (marks saved).
class AssignmentRow extends StatefulWidget {
  const AssignmentRow({
    super.key,
    required this.summary,
    required this.klass,
    required this.open,
    required this.onToggle,
    required this.onMark,
    this.scrollIntoView = false,
    this.flashTick = 0,
  });

  final AssignmentSummary summary;
  final ClassSummary klass;
  final bool open;
  final VoidCallback onToggle;
  final VoidCallback onMark;
  final bool scrollIntoView;
  final int flashTick;

  @override
  State<AssignmentRow> createState() => _AssignmentRowState();
}

class _AssignmentRowState extends State<AssignmentRow> with SingleTickerProviderStateMixin {
  late final AnimationController _flash = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400), value: 1);
  bool _hover = false;

  @override
  void initState() {
    super.initState();
    if (widget.scrollIntoView) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) Scrollable.ensureVisible(context, alignment: .1, duration: TkMotion.of(context, const Duration(milliseconds: 420)), curve: TkMotion.easeOut);
      });
    }
  }

  @override
  void didUpdateWidget(covariant AssignmentRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.flashTick != oldWidget.flashTick && widget.flashTick > 0 && !TkMotion.reduced(context)) _flash.forward(from: 0);
  }

  @override
  void dispose() {
    _flash.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final a = widget.summary;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedBuilder(
        animation: _flash,
        builder: (context, child) {
          final t = _flash.value;
          final on = t < 1 ? (t < .3 ? 1.0 : 1 - (t - .3) / .7) : 0.0;
          final base = widget.open || _hover ? tk.ruleStrong : tk.rule;
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: tk.paperRaised,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Color.lerp(base, tk.mintInk, on)!, width: 1.5),
              boxShadow: on > 0 ? [BoxShadow(color: tk.mintSoft.withValues(alpha: on), spreadRadius: 4)] : null,
            ),
            child: child,
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TkPressable(
              onTap: widget.onToggle,
              semanticLabel: context.t.classes.assignments.rowLabel(
                title: a.title,
                status: _statusWords(context, a),
                action: widget.open ? context.t.classes.assignments.close : context.t.classes.assignments.open,
              ),
              pressScale: .995,
              focusRadius: 18,
              builder: (context, s) => LayoutBuilder(builder: (context, c) => c.maxWidth < 820 ? _narrow(context) : _wide(context)),
            ),
            SmoothSize(
              duration: TkMotion.of(context, const Duration(milliseconds: 280)),
              curve: TkMotion.easeOut,
              alignment: Alignment.topCenter,
              child: widget.open
                  ? LayoutBuilder(
                      builder: (context, c) => Padding(
                        padding: EdgeInsets.fromLTRB(c.maxWidth < 820 ? 16 : 70, 0, 16, 16),
                        child: AssignmentDetailPanel(summary: a, klass: widget.klass, onMark: widget.onMark),
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }

  static String _statusWords(BuildContext context, AssignmentSummary a) => switch (a.status) {
    AssignmentStatus.draft => context.t.classes.assignments.draft,
    AssignmentStatus.comingUp => dueInLabel(a.dueAt),
    AssignmentStatus.toMark => context.t.classes.cards.toMark(n: a.toMark),
    AssignmentStatus.done => context.t.classes.cards.allMarked,
  };

  Widget _icon(BuildContext context) {
    final tk = context.tk;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(12)),
      child: Icon(a.status == AssignmentStatus.draft ? LucideIcons.filePen : LucideIcons.clipboardList, size: 20, color: tk.inkMuted),
    );
  }

  AssignmentSummary get a => widget.summary;

  Widget _titleBlock(BuildContext context) {
    final tk = context.tk;
    final due = context.t.classes.format.due;
    final meta = [a.kind.text, a.dueAt == null ? due.none : due.on(date: tkDate(a.dueAt!)), classesMarks(a.points), typeMixLabel(a.typeMix)].join(' · ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          a.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
        ),
        const SizedBox(height: 2),
        Text(meta, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
      ],
    );
  }

  Widget _chevron(BuildContext context) => AnimatedRotation(
    turns: widget.open ? .5 : 0,
    duration: TkMotion.of(context, const Duration(milliseconds: 240)),
    curve: TkMotion.easeOut,
    child: Icon(LucideIcons.chevronDown, size: 18, color: context.tk.inkMuted),
  );

  Widget _status(BuildContext context) {
    final l = context.t.classes.assignments;
    final pill = switch (a.status) {
      AssignmentStatus.draft => TkPill(label: l.draft, icon: LucideIcons.filePen),
      AssignmentStatus.comingUp => TkPill(label: dueInLabel(a.dueAt), icon: LucideIcons.calendar),
      AssignmentStatus.toMark => TkPill(
        label: context.t.classes.cards.toMark(n: a.toMark),
        icon: LucideIcons.penLine,
        tone: TkTone.coral,
      ),
      AssignmentStatus.done when a.handedIn == 0 => TkPill(label: l.nothingIn, icon: LucideIcons.circleDashed),
      AssignmentStatus.done when a.released >= a.handedIn => TkPill(label: l.released, icon: LucideIcons.check, tone: TkTone.mint),
      AssignmentStatus.done => TkPill(label: context.t.classes.cards.allMarked, icon: LucideIcons.check, tone: TkTone.mint),
    };
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.end,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        pill,
        if (a.status == AssignmentStatus.toMark && a.toMark > 0) FolioButton(label: l.markWithFolio, onPressed: widget.onMark),
      ],
    );
  }

  Widget _wide(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Row(
        children: [
          _icon(context),
          const SizedBox(width: 14),
          Expanded(child: _titleBlock(context)),
          const SizedBox(width: 14),
          SizedBox(width: 180, child: HandInBar(summary: a)),
          const SizedBox(width: 14),
          SizedBox(
            width: 290,
            child: Align(alignment: Alignment.centerRight, child: _status(context)),
          ),
          const SizedBox(width: 14),
          _chevron(context),
        ],
      ),
    );
  }

  Widget _narrow(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _icon(context),
              const SizedBox(width: 12),
              Expanded(child: _titleBlock(context)),
              const SizedBox(width: 8),
              _chevron(context),
            ],
          ),
          const SizedBox(height: 12),
          HandInBar(summary: a),
          const SizedBox(height: 10),
          Align(alignment: Alignment.centerLeft, child: _status(context)),
        ],
      ),
    );
  }
}

/// "12 of 14 handed in · 2 late · 1 missing" over a bar that draws in once.
class HandInBar extends StatelessWidget {
  const HandInBar({super.key, required this.summary});

  final AssignmentSummary summary;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final a = summary;
    if (a.status == AssignmentStatus.draft) {
      return Text(context.t.classes.assignments.notAssigned, style: TkType.sans(fontSize: 12, color: tk.inkMuted));
    }
    final l = context.t.classes.assignments;
    final (before, after) = around((v) => l.handedIn(count: v, total: a.studentCount));
    final value = a.studentCount == 0 ? 0.0 : a.handedIn / a.studentCount;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TkMeter(value: value),
        const SizedBox(height: 6),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: before),
              TextSpan(
                text: '${a.handedIn}',
                style: TkType.mono(fontSize: 12, color: tk.ink),
              ),
              TextSpan(text: after),
              if (a.late > 0) TextSpan(text: ' · ${l.late(n: a.late)}'),
              if (a.missing > 0) TextSpan(text: ' · ${l.missing(n: a.missing)}'),
            ],
          ),
          style: TkType.sans(fontSize: 12, color: tk.inkMuted),
        ),
      ],
    );
  }
}
