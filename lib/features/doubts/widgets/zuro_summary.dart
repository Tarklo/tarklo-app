import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui/ui.dart';
import '../state/doubts_cubit.dart';
import '../state/doubts_logic.dart';
import '../state/doubts_state.dart';
import 'doubt_bits.dart';

/// The marigold Zuro block. The headline is a plain count from the server's groups; Zuro's own
/// read and reading it aloud (Hear it) wait for the Zuro service.
class ZuroSummary extends StatelessWidget {
  const ZuroSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return BlocBuilder<DoubtsCubit, DoubtsState>(
      buildWhen: (a, b) => a.groups != b.groups || a.stats != b.stats || a.open != b.open || a.zuroAsked != b.zuroAsked,
      builder: (context, s) {
        final cubit = context.read<DoubtsCubit>();
        final asked = s.zuroAsked.contains(DoubtKeys.hear);
        final headline = summaryHeadline(open: s.openCount, groups: s.groups);
        return LayoutBuilder(
          builder: (context, c) {
            final narrow = c.maxWidth < 520;
            final text = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedSwitcher(
                  duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                  child: Text(
                    headline,
                    key: ValueKey(headline),
                    style: TkType.display(fontSize: narrow ? 19 : 22, color: tk.onMarigold).copyWith(height: 1.2),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Grouped by class and assignment question. Zuro’s read on why they stop comes once Zuro is connected.',
                  style: TkType.sans(fontSize: 14, color: tk.onMarigoldMuted),
                ),
              ],
            );
            final hear = BlockButton(label: 'Hear it', icon: LucideIcons.volume2, onPressed: () => asked ? cubit.dismissZuro(DoubtKeys.hear) : cubit.askZuro(DoubtKeys.hear));
            return Container(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
              decoration: BoxDecoration(color: tk.marigold, borderRadius: BorderRadius.circular(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ZuroMascot(state: asked ? MascotState.waiting : MascotState.ready, size: narrow ? 48 : 64),
                      const SizedBox(width: 16),
                      Expanded(child: text),
                      if (!narrow) ...[const SizedBox(width: 16), hear],
                    ],
                  ),
                  if (narrow) ...[const SizedBox(height: 12), Align(alignment: Alignment.centerLeft, child: hear)],
                  Reveal(
                    show: asked,
                    child: const Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: ZuroNotConnected(message: "Zuro isn't connected yet, so it can't read this aloud. Hear it will work once the Zuro service is live.", compact: true),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

/// The three counts under the Zuro block, from `GET /doubts/stats`.
class DoubtStatsRow extends StatelessWidget {
  const DoubtStatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoubtsCubit, DoubtsState>(
      buildWhen: (a, b) => a.stats != b.stats,
      builder: (context, s) {
        final st = s.stats;
        final median = st?.medianReplyMinutes;
        final cells = [
          _Stat(value: null, empty: 'Not tracked yet', label: 'Doubts Pilo settled itself this week'),
          _Stat(value: '${s.openCount}', label: 'Passed to you, still open'),
          _Stat(value: median == null ? null : tkAbout(median), empty: 'No replies yet', label: 'Median time to your reply'),
        ];
        return LayoutBuilder(
          builder: (context, c) {
            if (c.maxWidth < 480) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < cells.length; i++)
                    Padding(
                      padding: EdgeInsets.only(top: i == 0 ? 0 : 8),
                      child: cells[i],
                    ),
                ],
              );
            }
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < cells.length; i++) ...[if (i > 0) const SizedBox(width: 10), Expanded(child: cells[i])],
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label, this.empty = '–'});

  final String? value;
  final String empty;
  final String label;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final v = value;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 28,
            child: Align(
              alignment: Alignment.centerLeft,
              child: AnimatedSwitcher(
                duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                child: v == null
                    ? Text(
                        empty,
                        key: ValueKey(empty),
                        style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.inkMuted),
                      )
                    : Text(
                        v,
                        key: ValueKey(v),
                        style: TkType.mono(fontSize: 22, fontWeight: FontWeight.w600, color: tk.ink),
                      ),
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
        ],
      ),
    );
  }
}
