import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../api/api.dart';
import '../../../../i18n/app_locale.dart';
import '../../../../ui/ui.dart';
import '../state/today_copy.dart';
import 'today_parts.dart';

/// Doodle's block on marigold-soft. Asking opens the Doodle tab.
class DoodleSection extends StatelessWidget {
  const DoodleSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.today.doodle;
    void open() => context.go('/student/doodle');
    final words = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l.title,
          style: TkType.sans(fontSize: 18, fontWeight: FontWeight.w600, color: tk.marigoldInk),
        ),
        const SizedBox(height: 4),
        Text(
          l.body,
          style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            TkButton(label: l.talk, icon: LucideIcons.mic, variant: TkButtonVariant.ink, size: TkButtonSize.sm, onPressed: open),
            TkButton(label: l.type, icon: LucideIcons.messageCircle, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: open),
          ],
        ),
      ],
    );
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          const DoodleMascot(size: 72),
          const SizedBox(width: 16),
          Expanded(child: words),
        ],
      ),
    );
  }
}

/// Today's classes with the student's attendance; the class on now is marked in cobalt.
class TimetableSection extends StatelessWidget {
  const TimetableSection({super.key, required this.entries});

  final List<TimetableEntry> entries;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.today.timetable;
    return TodayBox(
      title: l.title,
      child: entries.isEmpty
          ? TodayEmpty(text: l.empty, icon: LucideIcons.calendar)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < entries.length; i++)
                  Container(
                    padding: EdgeInsets.only(top: i == 0 ? 0 : 9, bottom: 9),
                    decoration: BoxDecoration(
                      border: i == 0 ? null : Border(top: BorderSide(color: tk.rule)),
                    ),
                    child: _SessionRow(entry: entries[i]),
                  ),
              ],
            ),
    );
  }
}

class _SessionRow extends StatelessWidget {
  const _SessionRow({required this.entry});

  final TimetableEntry entry;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.today.timetable;
    final s = entry.session;
    final name = classLabel(s.subject, s.className);
    final sub = [
      if (s.subject.trim().isNotEmpty && s.className.isNotEmpty) s.className,
      if (s.title.trim().isNotEmpty) s.title.trim(),
      if (s.material.trim().isNotEmpty) s.material.trim(),
    ].join(' · ');
    final attendance = switch (entry.attendance) {
      AttendanceStatus.present => TkPill(label: l.present, icon: LucideIcons.check, tone: TkTone.mint),
      AttendanceStatus.late => TkPill(label: l.late, icon: LucideIcons.clock),
      AttendanceStatus.absent => TkPill(label: l.absent, icon: LucideIcons.userX),
      null => null,
    };
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 56,
          child: Text(
            tkTime(s.startsAt),
            style: TkType.mono(fontSize: 13, fontWeight: entry.now ? FontWeight.w600 : FontWeight.w500, color: entry.now ? tk.actionInk : tk.inkMuted),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
              ),
              if (sub.isNotEmpty) Text(sub, style: TkType.sans(fontSize: 12.5, color: tk.inkMuted)),
            ],
          ),
        ),
        if (entry.now) ...[const SizedBox(width: 8), TkPill(label: l.now, tone: TkTone.cobalt)],
        if (attendance != null) ...[const SizedBox(width: 6), attendance],
      ],
    );
  }
}

/// Open and answered counts, and the two latest doubts.
class DoubtsSection extends StatelessWidget {
  const DoubtsSection({super.key, required this.doubts});

  final TodayDoubts doubts;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.today.doubts;
    final latest = doubts.latest;
    return TodayBox(
      title: l.title,
      linkLabel: l.all,
      linkTo: '/student/doubts',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              TkPill(
                label: l.answered(n: doubts.answered),
                icon: LucideIcons.check,
                tone: doubts.answered > 0 ? TkTone.mint : TkTone.neutral,
              ),
              TkPill(
                label: l.open(n: doubts.open),
                icon: LucideIcons.clock,
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (latest.isEmpty)
            TodayEmpty(text: l.empty, icon: LucideIcons.messageCircleQuestion)
          else
            for (var i = 0; i < latest.length; i++)
              TodayRow(
                first: i == 0,
                label: l.openDoubt(text: latest[i].text),
                onTap: () => context.go('/student/doubts?doubt=${latest[i].id}'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _statusPill(latest[i].status),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            doubtContext(latest[i]),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      latest[i].text,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }

  Widget _statusPill(DoubtStatus status) {
    final s = doubtStatus(status);
    return TkPill(label: s.label, icon: s.icon, tone: s.tone);
  }
}

/// This week against the student's own work: handed in, due, average, and Doodle minutes.
class WeekSection extends StatelessWidget {
  const WeekSection({super.key, required this.week});

  final TodayWeek week;

  @override
  Widget build(BuildContext context) {
    final l = context.t.student.today.week;
    final tiles = [
      _Tile(value: '${week.handedIn}', label: l.handedIn),
      _Tile(value: '${week.due}', label: l.due),
      _Tile(value: tkPct(week.average), label: week.average == null ? l.averageOnceMarked : l.average),
      _Tile(value: l.notTracked, label: l.withDoodle, small: true),
    ];
    return TodayBox(
      title: l.title,
      child: LayoutBuilder(
        builder: (context, c) {
          final cols = c.maxWidth >= 520 ? 4 : 2;
          final w = (c.maxWidth - 10 * (cols - 1)) / cols;
          return Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [for (final t in tiles) SizedBox(width: w, child: t)],
          );
        },
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.value, required this.label, this.small = false});

  final String value;
  final String label;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      height: 76,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: small ? TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.inkMuted) : TkType.mono(fontSize: 20, fontWeight: FontWeight.w600, color: tk.ink),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TkType.sans(fontSize: 12.5, color: tk.inkMuted),
          ),
        ],
      ),
    );
  }
}
