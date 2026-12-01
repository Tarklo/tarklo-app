import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import '../state/home_copy.dart';
import 'home_parts.dart';

/// Time given back this week, on mint-soft: the estimate as one big number and a bar per day
/// of answers marked for the teacher, drawing in one after another. Today's bar is cobalt.
class GivenBackBlock extends StatelessWidget {
  const GivenBackBlock({super.key, required this.week, required this.today});

  final HomeWeek week;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkBlock(
      color: tk.mintSoft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TkOverline(context.t.home.givenBack.overline, color: tk.mintInk),
          const SizedBox(height: 10),
          Text(
            durationShort(math.max(0, week.estimatedMinutesSaved)),
            style: TkType.display(fontSize: 52, color: tk.ink).copyWith(height: 1, letterSpacing: -52 * .035),
          ),
          const SizedBox(height: 6),
          Text(
            givenBackLine(week),
            style: TkType.sans(fontSize: 14, color: tk.inkMuted).copyWith(height: 20 / 14),
          ),
          const SizedBox(height: 18),
          Align(
            alignment: Alignment.centerLeft,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: _WeekChart(bars: weekBars(week, today)),
            ),
          ),
        ],
      ),
    );
  }
}

class _WeekChart extends StatelessWidget {
  const _WeekChart({required this.bars});

  final List<WeekBar> bars;

  static const _barMax = 52.0;

  @override
  Widget build(BuildContext context) {
    final l = context.t.home.givenBack;
    final top = bars.fold(0, (m, b) => math.max(m, b.value));
    final summary = bars.where((b) => !b.isFuture).map((b) => '${b.isToday ? l.todayLower : tkDate(b.date)} ${b.value}').join(', ');
    return Semantics(
      label: l.chart(summary: summary),
      child: ExcludeSemantics(
        child: SizedBox(
          height: 72,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < bars.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: _Bar(bar: bars[i], index: i, height: _height(bars[i], top)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  /// A day with nothing keeps a 3px stub so the week still reads as seven days.
  static double _height(WeekBar b, int top) {
    if (b.isFuture || b.value <= 0 || top <= 0) return 3;
    return math.max(6, b.value / top * _barMax);
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.bar, required this.index, required this.height});

  final WeekBar bar;
  final int index;
  final double height;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final color = bar.isFuture ? tk.paperRaised : (bar.isToday ? tk.cobalt : tk.mintInk);
    final column = Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        HomeDraw(
          delay: Duration(milliseconds: 700 + 60 * index),
          duration: const Duration(milliseconds: 520),
          curve: TkMotion.spring,
          builder: (context, t, child) => Transform(alignment: Alignment.bottomCenter, transform: Matrix4.diagonal3Values(1, math.max(0, t), 1), child: child),
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(6), bottom: Radius.circular(3)),
            ),
          ),
        ),
        const SizedBox(height: 6),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            bar.label,
            maxLines: 1,
            style: TkType.sans(fontSize: 11, fontWeight: bar.isToday ? FontWeight.w700 : FontWeight.w500, color: bar.isToday ? tk.ink : tk.inkMuted).copyWith(height: 14 / 11),
          ),
        ),
      ],
    );
    if (bar.isFuture) return column;
    return Tooltip(
      message: context.t.home.givenBack.tip(day: bar.isToday ? context.t.home.givenBack.today : tkDate(bar.date), n: bar.value),
      waitDuration: const Duration(milliseconds: 300),
      child: column,
    );
  }
}
