import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import 'landing_kit.dart';

/// How it works: Make, Mark, Grow, each numbered in its pen (cobalt, coral, mint). The
/// cards rise in one after another and lift on hover. They stack on narrow screens.
class HowSection extends StatelessWidget {
  const HowSection({super.key, required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final cards = [
      for (final (i, s) in context.t.landing.how.steps.indexed)
        LandingReveal(
          index: i,
          child: _StepCard(number: i + 1, title: s.title, body: s.body),
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LandingReveal(
          child: Align(
            alignment: Alignment.centerLeft,
            child: LandingSectionHead(overline: context.t.landing.how.overline, title: context.t.landing.how.title, width: width),
          ),
        ),
        const SizedBox(height: 48),
        if (width >= 820)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, c) in cards.indexed) ...[if (i > 0) const SizedBox(width: 20), Expanded(child: c)],
              ],
            ),
          )
        else
          for (final (i, c) in cards.indexed) ...[if (i > 0) const SizedBox(height: 16), c],
      ],
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({required this.number, required this.title, required this.body});

  final int number;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final (bg, fg) = switch (number) {
      1 => (tk.cobalt, tk.onCobalt),
      2 => (tk.coral, tk.onCoral),
      _ => (tk.mint, tk.onMint),
    };
    return LandingLift(
      builder: (context, hovered) => Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: tk.rule),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 64,
              height: 64,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
              child: Text('$number', style: TkType.display(fontSize: 30, color: fg).copyWith(height: 1)),
            ),
            const SizedBox(height: 22),
            Text(title, style: TkType.display(fontSize: 28, color: tk.ink).copyWith(height: 1.1)),
            const SizedBox(height: 8),
            Text(
              body,
              style: TkType.sans(fontSize: 16, color: tk.inkMuted).copyWith(height: 25 / 16),
            ),
          ],
        ),
      ),
    );
  }
}
