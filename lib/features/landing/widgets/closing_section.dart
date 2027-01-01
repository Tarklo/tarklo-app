import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../landing_content.dart';
import 'landing_kit.dart';

/// The cobalt closing card: "Give your evenings back.", Get started and Sign in, with
/// Folio (done) and Doodle (proud) hovering beside it on ruled cobalt.
class ClosingCard extends StatelessWidget {
  const ClosingCard({super.key, required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final scope = LandingScope.maybeOf(context);
    final wide = width >= 900;
    final narrow = width < 600;
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            context.t.landing.closing.title,
            style: TkType.display(fontSize: (width * .06).clamp(38, 72).toDouble(), color: tk.onCobalt).copyWith(height: 1),
          ),
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Text(
            context.t.landing.closing.lede,
            style: TkType.sans(fontSize: narrow ? 17 : 20, color: tk.onCobalt.withValues(alpha: .92)).copyWith(height: 1.5),
          ),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            LandingCta(label: context.t.landing.closing.getStarted, arrow: true, style: LandingCtaStyle.onCobalt, onPressed: () => scope?.getStarted()),
            LandingCta(label: context.t.landing.closing.signIn, style: LandingCtaStyle.ghostOnCobalt, onPressed: () => scope?.signIn()),
          ],
        ),
      ],
    );
    final duo = _Duo(size: wide ? 170 : 120);
    return LandingReveal(
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(color: tk.cobalt, borderRadius: BorderRadius.circular(narrow ? 28 : 36)),
        child: CustomPaint(
          painter: LandingRulePainter(line: tk.onCobalt.withValues(alpha: .08), gap: 40, start: 39, margin: tk.coral.withValues(alpha: .7), marginX: narrow ? 20 : 48),
          child: Padding(
            padding: wide ? const EdgeInsets.symmetric(horizontal: 72, vertical: 80) : EdgeInsets.fromLTRB(narrow ? 40 : 72, 48, narrow ? 24 : 48, 40),
            child: wide
                ? Row(
                    children: [
                      Expanded(child: text),
                      const SizedBox(width: 40),
                      SizedBox(width: 360, height: 300, child: duo),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text,
                      const SizedBox(height: 32),
                      Align(
                        alignment: Alignment.centerRight,
                        child: SizedBox(width: 280, height: 210, child: duo),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _Duo extends StatelessWidget {
  const _Duo({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    Widget disc(Widget mascot) => Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 18 / 170),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Tk.ink.withValues(alpha: .18), blurRadius: 40, offset: const Offset(0, 18))],
      ),
      child: mascot,
    );
    final inner = size * (1 - 36 / 170);
    return ExcludeSemantics(
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 10,
            child: LandingBob(child: disc(LandingMascot.folio(FolioMood.done, size: inner))),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: LandingBob(
              period: const Duration(milliseconds: 3600),
              phase: 1.4 / 3.6,
              child: disc(LandingMascot.doodle(DoodleMood.proud, size: inner)),
            ),
          ),
        ],
      ),
    );
  }
}

/// The footer: lockup and line, Product links (to the sections), and the Company and Help
/// links, which have no pages yet and say so.
class LandingFooter extends StatelessWidget {
  const LandingFooter({super.key, required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final scope = LandingScope.maybeOf(context);
    final evening = landingEvening(context);
    final footer = context.t.landing.footer;
    final brand = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SvgPicture.asset(evening ? TkAssets.lockupEvening : TkAssets.lockup, height: 30, semanticsLabel: 'Tarklo'), // i18n-ignore
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Text(
            context.t.landing.footer.line,
            style: withIndic(TkType.sans(fontSize: 14, color: tk.inkMuted)).copyWith(height: 22 / 14),
          ),
        ),
      ],
    );
    final product = _Column(
      title: footer.productTitle,
      children: [
        for (final (label, section) in [
          (footer.folio, LandingSection.ais),
          (footer.doodle, LandingSection.students),
          (footer.features, LandingSection.features),
          (footer.how, LandingSection.how),
        ])
          _FooterLink(label: label, onTap: () => scope?.scrollTo(section)),
      ],
    );
    final pending = [
      for (final (title, labels) in [
        (footer.company.title, [footer.company.about, footer.company.contact, footer.company.careers]),
        (footer.help.title, [footer.help.helpCentre, footer.help.privacy, footer.help.terms]),
      ])
        _Column(
          title: title,
          soon: true,
          children: [
            for (final l in labels)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Text(l, style: TkType.sans(fontSize: 15, color: tk.inkMuted)),
              ),
          ],
        ),
    ];

    final Widget columns;
    if (width >= 900) {
      columns = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 14, child: brand),
          for (final c in [product, ...pending]) ...[const SizedBox(width: 40), Expanded(flex: 10, child: c)],
        ],
      );
    } else {
      columns = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          brand,
          const SizedBox(height: 36),
          Wrap(
            spacing: 40,
            runSpacing: 28,
            children: [
              for (final c in [product, ...pending]) SizedBox(width: width < 600 ? (width - 40) / 2 : 180, child: c),
            ],
          ),
        ],
      );
    }

    final small = TkType.sans(fontSize: 13, color: tk.inkMuted);
    return Padding(
      padding: const EdgeInsets.only(top: 64, bottom: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          columns,
          const SizedBox(height: 48),
          Container(
            padding: const EdgeInsets.only(top: 24),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: tk.rule)),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 24,
              runSpacing: 8,
              children: [
                Text('© ${DateTime.now().year} Tarklo', style: small), // i18n-ignore
                Text(footer.madeFor, style: small),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Column extends StatelessWidget {
  const _Column({required this.title, required this.children, this.soon = false});

  final String title;
  final List<Widget> children;

  /// The links have no pages yet: a "Coming soon" tag sits beside the heading.
  final bool soon;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 14),
          child: Wrap(
            spacing: 8,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                title.toUpperCase(),
                style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.inkMuted).copyWith(letterSpacing: 1.04),
              ),
              if (soon) TkTag(context.t.landing.footer.comingSoon),
            ],
          ),
        ),
        ...children,
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: label,
      pressScale: .98,
      focusRadius: TkSize.radiusXs,
      builder: (context, s) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: AnimatedDefaultTextStyle(
          duration: TkMotion.of(context, TkMotion.hover),
          style: TkType.sans(fontSize: 15, color: s.hovered ? tk.cobalt : tk.ink),
          child: Text(label),
        ),
      ),
    );
  }
}
