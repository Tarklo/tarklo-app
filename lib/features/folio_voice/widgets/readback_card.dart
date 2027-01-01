import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';

/// How Folio confirms a change: the read-back card. With no [readBack] it shows, switched off,
/// what a read-back covers. With one, Confirm and Cancel answer it; nothing changes until yes.
class ReadbackCard extends StatelessWidget {
  const ReadbackCard({super.key, this.readBack, this.onConfirm, this.onCancel, this.answered, this.onView});

  /// What Folio will do, as it read it back. Null: nothing to confirm yet.
  final String? readBack;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  /// The teacher already answered: true = confirmed, false = cancelled. Buttons go away.
  final bool? answered;

  /// Opens what Folio made (the practice set, the questions), so the teacher can look before saying
  /// yes. Null when Folio has not made anything to look at.
  final VoidCallback? onView;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.folioVoice.readback;
    final live = readBack != null;
    final pill = switch ((live, answered)) {
      (false, _) => TkPill(label: l.pill.none, icon: LucideIcons.circlePause),
      (true, null) => TkPill(label: l.pill.waiting, icon: LucideIcons.hourglass),
      (true, true) => TkPill(label: l.pill.confirmed, icon: LucideIcons.check),
      (true, false) => TkPill(label: l.pill.cancelled, icon: LucideIcons.x),
    };
    final rows = [(l.rows.change, l.rows.changeHint), (l.rows.classroom, l.rows.classroomHint), (l.rows.due, l.rows.dueHint), (l.rows.told, l.rows.toldHint)];
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: live && answered == null ? tk.folio : tk.rule, width: 1.5),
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
                live ? l.titleLive : l.titleIdle,
                style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              pill,
            ],
          ),
          const SizedBox(height: 12),
          if (live)
            Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: SelectableText(
                readBack!,
                style: TkType.sans(fontSize: 14.5, color: tk.ink).copyWith(height: 21 / 14.5),
              ),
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
                TkButton(label: l.yes, icon: LucideIcons.check, size: TkButtonSize.sm, onPressed: onConfirm),
                TkButton(label: l.cancel, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: onCancel),
                if (onView != null) TkButton(label: l.view, icon: LucideIcons.eye, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: onView),
                Text(l.orSay, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
              ],
            ),
          ],
          if (answered != null && onView != null) ...[
            const SizedBox(height: 6),
            TkButton(label: l.view, icon: LucideIcons.eye, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: onView),
          ],
          if (!live) ...[const SizedBox(height: 10), Text(l.note, style: TkType.sans(fontSize: 12.5, color: tk.inkMuted))],
        ],
      ),
    );
  }
}
