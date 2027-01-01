import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../i18n/app_locale.dart';
import '../../../ui/speech/speech.dart';
import '../../../ui/ui.dart';
import '../state/doubts_cubit.dart';
import '../state/doubts_logic.dart';
import '../state/doubts_state.dart';
import 'doubt_bits.dart';

/// The Folio block: a plain count of what is open, then Folio's read on the biggest group
/// (where they stop, and what to re-teach), which Hear it reads aloud.
class FolioSummary extends StatefulWidget {
  const FolioSummary({super.key});

  @override
  State<FolioSummary> createState() => _FolioSummaryState();
}

class _FolioSummaryState extends State<FolioSummary> {
  bool _speaking = false;

  @override
  void dispose() {
    if (_speaking) Speech.stop();
    super.dispose();
  }

  void _hear(String text) {
    if (_speaking) {
      Speech.stop();
      setState(() => _speaking = false);
      return;
    }
    final ok = Speech.speak(
      text,
      onDone: () {
        if (mounted) setState(() => _speaking = false);
      },
    );
    if (!ok) {
      TkToast.show(context, context.t.doubts.folio.noVoice, icon: LucideIcons.volumeX);
      return;
    }
    setState(() => _speaking = true);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.doubts.summary;
    final z = context.t.doubts.folio;
    return BlocBuilder<DoubtsCubit, DoubtsState>(
      buildWhen: (a, b) => a.groups != b.groups || a.stats != b.stats || a.open != b.open || a.folioRead != b.folioRead || a.busy != b.busy || a.folioFailed != b.folioFailed,
      builder: (context, s) {
        final cubit = context.read<DoubtsCubit>();
        final headline = summaryHeadline(open: s.openCount, groups: s.groups);
        final reading = s.busy.contains(DoubtKeys.read);
        final topKey = s.groups.isEmpty ? null : s.groups.first.key;
        final read = s.folioRead != null && s.folioRead!.groupKey == topKey ? s.folioRead : null;
        final failed = s.folioFailed[DoubtKeys.read];
        return LayoutBuilder(
          builder: (context, c) {
            final narrow = c.maxWidth < 520;
            final sub = reading ? z.reading : (read?.summary ?? l.explainer);
            final text = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedSwitcher(
                  duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                  child: Text(
                    headline,
                    key: ValueKey(headline),
                    style: TkType.display(fontSize: narrow ? 19 : 22, color: tk.onFolio).copyWith(height: 1.2),
                  ),
                ),
                const SizedBox(height: 4),
                AnimatedSwitcher(
                  duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                  child: Text(
                    sub,
                    key: ValueKey(sub),
                    style: TkType.sans(fontSize: 14, color: read == null ? tk.onFolioMuted : tk.onFolio).copyWith(height: 20 / 14),
                  ),
                ),
                if (read != null && read.reteach.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    z.reteach(text: read.reteach),
                    style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.onFolio).copyWith(height: 20 / 14),
                  ),
                ],
              ],
            );
            final spoken = [headline, if (read != null) read.summary, if (read != null && read.reteach.isNotEmpty) z.reteach(text: read.reteach)].join(' ');
            final hear = BlockButton(label: _speaking ? z.stop : l.hear, icon: _speaking ? LucideIcons.square : LucideIcons.volume2, onPressed: () => _hear(spoken));
            return Container(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
              decoration: BoxDecoration(color: tk.folio, borderRadius: BorderRadius.circular(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      FolioMascot(state: reading ? MascotState.working : (_speaking ? MascotState.waiting : MascotState.ready), size: narrow ? 48 : 64, disc: true),
                      const SizedBox(width: 16),
                      Expanded(child: text),
                      if (!narrow) ...[const SizedBox(width: 16), hear],
                    ],
                  ),
                  if (narrow) ...[const SizedBox(height: 12), Align(alignment: Alignment.centerLeft, child: hear)],
                  Reveal(
                    show: failed != null && !reading,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Row(
                        children: [
                          Expanded(child: FolioNotConnected(message: failed == true ? z.unavailable : z.failed, compact: true)),
                          const SizedBox(width: 8),
                          BlockButton(label: z.retry, icon: LucideIcons.refreshCw, onPressed: cubit.readTopGroup),
                        ],
                      ),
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

/// The three counts under the Folio block, from `GET /doubts/stats`.
class DoubtStatsRow extends StatelessWidget {
  const DoubtStatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoubtsCubit, DoubtsState>(
      buildWhen: (a, b) => a.stats != b.stats,
      builder: (context, s) {
        final l = context.t.doubts.stats;
        final st = s.stats;
        final median = st?.medianReplyMinutes;
        final cells = [
          _Stat(value: null, empty: l.notTracked, label: l.settled),
          _Stat(value: '${s.openCount}', label: l.passedOn),
          _Stat(value: median == null ? null : doubtsAbout(median), empty: l.noReplies, label: l.median),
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
