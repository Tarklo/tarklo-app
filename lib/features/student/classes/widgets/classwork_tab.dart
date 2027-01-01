import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_logic.dart';
import 'common.dart';

/// Classwork: every piece of the class's work with where the student stands on it. A row opens
/// the work.
class ClassworkTab extends StatelessWidget {
  const ClassworkTab({super.key, required this.items, required this.onOpen});

  /// Already ordered: open work soonest first, then the rest newest first.
  final List<StudentAssignment> items;
  final ValueChanged<int> onOpen;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      final l = context.t.student.classes.classwork;
      return PaperBox(
        child: QuietEmpty(icon: LucideIcons.clipboardList, title: l.emptyTitle, body: l.emptyBody),
      );
    }
    return PaperBox(
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < items.length; i++)
            TkEntrance(
              key: ValueKey(items[i].id),
              index: i,
              offset: 8,
              child: _WorkRow(item: items[i], first: i == 0, onTap: () => onOpen(items[i].id)),
            ),
        ],
      ),
    );
  }
}

class _WorkRow extends StatelessWidget {
  const _WorkRow({required this.item, required this.first, required this.onTap});

  final StudentAssignment item;
  final bool first;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final st = workStatus(item);
    final pill = TkPill(label: st.label, icon: st.icon, tone: st.tone, mono: st.mono);
    final due = Text(dueShort(item.dueAt?.toLocal()), style: TkType.mono(fontSize: 13, color: tk.inkMuted));
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title,
          style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: tk.ink),
        ),
        const SizedBox(height: 2),
        Text(classworkMeta(item), style: TkType.sans(fontSize: 12.5, color: tk.inkMuted)),
        if (st.note != null) ...[const SizedBox(height: 2), Text(st.note!, style: TkType.sans(fontSize: 12.5, color: tk.actionInk))],
      ],
    );
    return TkPressable(
      onTap: onTap,
      semanticLabel: '${item.title}, ${st.label}',
      pressScale: .99,
      focusRadius: TkSize.radiusMd,
      builder: (context, s) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!first)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Divider(height: 1, color: tk.rule),
            ),
          AnimatedContainer(
            duration: TkMotion.of(context, TkMotion.hover),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            decoration: BoxDecoration(color: s.hovered ? tk.paperSunk : tk.paperSunk.clear, borderRadius: BorderRadius.circular(TkSize.radiusMd)),
            child: LayoutBuilder(
              builder: (context, c) {
                final arrow = AnimatedSlide(
                  offset: Offset(s.hovered ? .15 : 0, 0),
                  duration: TkMotion.of(context, TkMotion.hover),
                  child: Icon(LucideIcons.arrowRight, size: 16, color: s.hovered ? tk.ink : tk.inkMuted),
                );
                if (c.maxWidth < 520) {
                  return Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            title,
                            const SizedBox(height: 8),
                            Wrap(spacing: 10, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [pill, due]),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      arrow,
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: title),
                    const SizedBox(width: 14),
                    pill,
                    const SizedBox(width: 14),
                    SizedBox(width: 120, child: due),
                    arrow,
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
