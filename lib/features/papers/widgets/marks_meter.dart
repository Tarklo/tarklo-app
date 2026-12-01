import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import '../state/paper_logic.dart';
import '../state/paper_text.dart';

/// "X of Y marks", whether they add up, the easy / medium / hard split as one bar, and about
/// how long the paper takes to answer. The bar draws itself in once, then follows each change.
class MarksMeter extends StatefulWidget {
  const MarksMeter({super.key, required this.paper});

  final PaperDetail paper;

  @override
  State<MarksMeter> createState() => _MarksMeterState();
}

class _MarksMeterState extends State<MarksMeter> {
  bool _drawn = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _drawn = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.papers.meter;
    final p = widget.paper;
    final fit = marksFit(p.totalMarks, p.targetMarks);
    final (easy, medium, hard) = splitFractions(p.difficulty, p.totalMarks, p.targetMarks);
    final mono = TkType.mono(fontSize: 14, fontWeight: FontWeight.w700, color: tk.ink);
    final small = TkType.sans(fontSize: 13, color: tk.inkMuted);
    final smallMono = TkType.mono(fontSize: 13, color: tk.ink);

    final state = switch (fit.fit) {
      MarksFit.adds => Row(
        key: const ValueKey('adds'),
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.check, size: 15, color: tk.mintInk),
          const SizedBox(width: 5),
          Text(
            l.adds,
            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.mintInk),
          ),
        ],
      ),
      MarksFit.over => Row(
        key: const ValueKey('over'),
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.circleAlert, size: 15, color: tk.danger),
          const SizedBox(width: 5),
          Text(
            l.over(n: fit.delta),
            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.danger),
          ),
        ],
      ),
      MarksFit.under => Text(
        l.toGo(n: fit.delta),
        key: const ValueKey('under'),
        style: TkType.sans(fontSize: 14, color: tk.ink),
      ),
    };

    Widget segment(double f, Color c, double width) => AnimatedContainer(
      duration: TkMotion.of(context, const Duration(milliseconds: 500)),
      curve: TkMotion.easeOut,
      width: _drawn ? f * width : 0,
      height: 8,
      margin: EdgeInsets.only(right: f > 0 ? 2 : 0),
      color: c,
    );

    return Semantics(
      container: true,
      label: l.semantic(total: p.totalMarks, target: p.targetMarks, easy: p.difficulty.easy, medium: p.difficulty.medium, hard: p.difficulty.hard),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 16,
              runSpacing: 4,
              children: [
                Text.rich(
                  TextSpan(
                    style: TkType.sans(fontSize: 14, color: tk.ink),
                    children: [
                      // The total and the target, each in mono, in the order the language says them.
                      for (final (text, which) in valueRuns(l.ofTotal(total: mark1, target: mark2), ['${p.totalMarks}', '${p.targetMarks}']))
                        TextSpan(
                          text: text,
                          style: switch (which) {
                            0 => mono,
                            1 => TkType.mono(fontSize: 14, color: tk.ink),
                            _ => null,
                          },
                        ),
                    ],
                  ),
                ),
                AnimatedSwitcher(duration: TkMotion.of(context, const Duration(milliseconds: 200)), child: state),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(TkSize.radiusPill),
              child: Container(
                height: 8,
                color: tk.paperRaised,
                child: LayoutBuilder(
                  builder: (context, c) {
                    // Leave room for the 2px gaps between segments.
                    final w = (c.maxWidth - 6).clamp(0.0, double.infinity);
                    return Row(children: [segment(easy, tk.mintInk, w), segment(medium, tk.inkMuted, w), segment(hard, tk.coralInk, w)]);
                  },
                ),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 16,
              runSpacing: 4,
              children: [
                Wrap(
                  spacing: 12,
                  children: [
                    for (final (v, line) in [(p.difficulty.easy, l.easy), (p.difficulty.medium, l.medium), (p.difficulty.hard, l.hard)])
                      Text.rich(
                        TextSpan(
                          style: small,
                          children: [
                            for (final (text, which) in valueRuns(line(value: mark1), ['$v'])) TextSpan(text: text, style: which == null ? null : smallMono),
                          ],
                        ),
                      ),
                  ],
                ),
                Text(p.totalMarks == 0 ? l.none : l.toAnswer(about: aboutText(p.estimatedMinutes)), style: small),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
