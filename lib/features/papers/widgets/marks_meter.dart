import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../ui/ui.dart';
import '../state/paper_logic.dart';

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
            'Marks add up',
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
            '${fit.delta} ${fit.delta == 1 ? 'mark' : 'marks'} over',
            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.danger),
          ),
        ],
      ),
      MarksFit.under => Text(
        '${fit.delta} ${fit.delta == 1 ? 'mark' : 'marks'} to go',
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
      label: '${p.totalMarks} of ${p.targetMarks} marks. ${p.difficulty.easy} easy, ${p.difficulty.medium} medium, ${p.difficulty.hard} hard.',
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
                      TextSpan(text: '${p.totalMarks}', style: mono),
                      const TextSpan(text: ' of '),
                      TextSpan(
                        text: '${p.targetMarks}',
                        style: TkType.mono(fontSize: 14, color: tk.ink),
                      ),
                      const TextSpan(text: ' marks'),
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
                    for (final (v, label) in [(p.difficulty.easy, 'easy'), (p.difficulty.medium, 'medium'), (p.difficulty.hard, 'hard')])
                      Text.rich(
                        TextSpan(
                          style: small,
                          children: [
                            TextSpan(text: '$v', style: smallMono),
                            TextSpan(text: ' $label'),
                          ],
                        ),
                      ),
                  ],
                ),
                Text(p.totalMarks == 0 ? 'No questions yet' : '${tkAbout(p.estimatedMinutes)} to answer', style: small),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
