import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/bank_logic.dart';
import 'bits.dart';

/// Questions (with the type mix), total marks (with marks a question) and the difficulty split.
/// Figures count up and the bars grow when they change.
class BankStats extends StatelessWidget {
  const BankStats({super.key, required this.questions, required this.bank});

  /// The bank's questions when loaded; the bank's own counts stand in until then.
  final List<QuestionSummary> questions;
  final Bank bank;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.stats;
    final count = bank.questionCount;
    final points = bank.totalPoints;
    final d = difficultyCounts(questions);
    final muted = TkType.sans(fontSize: 12, color: tk.inkMuted);
    final mono = TkType.mono(fontSize: 12, color: tk.inkMuted);
    final tiles = [
      _Stat(
        label: l.questions,
        value: count,
        below: Padding(
          padding: const EdgeInsets.only(top: 12),
          child: MixBar(mix: bank.typeMix),
        ),
      ),
      _Stat(
        label: l.totalMarks,
        value: points,
        below: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text.rich(
            TextSpan(
              style: muted,
              children: runSpans(valueRuns(l.about(value: mark1), [marksPerQuestion(points, count)]), mono),
            ),
          ),
        ),
      ),
      _Stat(
        label: l.difficulty,
        below: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            SegmentBar(height: 8, parts: [(d.easy, tk.mintInk), (d.medium, tk.inkMuted), (d.hard, tk.coralInk)]),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              children: [
                for (final (n, word) in [
                  (d.easy, difficultyLabel(Difficulty.easy).toLowerCase()),
                  (d.medium, difficultyLabel(Difficulty.medium).toLowerCase()),
                  (d.hard, difficultyLabel(Difficulty.hard).toLowerCase()),
                ])
                  Text.rich(
                    TextSpan(
                      style: muted,
                      children: [
                        TextSpan(text: '$n', style: mono),
                        TextSpan(text: ' $word'),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    ];
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 560) {
          return Column(
            children: [for (final t in tiles) Padding(padding: const EdgeInsets.only(bottom: 10), child: t)],
          );
        }
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < tiles.length; i++) ...[if (i > 0) const SizedBox(width: 12), Expanded(child: tiles[i])],
            ],
          ),
        );
      },
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, this.value, required this.below});

  final String label;
  final int? value;
  final Widget below;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TkOverline(label),
          if (value != null) ...[
            const SizedBox(height: 4),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: TkMotion.reduced(context) ? value!.toDouble() : 0, end: value!.toDouble()),
              duration: TkMotion.of(context, const Duration(milliseconds: 500)),
              curve: Curves.easeOutCubic,
              builder: (context, v, _) => Text('${v.round()}', style: TkType.display(fontSize: 28, color: tk.ink).copyWith(height: 1.1)),
            ),
          ],
          below,
        ],
      ),
    );
  }
}

/// Folio's tip in its marigold block. Dismissed for the rest of the visit; it folds away.
class FolioTip extends StatefulWidget {
  const FolioTip({super.key});

  /// Remembered while the app is open.
  static bool dismissed = false;

  @override
  State<FolioTip> createState() => _FolioTipState();
}

class _FolioTipState extends State<FolioTip> {
  bool _gone = FolioTip.dismissed;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return AnimatedSize(
      duration: TkMotion.of(context, const Duration(milliseconds: 300)),
      curve: TkMotion.easeOut,
      alignment: Alignment.topCenter,
      child: AnimatedOpacity(
        opacity: _gone ? 0 : 1,
        duration: TkMotion.of(context, const Duration(milliseconds: 200)),
        child: _gone
            ? const SizedBox(width: double.infinity)
            : Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
                  decoration: BoxDecoration(color: tk.folio, borderRadius: BorderRadius.circular(18)),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: tk.paperRaised, shape: BoxShape.circle),
                        child: const FolioMascot(size: 40, disc: true),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TkOverline('Folio', color: tk.onFolioMuted), // i18n-ignore
                            Text(
                              context.t.banks.stats.tip,
                              style: TkType.sans(fontSize: 14, color: tk.onFolio).copyWith(height: 20 / 14),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      TkIconButton(
                        icon: LucideIcons.x,
                        label: context.t.banks.common.dismiss,
                        color: tk.onFolio,
                        onPressed: () {
                          FolioTip.dismissed = true;
                          setState(() => _gone = true);
                        },
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
