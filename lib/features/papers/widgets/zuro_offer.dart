import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import '../state/papers_state.dart';
import 'paper_bits.dart';

/// Zuro's marigold block above the sections: an offer to draft an empty paper, or to make a
/// Set B. Drafting and changing numbers need the Zuro service, so using them shows Zuro
/// waiting and the honest "not connected yet" line, never made-up output.
class ZuroOffer extends StatelessWidget {
  const ZuroOffer({super.key, required this.paper, required this.note, required this.makingSetB, required this.onDraft, required this.onMakeSetB, required this.onDismiss});

  final PaperDetail paper;
  final ZuroNote note;
  final bool makingSetB;
  final VoidCallback onDraft;
  final VoidCallback onMakeSetB;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final l = context.t.papers.zuro;
    final empty = paper.questionCount == 0;
    final String line;
    Widget? action;
    var state = MascotState.ready;
    String? notConnected;

    switch (note) {
      case ZuroNote.draft:
        line = l.draftLine(marks: paper.targetMarks);
        state = MascotState.waiting;
        notConnected = l.draftNotConnected;
      case ZuroNote.setB:
        line = l.setBReady;
        state = MascotState.waiting;
        notConnected = l.setBNotConnected;
      case ZuroNote.none when empty:
        line = l.draftLine(marks: paper.targetMarks);
        action = TkButton(label: l.draftButton, variant: TkButtonVariant.ink, size: TkButtonSize.sm, onPressed: onDraft);
      case ZuroNote.none when !paper.hasSetB:
        line = l.setBOffer;
        action = TkButton(label: l.setBButton, variant: TkButtonVariant.ink, size: TkButtonSize.sm, busy: makingSetB, busyLabel: l.makingSetB, onPressed: onMakeSetB);
      case ZuroNote.none:
        return const SizedBox(width: double.infinity);
    }

    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(10, 10, 12, 10),
            decoration: BoxDecoration(color: tk.marigold, borderRadius: BorderRadius.circular(16)),
            child: LayoutBuilder(
              builder: (context, c) {
                final narrow = c.maxWidth < 400;
                final text = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TkOverline('Zuro', color: tk.onMarigoldMuted), // i18n-ignore
                    Text(
                      line,
                      style: TkType.sans(fontSize: 13.5, color: tk.onMarigold).copyWith(height: 19 / 13.5),
                    ),
                    if (narrow && action != null) ...[const SizedBox(height: 8), action],
                  ],
                );
                return Row(
                  crossAxisAlignment: narrow ? CrossAxisAlignment.start : CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: tk.paperRaised, shape: BoxShape.circle),
                      child: ZuroMascot(state: state, size: 36),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: text),
                    if (!narrow && action != null) ...[const SizedBox(width: 12), action],
                    if (notConnected != null) ...[
                      const SizedBox(width: 6),
                      TkIconButton(icon: LucideIcons.x, label: context.t.papers.common.dismiss, color: tk.onMarigold, onPressed: onDismiss),
                    ],
                  ],
                );
              },
            ),
          ),
          AppearSize(
            visible: notConnected != null,
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: ZuroNotConnected(message: notConnected ?? '', compact: true),
            ),
          ),
        ],
      ),
    );
  }
}
