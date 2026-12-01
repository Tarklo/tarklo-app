import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/voice_cubit.dart';

/// "1.2 s" or "840 ms"; "–" when there is nothing measured.
String formatLatency(Duration? d) {
  if (d == null) return '–';
  final ms = d.inMilliseconds;
  return ms < 1000 ? '$ms ms' : '${(ms / 1000).toStringAsFixed(1)} s';
}

/// The [p]-th percentile (0–1) of [values], nearest-rank. Null when empty.
Duration? percentile(List<Duration> values, double p) {
  if (values.isEmpty) return null;
  final sorted = [...values]..sort();
  final rank = (p * sorted.length).ceil().clamp(1, sorted.length);
  return sorted[rank - 1];
}

/// Response time and the log of what Zuro did, measured from real turns. Both stay empty until
/// Zuro takes a turn.
class VoiceSidePanel extends StatelessWidget {
  const VoiceSidePanel({super.key, this.expand = true});

  /// Pin the footer to the bottom of the given height (desktop).
  final bool expand;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<VoiceCubit, VoiceState>(buildWhen: (a, b) => a.latencies != b.latencies || a.steps != b.steps, builder: (context, s) => _build(context, s));

  Widget _build(BuildContext context, VoiceState s) {
    final tk = context.tk;
    final l = context.t.zuroVoice.side;
    final lat = s.latencies;
    final maxMs = lat.isEmpty ? 1 : lat.map((d) => d.inMilliseconds).reduce((a, b) => a > b ? a : b);
    final heading = TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink);
    final sub = TkType.sans(fontSize: 13, color: tk.inkMuted);
    final children = <Widget>[
      Text(l.responseTitle, style: heading),
      const SizedBox(height: 4),
      Text(l.responseSub, style: sub),
      const SizedBox(height: 10),
      Row(
        children: [
          Expanded(
            child: _Hud(label: l.lastTurn, value: formatLatency(lat.isEmpty ? null : lat.last)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _Hud(label: l.median, value: formatLatency(percentile(lat, .5))),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _Hud(label: 'p90', value: formatLatency(percentile(lat, .9))),
          ),
        ],
      ),
      const SizedBox(height: 10),
      Container(
        height: 40,
        alignment: lat.isEmpty ? Alignment.center : Alignment.bottomLeft,
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: tk.ruleStrong)),
        ),
        child: lat.isEmpty
            ? Text(l.bars, style: TkType.sans(fontSize: 12, color: tk.inkMuted))
            : Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final d in lat.length > 24 ? lat.sublist(lat.length - 24) : lat)
                    Padding(
                      padding: const EdgeInsets.only(right: 3),
                      child: Tooltip(
                        message: formatLatency(d),
                        child: Container(
                          width: 6,
                          height: 4 + 34 * d.inMilliseconds / maxMs,
                          decoration: BoxDecoration(color: tk.marigold, borderRadius: BorderRadius.circular(2)),
                        ),
                      ),
                    ),
                ],
              ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Divider(height: 1, color: tk.rule),
      ),
      Row(
        children: [
          Expanded(child: Text(l.didTitle, style: heading)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
            decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
            child: Text('${s.steps.length}', style: TkType.mono(fontSize: 12, color: tk.inkMuted)),
          ),
        ],
      ),
      const SizedBox(height: 4),
      Text(l.didSub, style: sub),
      const SizedBox(height: 10),
      if (s.steps.isEmpty)
        Container(
          padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 14),
          decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(14)),
          child: Column(
            children: [
              Icon(LucideIcons.listChecks, size: 22, color: tk.inkMuted),
              const SizedBox(height: 8),
              Text(
                l.stepsEmptyTitle,
                textAlign: TextAlign.center,
                style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
              ),
              const SizedBox(height: 4),
              Text(
                l.stepsEmptyBody,
                textAlign: TextAlign.center,
                style: TkType.sans(fontSize: 12.5, color: tk.inkMuted),
              ),
            ],
          ),
        )
      else
        for (final step in s.steps.reversed)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(LucideIcons.check, size: 15, color: tk.mintInk),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(step.text, style: TkType.sans(fontSize: 13.5, color: tk.ink)),
                ),
                const SizedBox(width: 8),
                Text(
                  '${step.at.hour.toString().padLeft(2, '0')}:${step.at.minute.toString().padLeft(2, '0')}:${step.at.second.toString().padLeft(2, '0')}',
                  style: TkType.mono(fontSize: 11.5, color: tk.inkMuted),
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
            child: Text(l.foot, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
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
  const _Hud({required this.label, required this.value});

  final String label;
  final String value;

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
            value,
            maxLines: 1,
            style: TkType.mono(fontSize: 20, fontWeight: FontWeight.w600, color: value == '–' ? tk.inkMuted : tk.ink),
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
