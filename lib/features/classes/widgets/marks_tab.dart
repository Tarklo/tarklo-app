import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_logic.dart';
import '../state/classes_text.dart';
import '../state/file_saver.dart';
import '../state/load_status.dart';
import '../state/marks_cubit.dart';
import 'common.dart';

/// Marks: a cobalt-scale grid (darker = higher), Percent / Marks, the class average row and
/// Export to a CSV spreadsheet.
class MarksTab extends StatefulWidget {
  const MarksTab({super.key, required this.klass});

  final ClassSummary klass;

  @override
  State<MarksTab> createState() => _MarksTabState();
}

class _MarksTabState extends State<MarksTab> {
  bool _exporting = false;
  bool _exported = false;
  String? _error;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _export(MarksState state) async {
    setState(() {
      _exporting = true;
      _error = null;
    });
    try {
      // A byte-order mark so spreadsheet apps read names in any script correctly.
      await saveTextFile(marksFileName(widget.klass.name), '﻿${marksCsv(state.grid, percent: state.percent)}');
      if (!mounted) return;
      setState(() => _exported = true);
      TkToast.show(context, context.t.classes.marks.exported(name: widget.klass.name), icon: LucideIcons.download);
      _timer?.cancel();
      _timer = Timer(const Duration(milliseconds: 1600), () {
        if (mounted) setState(() => _exported = false);
      });
    } catch (_) {
      if (mounted) setState(() => _error = context.t.classes.marks.exportFailed);
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.marks;
    final state = context.watch<MarksCubit>().state;
    final cubit = context.read<MarksCubit>();
    switch (state.status) {
      case LoadStatus.loading:
        return TkLoading(label: l.loading);
      case LoadStatus.error:
        return TkErrorState(message: state.error ?? '', onRetry: cubit.load);
      case LoadStatus.loaded:
        break;
    }
    final grid = state.grid;
    if (grid.assignments.isEmpty || grid.rows.isEmpty) {
      return TkEmptyState(
        art: Icon(LucideIcons.table2, size: 28, color: tk.inkMuted),
        title: l.noneTitle,
        body: grid.rows.isEmpty ? l.noStudentsBody(name: widget.klass.name) : l.noAssignmentsBody,
      );
    }
    final toolbar = Wrap(
      spacing: 12,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.spaceBetween,
      children: [
        TkTabs<bool>(
          dense: true,
          selected: state.percent,
          onChanged: cubit.showPercent,
          tabs: [
            TkTab(value: true, label: l.percent),
            TkTab(value: false, label: l.marks),
          ],
        ),
        Wrap(
          spacing: 14,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _Legend(),
            TkButton(
              label: l.export,
              icon: LucideIcons.download,
              variant: TkButtonVariant.outline,
              size: TkButtonSize.sm,
              busy: _exporting,
              busyLabel: l.exporting,
              success: _exported,
              successLabel: l.exportDone,
              onPressed: () => _export(state),
            ),
          ],
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(width: double.infinity, child: toolbar),
        const SizedBox(height: 14),
        RevealNotice(message: _error, onDismiss: () => setState(() => _error = null)),
        _Grid(grid: grid, percent: state.percent),
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.marks;
    final style = TkType.sans(fontSize: 12, color: tk.inkMuted);
    Widget swatch(double t) => Container(
      width: 22,
      height: 12,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(color: Color.lerp(tk.paperRaised, tk.cobalt, t), borderRadius: BorderRadius.circular(4)),
    );
    return Semantics(
      label: l.legend,
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l.low, style: style),
            const SizedBox(width: 3),
            swatch(.12),
            swatch(.40),
            swatch(.75),
            const SizedBox(width: 3),
            Text(l.high, style: style),
          ],
        ),
      ),
    );
  }
}

/// The cell ground for a percent: 8% cobalt at 0, 80% at 100.
Color marksShade(TarkloColors tk, double percent) => Color.lerp(tk.paperRaised, tk.cobalt, .08 + (percent.clamp(0, 100) / 100) * .72)!;

double _contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  return (math.max(la, lb) + .05) / (math.min(la, lb) + .05);
}

/// Ink or on-cobalt, whichever reads better on [bg] (works in Day and Evening).
Color textOn(TarkloColors tk, Color bg) => _contrast(tk.ink, bg) >= _contrast(tk.onCobalt, bg) ? tk.ink : tk.onCobalt;

class _Grid extends StatelessWidget {
  const _Grid({required this.grid, required this.percent});

  final MarksGrid grid;
  final bool percent;

  static const _nameW = 200.0, _avgW = 84.0, _gap = 4.0, _minCol = 96.0, _maxCol = 150.0;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.marks;
    final n = grid.assignments.length;
    return LayoutBuilder(
      builder: (context, c) {
        final free = c.maxWidth - _nameW - _avgW - _gap * (n + 1);
        final colW = (free / n).clamp(_minCol, _maxCol);
        final width = _nameW + _avgW + n * colW + _gap * (n + 1);
        Widget row(Widget name, List<Widget> cells, Widget avg, {double? height = 36, bool header = false}) => Padding(
          padding: const EdgeInsets.only(bottom: _gap),
          child: Row(
            crossAxisAlignment: header ? CrossAxisAlignment.end : CrossAxisAlignment.center,
            children: [
              SizedBox(width: _nameW, child: name),
              for (final cell in cells) ...[const SizedBox(width: _gap), SizedBox(width: colW, height: height, child: cell)],
              const SizedBox(width: _gap),
              SizedBox(width: _avgW, height: height, child: avg),
            ],
          ),
        );
        final mono = TkType.mono(fontSize: 13, fontWeight: FontWeight.w600, color: tk.ink);
        String avgText(double? v) => v == null ? '–' : (percent ? '${v.round()}%' : roundTo1(v).toStringAsFixed(1));
        final table = SizedBox(
          width: width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              row(
                const SizedBox.shrink(),
                [
                  for (final a in grid.assignments)
                    Tooltip(
                      message: a.title,
                      waitDuration: const Duration(milliseconds: 500),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            a.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: tk.ink),
                          ),
                          Text(
                            [if (a.dueAt != null) classesRelDay(a.dueAt!), classesMarks(a.points)].join(' · '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TkType.sans(fontSize: 11, color: tk.inkMuted),
                          ),
                        ],
                      ),
                    ),
                ],
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Text(
                    l.average,
                    style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: tk.ink),
                  ),
                ),
                height: null,
                header: true,
              ),
              for (var r = 0; r < grid.rows.length; r++)
                StaggerRise(
                  key: ValueKey(grid.rows[r].student.id),
                  index: r,
                  stepMs: 20,
                  offset: 6,
                  child: row(
                    Row(
                      children: [
                        TkAvatar(initials: grid.rows[r].student.initials, seed: grid.rows[r].student.id, size: 28),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            grid.rows[r].student.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TkType.sans(fontSize: 13, color: tk.ink),
                          ),
                        ),
                      ],
                    ),
                    [
                      for (var i = 0; i < n; i++)
                        i < grid.rows[r].cells.length
                            ? _MarkCell(
                                cell: grid.rows[r].cells[i],
                                points: grid.assignments[i].points,
                                percent: percent,
                                label: '${grid.rows[r].student.name} · ${grid.assignments[i].title}',
                              )
                            : const SizedBox.shrink(),
                    ],
                    Center(
                      child: Text(grid.rows[r].average == null ? '–' : tkPct(grid.rows[r].average), style: TkType.mono(fontSize: 13, color: tk.ink)),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: row(
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(l.classAverage, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                  ),
                  [
                    for (var i = 0; i < n; i++)
                      Center(
                        child: Text(avgText(columnAverage(grid, i, percent: percent)), style: mono),
                      ),
                  ],
                  Center(child: Text(tkPct(grid.classAverage), style: mono)),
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
    );
  }
}

class _MarkCell extends StatefulWidget {
  const _MarkCell({required this.cell, required this.points, required this.percent, required this.label});

  final MarksCell cell;
  final int points;
  final bool percent;
  final String label;

  @override
  State<_MarkCell> createState() => _MarkCellState();
}

class _MarkCellState extends State<_MarkCell> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.marks;
    final c = widget.cell;
    final kind = cellKind(c);
    final pct = cellPercent(c, widget.points);
    final (Color bg, Color fg, String text, TextStyle style) = switch (kind) {
      MarksCellKind.score => () {
        final ground = marksShade(tk, pct ?? 0);
        final ink = textOn(tk, ground);
        return (ground, ink, widget.percent ? '${(pct ?? 0).round()}' : tkMarks(c.score!), TkType.mono(fontSize: 13, color: ink));
      }(),
      MarksCellKind.toMark => (tk.coralSoft, tk.coralInk, l.cell.toMark, TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: tk.coralInk)),
      MarksCellKind.missing => (tk.paperSunk, tk.inkMuted, l.cell.missing, TkType.sans(fontSize: 12, color: tk.inkMuted)),
      MarksCellKind.notIn => (tk.paperSunk, tk.inkMuted, l.cell.notIn, TkType.sans(fontSize: 12, color: tk.inkMuted)),
    };
    final detail = switch (kind) {
      MarksCellKind.score =>
        c.status == SubmissionStatus.late
            ? l.detail.scoreLate(score: tkMarks(c.score!), points: widget.points, percent: (pct ?? 0).round())
            : l.detail.score(score: tkMarks(c.score!), points: widget.points, percent: (pct ?? 0).round()),
      MarksCellKind.toMark => l.detail.toMark,
      MarksCellKind.missing => l.detail.missing,
      MarksCellKind.notIn => l.detail.notIn,
    };
    return Tooltip(
      message: '${widget.label}: $detail',
      waitDuration: const Duration(milliseconds: 300),
      child: MouseRegion(
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: AnimatedScale(
          scale: _hover ? 1.06 : 1,
          duration: TkMotion.of(context, TkMotion.press),
          curve: TkMotion.easeOut,
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _hover ? tk.ink : Colors.transparent, width: 2),
            ),
            child: Text(text, style: style.copyWith(color: fg), maxLines: 1),
          ),
        ),
      ),
    );
  }
}
