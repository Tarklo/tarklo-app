// "Score spread": the latest marked test as a 10-band histogram, then averages by question type.

import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../report_format.dart';
import 'report_parts.dart';

class SpreadCard extends StatelessWidget {
  const SpreadCard({super.key, required this.test, required this.byType});

  final LatestTest? test;
  final TypeAverages byType;

  @override
  Widget build(BuildContext context) {
    final l = context.t.reports.spread;
    final latest = test;
    final mean = latest == null ? null : meanOf(latest.scores);
    return ReportSection(
      title: l.title,
      sub: latest == null ? l.subNone : l.sub(title: latest.title, className: latest.className, n: latest.scores.length, pct: tkPct(mean)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (latest == null || latest.scores.isEmpty)
            TkEmptyState(title: l.emptyTitle, body: l.emptyBody, padding: const EdgeInsets.symmetric(vertical: 20))
          else
            _Histogram(scores: latest.scores, mean: mean),
          _TypeAverages(byType: byType),
        ],
      ),
    );
  }
}

class _Histogram extends StatelessWidget {
  const _Histogram({required this.scores, required this.mean});

  final List<double> scores;
  final double? mean;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final bins = histogramBins(scores);
    final max = bins.reduce((a, b) => a > b ? a : b);
    final mid = mean == null ? -1 : (mean! ~/ 10).clamp(0, 9);
    return Column(
      children: [
        SizedBox(
          height: 150,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < 10; i++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: _Bar(count: bins[i], max: max, band: i, mid: i == mid),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            for (var i = 0; i < 10; i++)
              Expanded(
                child: Text(
                  '${i * 10}',
                  textAlign: TextAlign.center,
                  style: TkType.mono(fontSize: 10, color: tk.inkMuted),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _Bar extends StatefulWidget {
  const _Bar({required this.count, required this.max, required this.band, required this.mid});

  final int count;
  final int max;
  final int band;
  final bool mid;

  @override
  State<_Bar> createState() => _BarState();
}

class _BarState extends State<_Bar> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final range = widget.band == 9 ? '90–100%' : '${widget.band * 10}–${widget.band * 10 + 9}%';
    final label = context.t.reports.spread.band(n: widget.count, range: range);
    final base = widget.mid ? tk.cobalt : Color.lerp(tk.cobalt, tk.paperRaised, .7)!;
    final color = _hover ? Color.lerp(base, tk.cobaltStrong, .35)! : base;
    final frac = widget.max == 0 ? 0.0 : widget.count / widget.max;
    return Semantics(
      label: label,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: Tooltip(
          message: label,
          decoration: BoxDecoration(color: tk.ink, borderRadius: BorderRadius.circular(TkSize.radiusSm)),
          textStyle: TkType.sans(fontSize: 12, color: tk.paper),
          waitDuration: Duration.zero,
          child: LayoutBuilder(
            builder: (context, c) {
              final barH = (c.maxHeight - 26).clamp(0, double.infinity) * frac;
              return Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (widget.count > 0) Text('${widget.count}', maxLines: 1, style: TkType.mono(fontSize: 11, color: tk.inkMuted).copyWith(height: 1.2)),
                  const SizedBox(height: 4),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: TkMotion.reduced(context) ? barH : 0, end: barH),
                    duration: TkMotion.of(context, const Duration(milliseconds: 600)),
                    curve: TkMotion.spring,
                    builder: (context, h, _) => AnimatedContainer(
                      duration: TkMotion.of(context, TkMotion.hover),
                      width: c.maxWidth.clamp(0, 24),
                      height: h.clamp(2, double.infinity),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(4), bottom: Radius.circular(1)),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TypeAverages extends StatelessWidget {
  const _TypeAverages({required this.byType});

  final TypeAverages byType;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.spread;
    final types = questionTypeOrder.where((q) => byType.of(q) != null).toList();
    return Container(
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.only(top: 16),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tk.rule)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TkOverline(l.byType),
          const SizedBox(height: 10),
          if (types.isEmpty)
            MutedLine(l.noType)
          else
            for (final q in types)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Semantics(
                  label: l.typeValue(type: q.text, pct: tkPct(byType.of(q))),
                  excludeSemantics: true,
                  child: Row(
                    children: [
                      Icon(TkQuestionTypes.icon(q.wire), size: 16, color: tk.inkMuted),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 86,
                        child: Text(q.text, style: TkType.sans(fontSize: 13, color: tk.ink)),
                      ),
                      Expanded(child: TkMeter(value: (byType.of(q) ?? 0) / 100, height: 8)),
                      SizedBox(
                        width: 46,
                        child: Text(
                          tkPct(byType.of(q)),
                          textAlign: TextAlign.right,
                          style: TkType.mono(fontSize: 13, color: tk.ink),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
