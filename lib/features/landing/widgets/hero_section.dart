import 'dart:math' as math;

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../landing_content.dart';
import 'hero_desk.dart';
import 'landing_kit.dart';

/// The hero: the tagline with "paperwork." highlighted in marigold, the lede, Get started
/// and See how it works, the three claims, and the exercise-book desk beside it (below it
/// on narrow screens).
class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context).width;
    final narrow = screen < 720;
    return Padding(
      padding: EdgeInsets.only(top: narrow ? 24 : 48, bottom: narrow ? 56 : 88),
      child: TkPageFrame(
        bottom: 0,
        child: LayoutBuilder(
          builder: (context, c) {
            final w = c.maxWidth;
            if (w >= 960) {
              final introW = math.min(560.0, w * .47);
              return Row(
                children: [
                  SizedBox(
                    width: introW,
                    child: _Intro(headline: (88 * introW / 560).clamp(56, 88).toDouble(), narrow: false),
                  ),
                  const SizedBox(width: 40),
                  const Expanded(child: HeroDesk()),
                ],
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Intro(headline: (w * .12).clamp(40, 76).toDouble(), narrow: narrow),
                const SizedBox(height: 32),
                Center(
                  child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 600), child: const HeroDesk()),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro({required this.headline, required this.narrow});

  final double headline;
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final scope = LandingScope.maybeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TkEntrance(index: 1, offset: 16, child: _Eyebrow()),
        const SizedBox(height: 24),
        TkEntrance(index: 2, offset: 16, child: _Headline(size: headline)),
        SizedBox(height: narrow ? 20 : 28),
        TkEntrance(
          index: 3,
          offset: 16,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              context.t.landing.hero.lede,
              style: TkType.sans(fontSize: narrow ? 17 : 20, color: tk.inkMuted).copyWith(height: narrow ? 28 / 17 : 32 / 20),
            ),
          ),
        ),
        SizedBox(height: narrow ? 28 : 36),
        TkEntrance(
          index: 4,
          offset: 16,
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              LandingCta(label: context.t.landing.hero.getStarted, arrow: true, onPressed: () => scope?.getStarted()),
              LandingCta(label: context.t.landing.hero.seeHow, icon: LucideIcons.circlePlay, style: LandingCtaStyle.outline, onPressed: () => scope?.scrollTo(LandingSection.how)),
            ],
          ),
        ),
        const SizedBox(height: 28),
        TkEntrance(
          index: 5,
          offset: 16,
          child: Wrap(
            spacing: 18,
            runSpacing: 8,
            children: [
              for (final claim in context.t.landing.hero.claims)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.check, size: 16, color: tk.mintInk),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(claim, style: withIndic(TkType.sans(fontSize: 14, color: tk.inkMuted))),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// "Meet Folio and Doodle" on marigold-soft with the AI spark, then the line about the classroom.
class _Eyebrow extends StatelessWidget {
  const _Eyebrow();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.fromLTRB(6, 6, 14, 6),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tk.rule),
      ),
      // A Wrap, so a longer language drops the line under the badge instead of overflowing on a phone.
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 10,
        runSpacing: 6,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TkSpark(size: 12, color: tk.marigoldInk),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    context.t.landing.hero.badge,
                    style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: tk.marigoldInk),
                  ),
                ),
              ],
            ),
          ),
          Text(context.t.landing.hero.eyebrow, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
        ],
      ),
    );
  }
}

/// "Teaching is more than paperwork." The swoosh under "paperwork." draws itself in once,
/// 700ms after the page opens.
class _Headline extends StatefulWidget {
  const _Headline({required this.size});

  final double size;

  @override
  State<_Headline> createState() => _HeadlineState();
}

class _HeadlineState extends State<_Headline> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (TkMotion.reduced(context)) {
      _c.value = 1;
    } else {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final hero = context.t.landing.hero;
    final style = TkType.display(fontSize: widget.size, color: tk.ink).copyWith(height: .98, letterSpacing: -.03 * widget.size);
    final draw = CurvedAnimation(
      parent: _c,
      curve: const Interval(700 / 1500, 1, curve: TkMotion.easeOut),
    );
    return Semantics(
      header: true,
      label: '${hero.headlineLead}${hero.headlineMark}${hero.headlineTail}',
      child: ExcludeSemantics(
        child: Text.rich(
          TextSpan(
            style: style,
            children: [
              TextSpan(text: hero.headlineLead),
              WidgetSpan(
                alignment: PlaceholderAlignment.baseline,
                baseline: TextBaseline.alphabetic,
                child: AnimatedBuilder(
                  animation: draw,
                  builder: (context, child) => CustomPaint(
                    painter: SwooshPainter(t: draw.value, color: tk.marigold, scale: widget.size / 88),
                    child: child,
                  ),
                  child: Text(hero.headlineMark, style: style, softWrap: false),
                ),
              ),
              if (hero.headlineTail.isNotEmpty) TextSpan(text: hero.headlineTail),
            ],
          ),
        ),
      ),
    );
  }
}
