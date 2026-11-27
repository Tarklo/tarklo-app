import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui/ui.dart';

/// How Zuro will confirm a change: the read-back card, shown empty and switched off because there
/// is nothing to confirm yet. Every change waits for the teacher's yes.
class ReadbackCard extends StatelessWidget {
  const ReadbackCard({super.key});

  static const rows = [
    ('What', 'The change, in one line: a test, attendance, a reminder'),
    ('Class', 'Which class, and how many students'),
    ('When', 'The due date or the time'),
    ('Who is told', 'Students notified, if anyone'),
  ];

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tk.rule, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Icon(LucideIcons.clipboardCheck, size: 18, color: tk.inkMuted),
              Text(
                'Before any change, Zuro reads it back',
                style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              const TkPill(label: 'Nothing to confirm yet', icon: LucideIcons.circlePause),
            ],
          ),
          const SizedBox(height: 12),
          for (final (k, v) in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: LayoutBuilder(
                builder: (context, c) {
                  final label = Text(k, style: TkType.sans(fontSize: 14, color: tk.inkMuted));
                  final value = Text(v, style: TkType.sans(fontSize: 14, color: tk.inkMuted.withValues(alpha: .8)));
                  if (c.maxWidth < 360) {
                    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [label, value]);
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 120, child: label),
                      const SizedBox(width: 12),
                      Expanded(child: value),
                    ],
                  );
                },
              ),
            ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const TkButton(label: 'Haan, go ahead', icon: LucideIcons.check, size: TkButtonSize.sm),
              const TkButton(label: 'Change', icon: LucideIcons.pencil, variant: TkButtonVariant.outline, size: TkButtonSize.sm),
              const TkButton(label: 'Cancel', variant: TkButtonVariant.outline, size: TkButtonSize.sm),
              Text('Or say “haan” or “nahi”', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Nothing changes until you say yes. Questions that only read, like how a class is doing, get an answer and no card.',
            style: TkType.sans(fontSize: 12.5, color: tk.inkMuted),
          ),
        ],
      ),
    );
  }
}
