import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'status_page.dart';

/// One thing a coming-soon section will do.
class ComingSoonPoint {
  const ComingSoonPoint(this.icon, this.title, this.body);

  final IconData icon;
  final String title, body;
}

/// What a coming-soon page says about a planned section.
class ComingSoonInfo {
  const ComingSoonInfo({required this.title, required this.lead, required this.points, this.planned});

  final String title, lead;
  final List<ComingSoonPoint> points;

  /// "early 2027". Left out when there is no date to give.
  final String? planned;
}

/// The planned sections that have a page, by the segment in `/soon/:feature`. A section only
/// gets an entry once there is a plan for it: nothing unplanned shows a Soon tag. The words are
/// in the language showing when this is read, so read it while the page is built.
Map<String, ComingSoonInfo> get comingSoonFeatures {
  final live = t.system.soon.liveClasses;
  return {
    'live-classes': ComingSoonInfo(
      title: live.title,
      lead: live.lead,
      planned: live.planned,
      points: [
        ComingSoonPoint(LucideIcons.video, live.startTitle, live.startBody),
        ComingSoonPoint(LucideIcons.calendarCheck, live.attendanceTitle, live.attendanceBody),
        ComingSoonPoint(LucideIcons.messageCircleQuestionMark, live.doubtsTitle, live.doubtsBody),
      ],
    ),
  };
}

/// A whole section that isn't built yet: what it will do and roughly when. It is the page a
/// nav item with a Soon tag opens. For one unbuilt action, use a [TkSoonPill] and a short note
/// next to the button instead (never a popup over the page).
class ComingSoonPage extends StatelessWidget {
  const ComingSoonPage({super.key, required this.info});

  final ComingSoonInfo info;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.system.soon;
    // Spaced capitals suit English only; the Indic scripts join their letters.
    final spaced = LocaleSettings.currentLocale == AppLocale.en;
    final phone = MediaQuery.sizeOf(context).width < 720;
    final headline = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(LucideIcons.hourglass, size: 14, color: tk.inkMuted),
            const SizedBox(width: 6),
            Text(
              l.badge,
              style: TkType.sans(fontSize: 11, fontWeight: FontWeight.w600, color: tk.inkMuted).copyWith(letterSpacing: spaced ? 1.3 : 0),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          info.title,
          style: TkType.display(fontSize: phone ? 32 : 44, color: tk.ink).copyWith(height: 1.05),
        ),
        const SizedBox(height: 10),
        Text(info.lead, style: TkType.sans(fontSize: 16, color: tk.inkMuted).copyWith(height: 1.5)),
      ],
    );
    final planned = around((v) => l.planned(when: v));
    final points = [
      for (final p in info.points)
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(18)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(p.icon, size: 22, color: tk.ink),
              const SizedBox(height: 8),
              Text(
                p.title,
                style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              const SizedBox(height: 2),
              Text(p.body, style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 1.4)),
            ],
          ),
        ),
    ];

    return StatusFrame(
      wide: true,
      child: StatusRise(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (phone)
              headline
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: headline),
                  const SizedBox(width: 24),
                  const FolioMascot(state: MascotState.working, size: 150),
                ],
              ),
            const SizedBox(height: 28),
            LayoutBuilder(
              builder: (context, c) {
                final columns = c.maxWidth >= 640 ? points.length.clamp(1, 3) : 1;
                const gap = 12.0;
                final width = (c.maxWidth - gap * (columns - 1)) / columns;
                return Wrap(
                  spacing: gap,
                  runSpacing: gap,
                  children: [for (final p in points) SizedBox(width: width, child: p)],
                );
              },
            ),
            if (info.planned != null) ...[
              const SizedBox(height: 28),
              Row(
                children: [
                  Icon(LucideIcons.calendar, size: 16, color: tk.inkMuted),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text.rich(
                      TextSpan(
                        style: TkType.sans(fontSize: 14, color: tk.inkMuted),
                        children: [
                          // The date is set in mono, so the line is split around it.
                          TextSpan(text: planned.$1),
                          TextSpan(
                            text: info.planned,
                            style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
                          ),
                          TextSpan(text: planned.$2),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 18),
            Align(
              alignment: Alignment.centerLeft,
              child: TkButton(label: l.back, variant: TkButtonVariant.outline, onPressed: () => context.go('/')),
            ),
          ],
        ),
      ),
    );
  }
}
