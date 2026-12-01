// "Average over time": one line per class in its pen, the overall average as an ink line.
// Selecting a class (tab or legend) emphasises it and dims the rest.

import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../report_format.dart';
import 'chart_bits.dart';
import 'line_chart.dart';
import 'report_parts.dart';

class WeeklyCard extends StatefulWidget {
  const WeeklyCard({super.key, required this.overview, required this.allClasses, required this.classOrder, required this.selectedClassId, required this.onSelectClass});

  /// The overview for the selected scope.
  final ReportOverview overview;

  /// All classes for the same period (the dimmed context lines); may be null.
  final ReportOverview? allClasses;

  /// Every class id in the teacher's list order, so a class keeps its pen across filters.
  final List<int> classOrder;
  final int? selectedClassId;
  final ValueChanged<int?> onSelectClass;

  @override
  State<WeeklyCard> createState() => _WeeklyCardState();
}

class _WeeklyCardState extends State<WeeklyCard> {
  bool _table = false;

  ReportOverview get _data {
    final all = widget.allClasses;
    final sel = widget.selectedClassId;
    if (all != null && (sel == null || all.classes.any((c) => c.id == sel))) return all;
    return widget.overview;
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.weekly;
    final data = _data;
    final weeks = data.weekly;
    final classes = data.classes;
    final sel = widget.selectedClassId;
    final multi = classes.length > 1;

    double? avgFor(WeeklyAverage w, int classId) => w.byClass.where((b) => b.classId == classId).firstOrNull?.average;
    ClassPen penFor(int classId) => ClassPen.of(widget.classOrder.indexOf(classId), tk);

    final classSeries = [
      for (final c in classes)
        ChartSeries(
          id: 'c${c.id}',
          label: c.name,
          values: [for (final w in weeks) avgFor(w, c.id)],
          color: penFor(c.id).color,
          dash: penFor(c.id).dash,
          width: c.id == sel ? 3 : 2,
          opacity: sel == null || c.id == sel ? 1 : .22,
          endLabel: classes.length <= 4 ? c.name : null,
        ),
    ];
    final overall = ChartSeries(
      id: 'all',
      label: context.t.reports.filters.allClasses,
      values: [for (final w in weeks) w.overall],
      color: tk.ink,
      width: sel == null ? 2.5 : 2,
      opacity: sel == null ? 1 : .35,
      endLabel: l.all,
    );
    // Dimmed lines first, the emphasised one on top.
    final series = multi ? [...classSeries.where((s) => s.id != 'c$sel'), overall, ...classSeries.where((s) => s.id == 'c$sel')] : classSeries;
    final focus = sel != null ? 'c$sel' : (multi ? 'all' : (classSeries.firstOrNull?.id ?? 'all'));
    final range = percentRange([for (final s in series) ...s.values]);
    final labels = [for (final w in weeks) shortDate(w.weekStart)];
    final latest = weeks.lastWhere((w) => w.overall != null, orElse: () => weeks.isEmpty ? WeeklyAverage(weekStart: DateTime(1970)) : weeks.last);

    List<TipRow> rows(int i) {
      String v(double? x) => x == null ? l.noMarks : tkPct(x);
      final w = weeks[i];
      return [
        if (multi) TipRow(label: context.t.reports.filters.allClasses, value: v(w.overall), color: tk.paper),
        for (final c in classes) TipRow(label: c.name, value: v(avgFor(w, c.id)), color: penFor(c.id).color, dash: penFor(c.id).dash),
      ];
    }

    return ReportSection(
      title: l.title,
      sub: l.sub,
      trailing: multi
          ? _Legend(classes: classes, selected: sel, penFor: penFor, onTap: (id) => widget.onSelectClass(id == sel ? null : id), onAll: () => widget.onSelectClass(null))
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (weeks.isEmpty)
            TkEmptyState(title: l.emptyTitle, body: l.emptyBody, padding: const EdgeInsets.all(24))
          else
            ReportLineChart(
              xLabels: labels,
              series: series,
              lo: range.lo,
              hi: range.hi,
              focusSeries: focus,
              tooltipTitle: (i) => l.weekOf(date: shortDate(weeks[i].weekStart)),
              tooltipRows: rows,
              drawKey: '${data.weeks}|${weeks.first.weekStart}',
              semanticLabel: l.chart(n: weeks.length, pct: tkPct(latest.overall)),
            ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: TkLink(label: _table ? l.hideNumbers : l.showNumbers, fontSize: 13, onPressed: () => setState(() => _table = !_table)),
          ),
          AnimatedSize(
            duration: TkMotion.of(context, TkMotion.field),
            curve: TkMotion.easeOut,
            alignment: Alignment.topCenter,
            child: _table ? _WeeklyTable(weeks: weeks, classes: classes, avgFor: avgFor, multi: multi) : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.classes, required this.selected, required this.penFor, required this.onTap, required this.onAll});

  final List<ReportClass> classes;
  final int? selected;
  final ClassPen Function(int classId) penFor;
  final ValueChanged<int> onTap;
  final VoidCallback onAll;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports;
    Widget chip({required String label, required Color color, List<double>? dash, required bool on, VoidCallback? onTap, String? semantic}) => TkPressable(
      onTap: onTap,
      semanticLabel: semantic ?? label,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: s.hovered ? tk.paperSunk : tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: on ? tk.cobalt : tk.rule),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            LineKey(color: color, dash: dash, width: 14, thickness: 2.5),
            const SizedBox(width: 6),
            Text(
              label,
              style: TkType.sans(fontSize: 12, fontWeight: on ? FontWeight.w600 : FontWeight.w400, color: on ? tk.ink : tk.inkMuted),
            ),
          ],
        ),
      ),
    );
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        chip(label: l.filters.allClasses, color: tk.ink, on: selected == null, onTap: selected == null ? null : onAll),
        for (final c in classes)
          chip(
            label: c.name,
            color: penFor(c.id).color,
            dash: penFor(c.id).dash,
            on: selected == c.id,
            onTap: () => onTap(c.id),
            semantic: selected == c.id ? l.weekly.showAll : l.weekly.show(className: c.name),
          ),
      ],
    );
  }
}

/// The chart's table twin: every value without hovering.
class _WeeklyTable extends StatelessWidget {
  const _WeeklyTable({required this.weeks, required this.classes, required this.avgFor, required this.multi});

  final List<WeeklyAverage> weeks;
  final List<ReportClass> classes;
  final double? Function(WeeklyAverage w, int classId) avgFor;
  final bool multi;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.weekly;
    final head = TkType.sans(fontSize: 11, fontWeight: FontWeight.w600, color: tk.inkMuted).copyWith(letterSpacing: 1.1);
    final cell = TkType.mono(fontSize: 12.5, color: tk.ink);
    Widget box(Widget child, {double width = 92}) => SizedBox(
      width: width,
      child: Padding(padding: const EdgeInsets.symmetric(vertical: 6), child: child),
    );
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                box(Text(l.colWeek, style: head), width: 100),
                if (multi) box(Text(l.colAll, style: head)),
                for (final c in classes) box(Text(c.name.toUpperCase(), style: head, overflow: TextOverflow.ellipsis)),
              ],
            ),
            for (final w in weeks.reversed)
              DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: tk.rule)),
                ),
                child: Row(
                  children: [
                    box(Text(shortDate(w.weekStart), style: cell), width: 100),
                    if (multi) box(Text(tkPct(w.overall), style: cell.copyWith(fontWeight: FontWeight.w700))),
                    for (final c in classes) box(Text(tkPct(avgFor(w, c.id)), style: cell)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
