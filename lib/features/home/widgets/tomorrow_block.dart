import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import '../state/home_copy.dart';
import 'home_parts.dart';

/// Tomorrow's timetable on cobalt-soft: times in mono, class and topic, and whether the
/// material is ready. A row opens its class.
class TomorrowBlock extends StatelessWidget {
  const TomorrowBlock({super.key, required this.tomorrow});

  final HomeTomorrow tomorrow;

  static const _shown = 4;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.home.tomorrow;
    final sessions = [...tomorrow.sessions]..sort((a, b) => a.startsAt.compareTo(b.startsAt));
    const inset = EdgeInsets.symmetric(horizontal: 8);
    return TkBlock(
      color: tk.cobaltSoft,
      // Rows reach 8px into the padding so their hover ground lines up with the text above.
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlockTitle(
            overline: l.overline(date: tkDate(tomorrow.date)),
            title: tomorrowHeadline(sessions),
            pen: tk.cobalt,
            padding: inset,
          ),
          if (sessions.isEmpty)
            Padding(
              padding: inset,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.empty,
                    style: TkType.sans(fontSize: 14, color: tk.inkMuted).copyWith(height: 20 / 14),
                  ),
                  const SizedBox(height: 14),
                  TkLink(label: l.openClasses, icon: LucideIcons.arrowRight, onPressed: () => context.go('/classes')),
                ],
              ),
            )
          else ...[
            for (var i = 0; i < sessions.length && i < _shown; i++) ...[if (i > 0) Container(height: 1, margin: inset, color: tk.paperRaised), _SessionRow(session: sessions[i])],
            if (sessions.length > _shown)
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 10, 8, 0),
                child: TkLink(
                  label: l.more(n: sessions.length - _shown),
                  icon: LucideIcons.arrowRight,
                  onPressed: () => context.go('/classes'),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _SessionRow extends StatelessWidget {
  const _SessionRow({required this.session});

  final Session session;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.home.tomorrow;
    final s = session;
    final label = sessionLabel(s);
    final ready = sessionReady(s);
    return TkPressable(
      onTap: () => context.go('/classes?class=${s.classId}'),
      semanticLabel: ready
          ? l.rowLabelReady(time: tkTime(s.startsAt), label: label, title: s.title, material: s.material)
          : l.rowLabel(time: tkTime(s.startsAt), label: label, title: s.title),
      pressScale: .99,
      focusRadius: 10,
      builder: (context, st) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        curve: TkMotion.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
        decoration: BoxDecoration(color: st.hovered ? tk.paperRaised.withValues(alpha: .55) : tk.paperRaised.clear, borderRadius: BorderRadius.circular(10)),
        child: Row(
          children: [
            SizedBox(
              width: 56,
              child: Text(
                tkTime(s.startsAt),
                style: TkType.mono(fontSize: 14, color: tk.cobalt).copyWith(height: 20 / 14),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink).copyWith(height: 20 / 15),
                  ),
                  if (s.title.trim().isNotEmpty)
                    Text(
                      s.title.trim(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 13, color: tk.inkMuted).copyWith(height: 18 / 13),
                    ),
                ],
              ),
            ),
            if (ready) ...[
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: tk.paperRaised, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.check, size: 14, color: tk.mintInk),
                    const SizedBox(width: 4),
                    Text(
                      s.material.trim(),
                      style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w500, color: tk.mintInk).copyWith(height: 16 / 12),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
