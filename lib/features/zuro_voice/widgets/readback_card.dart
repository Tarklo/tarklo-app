import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui/ui.dart';

/// How Zuro confirms a change: the read-back card. With no [readBack] it shows, switched off,
/// what a read-back covers. With one, Confirm and Cancel answer it; nothing changes until yes.
class ReadbackCard extends StatelessWidget {
  const ReadbackCard({super.key, this.readBack, this.onConfirm, this.onCancel, this.answered});

  /// What Zuro will do, as it read it back. Null: nothing to confirm yet.
  final String? readBack;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  /// The teacher already answered: true = confirmed, false = cancelled. Buttons go away.
  final bool? answered;

  static const rows = [
    ('What', 'The change, in one line: a test, attendance, a reminder'),
    ('Class', 'Which class, and how many students'),
    ('When', 'The due date or the time'),
    ('Who is told', 'Students notified, if anyone'),
  ];

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final live = readBack != null;
    final pill = switch ((live, answered)) {
      (false, _) => const TkPill(label: 'Nothing to confirm yet', icon: LucideIcons.circlePause),
      (true, null) => const TkPill(label: 'Waiting for your yes', icon: LucideIcons.hourglass),
      (true, true) => const TkPill(label: 'Confirmed', icon: LucideIcons.check),
      (true, false) => const TkPill(label: 'Cancelled', icon: LucideIcons.x),
    };
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: live && answered == null ? tk.marigold : tk.rule, width: 1.5),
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
                live ? 'Zuro will do this once you say yes' : 'Before any change, Zuro reads it back',
                style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              pill,
            ],
          ),
          const SizedBox(height: 12),
          if (live)
            Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: SelectableText(readBack!, style: TkType.sans(fontSize: 14.5, color: tk.ink).copyWith(height: 21 / 14.5)),
            )
          else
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
          if (answered == null) ...[
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                TkButton(label: 'Haan, go ahead', icon: LucideIcons.check, size: TkButtonSize.sm, onPressed: onConfirm),
                TkButton(label: 'Cancel', variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: onCancel),
                Text('Or say “haan” or “nahi”', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
              ],
            ),
          ],
          if (!live) ...[
            const SizedBox(height: 10),
            Text(
              'Nothing changes until you say yes. Questions that only read, like how a class is doing, get an answer and no card.',
              style: TkType.sans(fontSize: 12.5, color: tk.inkMuted),
            ),
          ],
        ],
      ),
    );
  }
}
