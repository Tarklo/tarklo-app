import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_text.dart';
import '../state/load_status.dart';
import '../state/students_cubit.dart';
import 'common.dart';

/// Students: search, then a table of roll no, name, average, on time, trend, flags and last seen,
/// with Report and Remove from class. Scrolls sideways inside its card when narrow.
class StudentsTab extends StatefulWidget {
  const StudentsTab({super.key, required this.klass, required this.onInvite});

  final ClassSummary klass;
  final VoidCallback onInvite;

  @override
  State<StudentsTab> createState() => _StudentsTabState();
}

class _StudentsTabState extends State<StudentsTab> {
  late final _search = TextEditingController(text: context.read<StudentsCubit>().state.query);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _remove(ClassStudent s) {
    final cubit = context.read<StudentsCubit>();
    TkToast.undo(context, context.t.classes.students.removed(student: s.student.name, name: widget.klass.name), () => cubit.undoRemove(s.student.id));
    cubit.remove(s.student.id);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.students;
    final state = context.watch<StudentsCubit>().state;
    final cubit = context.read<StudentsCubit>();
    switch (state.status) {
      case LoadStatus.loading:
        return TkLoading(label: l.loading);
      case LoadStatus.error:
        return TkErrorState(message: state.error ?? '', onRetry: cubit.load);
      case LoadStatus.loaded:
        break;
    }
    if (state.students.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RevealNotice(message: state.notice, onDismiss: cubit.dismissNotice),
          TkEmptyState(
            title: l.noneTitle,
            body: l.noneBody(name: widget.klass.name),
            action: Column(
              children: [
                if (widget.klass.joinCode.isNotEmpty) ...[JoinCodeBoxes(code: widget.klass.joinCode, boxWidth: 44, boxHeight: 52, fontSize: 24), const SizedBox(height: 16)],
                TkButton(label: context.t.classes.header.invite, icon: LucideIcons.userPlus, variant: TkButtonVariant.outline, onPressed: widget.onInvite),
              ],
            ),
          ),
        ],
      );
    }
    final rows = state.visible;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, c) {
            final search = TkSearchField(controller: _search, hint: l.searchHint, onChanged: cubit.search);
            final invite = TkButton(
              label: context.t.classes.header.invite,
              icon: LucideIcons.userPlus,
              variant: TkButtonVariant.outline,
              size: TkButtonSize.sm,
              onPressed: widget.onInvite,
            );
            if (c.maxWidth < 560) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  search,
                  const SizedBox(height: 10),
                  Align(alignment: Alignment.centerLeft, child: invite),
                ],
              );
            }
            return Row(
              children: [
                SizedBox(width: 280, child: search),
                const Spacer(),
                invite,
              ],
            );
          },
        ),
        const SizedBox(height: 14),
        RevealNotice(message: state.notice, onDismiss: cubit.dismissNotice),
        if (rows.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 30),
            child: Text(
              l.noMatch(query: state.query.trim()),
              textAlign: TextAlign.center,
              style: TkType.sans(fontSize: 15, color: tk.inkMuted),
            ),
          )
        else
          LayoutBuilder(
            builder: (context, c) {
              const minWidth = 1060.0;
              final width = math.max(c.maxWidth, minWidth);
              final table = SizedBox(
                width: width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _HeaderRow(),
                    for (var i = 0; i < rows.length; i++)
                      StaggerRise(
                        key: ValueKey(rows[i].student.id),
                        index: i,
                        child: _StudentRow(
                          student: rows[i],
                          query: state.query,
                          onReport: () => context.go('/reports?class=${widget.klass.id}&student=${rows[i].student.id}'),
                          onRemove: () => _remove(rows[i]),
                        ),
                      ),
                  ],
                ),
              );
              if (width <= c.maxWidth) return table;
              return Scrollbar(
                child: SingleChildScrollView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.only(bottom: 10), child: table),
              );
            },
          ),
      ],
    );
  }
}

/// Column widths: roll, student (flex), average, on time, trend, flags, last seen, actions.
const _cols = <double?>[56, null, 150, 84, 104, 190, 110, 168];

Widget _cells(List<Widget> children) => Row(
  children: [
    for (var i = 0; i < children.length; i++)
      if (_cols[i] == null) Expanded(child: children[i]) else SizedBox(width: _cols[i], child: children[i]),
  ],
);

class _HeaderRow extends StatelessWidget {
  const _HeaderRow();

  @override
  Widget build(BuildContext context) {
    final c = context.t.classes.students.cols;
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
      child: _cells([
        TkOverline(c.roll),
        TkOverline(c.student),
        TkOverline(c.average),
        TkOverline(c.onTime),
        TkOverline(c.trend),
        TkOverline(c.flags),
        TkOverline(c.lastSeen),
        const SizedBox.shrink(),
      ]),
    );
  }
}

class _StudentRow extends StatefulWidget {
  const _StudentRow({required this.student, required this.query, required this.onReport, required this.onRemove});

  final ClassStudent student;
  final String query;
  final VoidCallback onReport;
  final VoidCallback onRemove;

  @override
  State<_StudentRow> createState() => _StudentRowState();
}

class _StudentRowState extends State<_StudentRow> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = widget.student;
    final l = context.t.classes.students;
    final muted = TkType.sans(fontSize: 13, color: tk.inkMuted);
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: _hover ? tk.paperSunk : Colors.transparent,
          border: Border(top: BorderSide(color: tk.rule)),
        ),
        child: _cells([
          HighlightText(
            s.rollNo.isEmpty ? '–' : s.rollNo,
            query: widget.query,
            style: TkType.mono(fontSize: 13, color: tk.ink),
          ),
          Row(
            children: [
              TkAvatar(initials: s.student.initials, seed: s.student.id, size: 34),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HighlightText(
                      s.student.name,
                      query: widget.query,
                      style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
                    ),
                    if (s.email.isNotEmpty)
                      HighlightText(
                        s.email,
                        query: widget.query,
                        style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          s.average == null
              ? Text(l.noMarks, style: muted)
              : Row(
                  children: [
                    TkMeter(value: s.average! / 100, width: 72),
                    const SizedBox(width: 8),
                    Text(tkPct(s.average), style: TkType.mono(fontSize: 13, color: tk.ink)),
                  ],
                ),
          Text(tkPct(s.onTimeRate), style: s.onTimeRate == null ? muted : TkType.mono(fontSize: 13, color: tk.ink)),
          Align(
            alignment: Alignment.centerLeft,
            child: s.trend.length < 2 ? Text('–', style: muted) : TrendSparkline(values: s.trend),
          ),
          s.flags.isEmpty ? const SizedBox.shrink() : Wrap(spacing: 4, runSpacing: 4, children: [for (final f in s.flags) _FlagPill(flag: f)]),
          Text(s.lastSeenAt == null ? l.notYet : classesAgo(s.lastSeenAt!), style: muted),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TkButton(label: l.report, icon: LucideIcons.chartLine, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: widget.onReport),
                const SizedBox(width: 4),
                TkMenu(
                  width: 220,
                  items: [TkMenuItem(label: l.removeFromClass, icon: LucideIcons.userMinus, danger: true, onTap: widget.onRemove)],
                  builder: (context, open, isOpen) => TkIconButton(
                    icon: LucideIcons.ellipsis,
                    label: l.options(name: s.student.name),
                    active: isOpen,
                    onPressed: open,
                  ),
                ),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}

class _FlagPill extends StatelessWidget {
  const _FlagPill({required this.flag});

  final StudentFlag flag;

  @override
  Widget build(BuildContext context) => switch (flag) {
    StudentFlag.missing => TkPill(label: context.t.classes.students.flagMissing, icon: LucideIcons.circleAlert, tone: TkTone.coral),
    StudentFlag.late => TkPill(label: context.t.classes.students.flagLate, icon: LucideIcons.clock),
    StudentFlag.dropping => TkPill(label: context.t.classes.students.flagDropping, icon: LucideIcons.trendingDown, tone: TkTone.coral),
  };
}

/// Up to four percents, oldest first, as a cobalt line (90 × 26).
class TrendSparkline extends StatelessWidget {
  const TrendSparkline({super.key, required this.values, this.width = 90, this.height = 26});

  final List<double> values;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final v = values.length > 4 ? values.sublist(values.length - 4) : values;
    return Semantics(
      label: context.t.classes.students.trendLabel(values: v.map((x) => '${x.round()}%').join(', ')),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: TkMotion.reduced(context) ? 1 : 0, end: 1),
        duration: TkMotion.of(context, const Duration(milliseconds: 700)),
        curve: TkMotion.easeOut,
        builder: (context, t, _) => CustomPaint(
          size: Size(width, height),
          painter: _SparkPainter(values: v, color: context.tk.cobalt, progress: t),
        ),
      ),
    );
  }
}

class _SparkPainter extends CustomPainter {
  _SparkPainter({required this.values, required this.color, required this.progress});

  final List<double> values;
  final Color color;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;
    final lo = values.reduce(math.min) - 8, hi = values.reduce(math.max) + 8;
    final span = (hi - lo) == 0 ? 1 : hi - lo;
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = 4 + i * (size.width - 8) / (values.length - 1);
      final y = size.height - 3 - (values[i] - lo) / span * (size.height - 6);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.75
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final m in path.computeMetrics()) {
      canvas.drawPath(m.extractPath(0, m.length * progress), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _SparkPainter old) => old.values != values || old.color != color || old.progress != progress;
}
