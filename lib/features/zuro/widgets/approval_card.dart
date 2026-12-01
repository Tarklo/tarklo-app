// A change Zuro proposed during a voice call. In a call nothing is changed: each change waits
// here, in the chat (and on the voice page once the call ends), for the teacher to approve or
// reject. Approving carries out exactly what the card says.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

class ApprovalCard extends StatelessWidget {
  const ApprovalCard({super.key, required this.proposal, this.onDecide, this.busy = false, this.error, this.inCall = false});

  final ApprovalProposal proposal;

  /// Approve (true) or reject (false). Null hides the buttons.
  final ValueChanged<bool>? onDecide;
  final bool busy;

  /// Why the last approval didn't go through; falls back to the card's own.
  final String? error;

  /// The call is still on: say it waits for after the call, with no buttons.
  final bool inCall;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.zuro.approval;
    final p = proposal;
    final pending = p.status == ApprovalStatus.pending;
    final (label, icon, colour) = switch (p.status) {
      ApprovalStatus.pending => (l.waiting, LucideIcons.hourglass, tk.marigoldInk),
      ApprovalStatus.approved => (l.approved, LucideIcons.circleCheck, tk.mintInk),
      ApprovalStatus.rejected => (l.rejected, LucideIcons.circleX, tk.inkMuted),
    };
    final why = (error ?? '').trim().isNotEmpty ? error! : p.error;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 2, bottom: 6),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: pending ? tk.marigoldSoft : tk.paperRaised,
        borderRadius: BorderRadius.circular(TkSize.radiusMd),
        border: Border.all(color: pending ? tk.marigold : tk.rule, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: colour),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: colour),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            p.readBack,
            style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 22 / 15),
          ),
          if (pending && inCall) ...[const SizedBox(height: 6), Text(l.afterCall, style: TkType.sans(fontSize: 13, color: tk.inkMuted))],
          if (pending && why.trim().isNotEmpty) ...[const SizedBox(height: 8), Text(why, style: TkType.sans(fontSize: 13, color: tk.danger))],
          if (pending && !inCall && onDecide != null) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                TkButton(label: l.approve, icon: LucideIcons.check, size: TkButtonSize.sm, busy: busy, busyLabel: l.approving, onPressed: () => onDecide!(true)),
                TkButton(label: l.reject, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: busy ? null : () => onDecide!(false)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
