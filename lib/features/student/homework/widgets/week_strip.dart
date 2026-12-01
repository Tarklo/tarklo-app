import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../i18n/app_locale.dart';
import '../../../../ui/ui.dart';
import '../state/homework_logic.dart';
import '../state/homework_text.dart';
import 'homework_parts.dart';

/// Monday to Sunday with a dot in the class's pen for each thing due that day; today is outlined.
class WeekStrip extends StatelessWidget {
  const WeekStrip({super.key, required this.days});

  final List<WeekDay> days;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final compact = c.maxWidth < 640;
        final gap = compact ? 4.0 : 8.0;
        return Row(
          children: [
            for (var i = 0; i < days.length; i++) ...[
              if (i > 0) SizedBox(width: gap),
              Expanded(
                child: _Day(day: days[i], compact: compact, showMonth: i == 0 || days[i].date.day == 1),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _Day extends StatelessWidget {
  const _Day({required this.day, required this.compact, required this.showMonth});

  final WeekDay day;
  final bool compact;
  final bool showMonth;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final weekday = DateFormat('EEE').format(day.date);
    final names = day.items.map((a) => a.title).join(', ');
    final l = context.t.student.homework.week;
    final what = day.items.isEmpty ? l.label.nothing : l.label.some(count: thingsText(day.items.length), names: names);
    final label = day.isToday ? l.label.dayToday(date: tkLongDate(day.date), what: what) : l.label.day(date: tkLongDate(day.date), what: what);
    final muted = TkType.sans(fontSize: compact ? 11 : 13, color: tk.inkMuted);
    return Semantics(
      label: label,
      excludeSemantics: true,
      child: Tooltip(
        message: day.items.isEmpty ? l.nothingDue : names,
        waitDuration: const Duration(milliseconds: 400),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: compact ? 6 : 12, vertical: compact ? 8 : 10),
          decoration: BoxDecoration(
            color: tk.paperRaised,
            borderRadius: BorderRadius.circular(compact ? 12 : 16),
            border: Border.all(color: day.isToday ? tk.ink : tk.rule, width: day.isToday ? 1.5 : 1),
          ),
          child: Column(
            crossAxisAlignment: compact ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            children: [
              Text(
                compact || !day.isToday ? weekday : l.todayTag(day: weekday),
                maxLines: 1,
                overflow: TextOverflow.clip,
                style: day.isToday ? muted.copyWith(color: tk.ink, fontWeight: FontWeight.w600) : muted,
              ),
              const SizedBox(height: 2),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: '${day.date.day}'),
                    if (showMonth && !compact) TextSpan(text: ' ${DateFormat('MMM').format(day.date)}', style: muted),
                  ],
                ),
                maxLines: 1,
                style: TkType.mono(fontSize: compact ? 15 : 18, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              const SizedBox(height: 6),
              SizedBox(
                height: 8,
                child: ClipRect(
                  child: Wrap(
                    spacing: 4,
                    alignment: compact ? WrapAlignment.center : WrapAlignment.start,
                    children: [
                      for (final a in day.items)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(color: classDot(tk, a.classId), shape: BoxShape.circle),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
