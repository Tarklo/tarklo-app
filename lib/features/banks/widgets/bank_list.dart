import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/banks_cubit.dart';
import 'bits.dart';

/// The banks on the left: name, count, subject and class, when it changed, the type mix and tags.
class BankList extends StatelessWidget {
  const BankList({super.key, required this.state, required this.onSelect, this.header});

  final BanksState state;
  final ValueChanged<int> onSelect;

  /// The inline New bank step, when open.
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.list;
    final banks = state.visibleBanks;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnimatedSize(
          duration: TkMotion.of(context, TkMotion.field),
          curve: TkMotion.easeOut,
          alignment: Alignment.topCenter,
          child: AnimatedSwitcher(
            duration: TkMotion.of(context, const Duration(milliseconds: 200)),
            child: header == null ? const SizedBox(width: double.infinity) : Padding(key: const ValueKey('form'), padding: const EdgeInsets.only(bottom: 14), child: header),
          ),
        ),
        Semantics(
          label: l.ariaBanks,
          container: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < banks.length; i++)
                Padding(
                  key: ValueKey(banks[i].id),
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TkEntrance(
                    index: i.clamp(0, 8),
                    offset: 12,
                    child: BankTile(
                      bank: banks[i],
                      selected: banks[i].id == state.selectedBankId,
                      fresh: banks[i].id == state.freshBankId,
                      query: state.query,
                      hits: state.hitsFor(banks[i].id),
                      onTap: () => onSelect(banks[i].id),
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (banks.isEmpty && state.banks.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              l.noMatch,
              textAlign: TextAlign.center,
              style: TkType.sans(fontSize: 14, color: tk.inkMuted),
            ),
          ),
        const SizedBox(height: 4),
        const _Legend(),
      ],
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Wrap(
        spacing: 14,
        runSpacing: 6,
        children: [
          for (final t in ItemType.values)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 10,
                  height: 6,
                  decoration: BoxDecoration(color: typeColor(tk, t), borderRadius: BorderRadius.circular(3)),
                ),
                const SizedBox(width: 6),
                Text(typeShortLabel(t), style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
              ],
            ),
        ],
      ),
    );
  }
}

/// One bank. Hover lifts it 2px; the chosen one is outlined in cobalt with a cobalt-soft halo.
/// A bank just made rises in with a brief wider halo.
class BankTile extends StatelessWidget {
  const BankTile({super.key, required this.bank, required this.selected, required this.onTap, this.fresh = false, this.query = '', this.hits = 0});

  final Bank bank;
  final bool selected;
  final bool fresh;
  final String query;
  final int hits;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.list;
    final topic = bankTopic(bank);
    final meta = [if (topic.isNotEmpty) topic, relDay(bank.updatedAt)].join(' · ');
    final count = query.isNotEmpty && hits > 0 ? l.countOf(hits: hits, count: bank.questionCount) : l.count(count: bank.questionCount);
    return Semantics(
      selected: selected,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: l.tileLabel(name: bank.name, count: questionCount(bank.questionCount)),
        pressScale: .99,
        focusRadius: 18,
        builder: (context, s) => TweenAnimationBuilder<double>(
          // The fresh halo fades from 6px to the selected 3px.
          tween: Tween(begin: fresh && !TkMotion.reduced(context) ? 6 : 3, end: 3),
          duration: TkMotion.of(context, const Duration(milliseconds: 900)),
          curve: TkMotion.easeOut,
          builder: (context, halo, child) => AnimatedContainer(
            duration: TkMotion.of(context, TkMotion.hover),
            curve: TkMotion.easeOut,
            transform: Matrix4.translationValues(0, s.hovered && !selected ? -2 : 0, 0),
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
            decoration: BoxDecoration(
              color: tk.paperRaised,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: selected ? tk.cobalt : tk.rule, width: 1.5),
              boxShadow: [
                if (selected) BoxShadow(color: tk.cobaltSoft, spreadRadius: halo),
                if (s.hovered && !selected) BoxShadow(color: tk.ink.withValues(alpha: .08), blurRadius: 20, offset: const Offset(0, 8)),
              ],
            ),
            child: child,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: HighlightText(
                      bank.name,
                      query: query,
                      style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(count, style: TkType.mono(fontSize: 13, color: tk.inkMuted)),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(meta, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
              const SizedBox(height: 12),
              MixBar(mix: bank.typeMix),
              if (bank.tags.isNotEmpty) ...[
                const SizedBox(height: 10),
                Wrap(spacing: 6, runSpacing: 6, children: [for (final t in bank.tags) TkTag(t)]),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
