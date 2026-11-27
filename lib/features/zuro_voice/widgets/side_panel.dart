import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui/ui.dart';

/// Response time and the log of what Zuro did. Both stay empty until Zuro takes a turn.
class VoiceSidePanel extends StatelessWidget {
  const VoiceSidePanel({super.key, this.expand = true});

  /// Pin the footer to the bottom of the given height (desktop).
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final heading = TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink);
    final sub = TkType.sans(fontSize: 13, color: tk.inkMuted);
    final children = <Widget>[
      Text('Response time', style: heading),
      const SizedBox(height: 4),
      Text('From when you stop speaking to Zuro’s first word.', style: sub),
      const SizedBox(height: 10),
      const Row(
        children: [
          Expanded(child: _Hud(label: 'Last turn')),
          SizedBox(width: 8),
          Expanded(child: _Hud(label: 'Median')),
          SizedBox(width: 8),
          Expanded(child: _Hud(label: 'p90')),
        ],
      ),
      const SizedBox(height: 10),
      Container(
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: tk.ruleStrong)),
        ),
        child: Text('A bar for each turn appears here.', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Divider(height: 1, color: tk.rule),
      ),
      Row(
        children: [
          Expanded(child: Text('What Zuro did', style: heading)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
            decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
            child: Text('0', style: TkType.mono(fontSize: 12, color: tk.inkMuted)),
          ),
        ],
      ),
      const SizedBox(height: 4),
      Text('Every step Zuro took, as it happened.', style: sub),
      const SizedBox(height: 10),
      Container(
        padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 14),
        decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
        child: Column(
          children: [
            Icon(LucideIcons.listChecks, size: 22, color: tk.inkMuted),
            const SizedBox(height: 8),
            Text(
              'Steps appear here as Zuro works.',
              textAlign: TextAlign.center,
              style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
            ),
            const SizedBox(height: 4),
            Text(
              'Each step shows its time. Steps that change something are marked “change” and wait for your yes.',
              textAlign: TextAlign.center,
              style: TkType.sans(fontSize: 12.5, color: tk.inkMuted),
            ),
          ],
        ),
      ),
    ];
    final foot = Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(LucideIcons.shieldCheck, size: 15, color: tk.mintInk),
          const SizedBox(width: 8),
          Expanded(
            child: Text('Changes wait for your yes. Zuro only sees your classes and banks.', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
          ),
        ],
      ),
    );
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: tk.rule),
      ),
      child: expand
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
                  ),
                ),
                foot,
              ],
            )
          : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [...children, foot]),
    );
  }
}

class _Hud extends StatelessWidget {
  const _Hud({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '–',
            style: TkType.mono(fontSize: 20, fontWeight: FontWeight.w600, color: tk.inkMuted),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TkType.sans(fontSize: 12, color: tk.inkMuted),
          ),
        ],
      ),
    );
  }
}
