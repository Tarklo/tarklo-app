// The One student cards: every piece of work against the class line, chapters with a class
// tick, where marks are lost, and the assignment list.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../report_format.dart';
import 'chapter_card.dart' show chapterBarColor;
import 'chart_bits.dart';
import 'line_chart.dart';
import 'report_parts.dart';

class WorkChartCard extends StatelessWidget {
  const WorkChartCard({super.key, required this.report});

  final StudentReport report;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.work;
    final first = firstName(report.student.name);
    // Work not yet due has nothing to plot.
    final work = report.work.where((w) => w.status != SubmissionStatus.none).toList();
    final labels = [for (final w in work) w.dueAt != null ? shortDate(w.dueAt!) : w.title.split(' ').first];
    String v(StudentWork w) => w.percent != null
        ? tkPct(w.percent)
        : w.status == SubmissionStatus.missing
        ? l.missing
        : l.notMarkedYet;
    return ReportSection(
      title: l.title,
      sub: l.sub,
      trailing: Wrap(
        spacing: 14,
        runSpacing: 6,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          _Key(
            key1: LineKey(color: tk.cobalt),
            label: first,
          ),
          _Key(
            key1: LineKey(color: tk.inkMuted, dash: const [5, 4], thickness: 2),
            label: l.classAverage,
          ),
          _Key(
            key1: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: tk.danger, width: 2),
              ),
            ),
            label: l.missing,
          ),
        ],
      ),
      child: work.isEmpty
          ? TkEmptyState(title: l.emptyTitle, body: l.emptyBody, padding: const EdgeInsets.symmetric(vertical: 24))
          : ReportLineChart(
              height: 260,
              xLabels: labels,
              lo: 0,
              hi: 100,
              focusSeries: 'me',
              drawKey: '${report.student.id}|${report.classInfo.id}|${work.length}',
              series: [
                ChartSeries(id: 'class', label: l.classAverage, values: [for (final w in work) w.classAverage], color: tk.inkMuted, dash: const [5, 5]),
                ChartSeries(id: 'me', label: first, values: [for (final w in work) w.percent], color: tk.cobalt, width: 3, bridgeGaps: false, points: true),
              ],
              markers: [
                for (var i = 0; i < work.length; i++)
                  if (work[i].status == SubmissionStatus.missing) ChartMarker(i, tk.danger),
              ],
              tooltipTitle: (i) => work[i].dueAt == null ? work[i].title : '${work[i].title} · ${tkDate(work[i].dueAt!)}',
              tooltipRows: (i) => [
                TipRow(label: first, value: v(work[i]), color: tk.cobalt),
                TipRow(label: l.classShort, value: tkPct(work[i].classAverage), color: tk.inkMuted, dash: const [3, 3]),
                if (work[i].status == SubmissionStatus.late) TipRow(label: l.handedLate, value: ''),
              ],
              semanticLabel: l.chart(name: first, n: work.length),
            ),
    );
  }
}

class _Key extends StatelessWidget {
  const _Key({required this.key1, required this.label});

  final Widget key1;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      key1,
      const SizedBox(width: 6),
      Text(label, style: TkType.sans(fontSize: 12, color: context.tk.inkMuted)),
    ],
  );
}

class StudentChaptersCard extends StatelessWidget {
  const StudentChaptersCard({super.key, required this.report});

  final StudentReport report;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.chapters;
    final first = firstName(report.student.name);
    final chapters = [...report.chapters]..sort((a, b) => (a.percent ?? -1).compareTo(b.percent ?? -1));
    return ReportSection(
      title: l.title,
      sub: l.studentSub(name: first),
      child: chapters.isEmpty
          ? TkEmptyState(title: l.emptyTitle, body: l.emptyBody, padding: const EdgeInsets.symmetric(vertical: 24))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final c in chapters)
                  Tooltip(
                    message: l.studentTip(name: c.name, pct: tkPct(c.percent), classPct: tkPct(c.classAverage)),
                    waitDuration: const Duration(milliseconds: 500),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 130,
                            child: Text(
                              c.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TkType.sans(fontSize: 14, color: tk.ink),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _TickBar(value: c.percent, tick: c.classAverage, height: 10),
                          ),
                          SizedBox(
                            width: 48,
                            child: Text(
                              tkPct(c.percent),
                              textAlign: TextAlign.right,
                              style: TkType.mono(fontSize: 13, color: tk.ink),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                MutedLine(l.paler, icon: LucideIcons.info),
              ],
            ),
    );
  }
}

/// A meter with an ink tick for the class; both move into place once.
class _TickBar extends StatelessWidget {
  const _TickBar({required this.value, required this.tick, this.height = 10, this.color});

  final double? value;
  final double? tick;
  final double height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final t = tick;
    return SizedBox(
      height: height + 8,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.centerLeft,
        children: [
          TkMeter(value: (value ?? 0) / 100, height: height, color: color ?? chapterBarColor(value, tk)),
          if (t != null)
            TweenAnimationBuilder<double>(
              tween: Tween(begin: t / 100, end: t / 100),
              duration: TkMotion.of(context, const Duration(milliseconds: 600)),
              curve: TkMotion.easeOut,
              builder: (context, f, _) => Align(
                alignment: Alignment(f.clamp(0, 1) * 2 - 1, 0),
                child: Container(
                  width: 2,
                  height: height + 8,
                  decoration: BoxDecoration(color: tk.ink, borderRadius: BorderRadius.circular(1)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class LostMarksCard extends StatelessWidget {
  const LostMarksCard({super.key, required this.report, required this.weeks});

  final StudentReport report;
  final int weeks;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.lost;
    final first = firstName(report.student.name);
    final rows = [...report.lostMarks]..sort((a, b) => questionTypeOrder.indexOf(a.type).compareTo(questionTypeOrder.indexOf(b.type)));
    final total = rows.fold<double>(0, (p, l) => p + l.lost);
    return ReportSection(
      title: l.title,
      sub: l.sub(name: first, period: periodPhrase(weeks)),
      child: total <= 0
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: MutedLine(rows.isEmpty ? l.noAnswers : l.noneLost, icon: rows.isEmpty ? null : LucideIcons.check),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // One whole split into parts, with a 2px surface gap between them.
                ClipRRect(
                  borderRadius: BorderRadius.circular(TkSize.radiusPill),
                  child: SizedBox(
                    height: 14,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final m in rows.where((m) => m.lost > 0)) ...[
                          if (m != rows.firstWhere((x) => x.lost > 0)) const SizedBox(width: 2),
                          Expanded(
                            flex: (m.lost * 100).round().clamp(1, 1 << 30),
                            child: ColoredBox(color: typeColor(m.type, tk)),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                for (final m in rows)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 9),
                    child: Semantics(
                      label: l.label(type: m.type.text, lost: tkMarks(m.lost), possible: tkMarks(m.possible)),
                      excludeSemantics: true,
                      child: Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(color: typeColor(m.type, tk), borderRadius: BorderRadius.circular(3)),
                          ),
                          const SizedBox(width: 8),
                          Icon(TkQuestionTypes.icon(m.type.wire), size: 15, color: tk.inkMuted),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(m.type.text, style: TkType.sans(fontSize: 13, color: tk.ink)),
                          ),
                          Text(
                            l.ofMarks(lost: tkMarks(m.lost), possible: tkMarks(m.possible)),
                            style: TkType.mono(fontSize: 13, color: tk.ink),
                          ),
                          const SizedBox(width: 4),
                          Text(l.lost, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}

class AssignmentsCard extends StatelessWidget {
  const AssignmentsCard({super.key, required this.report});

  final StudentReport report;

  static const _minWidth = 600.0;

  @override
  Widget build(BuildContext context) {
    final l = context.t.reports.assignments;
    final work = report.work.reversed.toList();
    return ReportSection(
      title: l.title,
      sub: l.sub,
      child: work.isEmpty
          ? TkEmptyState(title: l.empty, padding: const EdgeInsets.symmetric(vertical: 20))
          : LayoutBuilder(
              builder: (context, c) {
                final table = Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        _cell(TkOverline(l.colAssignment)),
                        _cell(TkOverline(l.colScore), w: 76),
                        _cell(TkOverline(l.colAgainst), w: 176),
                        _cell(TkOverline(l.colHandedIn), w: 136),
                      ],
                    ),
                    const SizedBox(height: 8),
                    for (var i = 0; i < work.length; i++)
                      TkEntrance(
                        index: i,
                        offset: 8,
                        child: _AssignmentRow(w: work[i]),
                      ),
                  ],
                );
                if (c.maxWidth >= _minWidth) return table;
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(width: _minWidth, child: table),
                );
              },
            ),
    );
  }
}

Widget _cell(Widget child, {double? w}) {
  final padded = Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: child);
  return w == null ? Expanded(child: padded) : SizedBox(width: w, child: padded);
}

class _AssignmentRow extends StatelessWidget {
  const _AssignmentRow({required this.w});

  final StudentWork w;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.assignments;
    final (tone, icon) = switch (w.status) {
      SubmissionStatus.handedIn => (TkTone.mint, LucideIcons.check),
      SubmissionStatus.late => (TkTone.neutral, LucideIcons.clock),
      SubmissionStatus.missing => (TkTone.danger, LucideIcons.circleAlert),
      SubmissionStatus.none => (TkTone.neutral, LucideIcons.calendar),
    };
    final score = w.percent != null
        ? Text(tkPct(w.percent), style: TkType.mono(fontSize: 14, color: tk.ink))
        : Text(w.status == SubmissionStatus.handedIn || w.status == SubmissionStatus.late ? l.notMarked : '—', style: TkType.sans(fontSize: 13, color: tk.inkMuted));
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tk.rule)),
      ),
      child: Row(
        children: [
          _cell(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  w.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.sans(fontSize: 14, color: tk.ink),
                ),
                if (w.dueAt != null) Text(reportsDue(w.dueAt!), style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
              ],
            ),
          ),
          _cell(score, w: 76),
          _cell(
            w.percent == null
                ? Text(l.noScore, style: TkType.sans(fontSize: 13, color: tk.inkMuted))
                : Row(
                    children: [
                      SizedBox(
                        width: 70,
                        child: _TickBar(value: w.percent, tick: w.classAverage, height: 6, color: tk.cobalt),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          l.classPct(pct: tkPct(w.classAverage)),
                          overflow: TextOverflow.ellipsis,
                          style: TkType.mono(fontSize: 11.5, color: tk.inkMuted),
                        ),
                      ),
                    ],
                  ),
            w: 176,
          ),
          _cell(
            Align(
              alignment: Alignment.centerLeft,
              child: TkPill(label: statusLabel(w.status), icon: icon, tone: tone),
            ),
            w: 136,
          ),
        ],
      ),
    );
  }
}
