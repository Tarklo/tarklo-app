import 'dart:ui' as ui;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../ui/ui.dart';
import '../landing_content.dart';
import '../state/language_choice.dart';
import 'landing_kit.dart';

/// The landing page's own sticky nav (it sits outside the teacher shell): the lockup, the
/// section links with a soft pill that follows the pointer, the language picker, Sign in
/// and Get started. Once the page scrolls it takes a frosted paper ground and a hairline.
/// Narrow screens fold the section links (and, on phones, Sign in) into a menu.
class LandingNav extends StatelessWidget {
  const LandingNav({super.key, required this.stuck, required this.language});

  final bool stuck;
  final LanguageChoice language;

  static const wideBreakpoint = 1160.0;
  static const phoneBreakpoint = 600.0;

  /// The nav's height in each state, so the page can leave room for it.
  static double heightFor(double screen, {required bool stuck}) => (screen < phoneBreakpoint ? 40 : 42) + (stuck ? 20 : 32);

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final scope = LandingScope.maybeOf(context)!;
    final screen = MediaQuery.sizeOf(context).width;
    final wide = screen >= wideBreakpoint;
    final phone = screen < phoneBreakpoint;
    final evening = landingEvening(context);
    final d = TkMotion.of(context, const Duration(milliseconds: 200));
    final getStarted = TkButton(label: 'Get started', trailingIcon: phone ? null : LucideIcons.arrowRight, onPressed: scope.getStarted);
    final actions = [
      _LanguagePicker(language: language, compact: phone),
      SizedBox(width: phone ? 6 : 10),
      if (!phone) ...[TkButton(label: 'Sign in', variant: TkButtonVariant.ghost, onPressed: scope.signIn), const SizedBox(width: 6)],
      if (wide) getStarted else Flexible(child: getStarted),
      if (!wide) ...[SizedBox(width: phone ? 6 : 10), _SectionMenu(withSignIn: phone)],
    ];

    final bar = AnimatedContainer(
      duration: d,
      curve: TkMotion.easeOut,
      padding: EdgeInsets.symmetric(vertical: stuck ? 10 : 16),
      decoration: BoxDecoration(
        color: stuck ? tk.paper.withValues(alpha: .88) : tk.paper.withValues(alpha: 0),
        border: Border(bottom: BorderSide(color: stuck ? tk.rule : tk.rule.withValues(alpha: 0))),
      ),
      child: TkPageFrame(
        bottom: 0,
        child: SizedBox(
          height: phone ? 40 : 42,
          child: Row(
            children: [
              TkPressable(
                onTap: () => scope.scrollTo(null),
                semanticLabel: 'Tarklo home',
                focusRadius: TkSize.radiusSm,
                builder: (context, s) => SvgPicture.asset(evening ? TkAssets.lockupEvening : TkAssets.lockup, height: phone ? 26 : 32, excludeFromSemantics: true),
              ),
              if (wide) ...[
                const SizedBox(width: 48),
                // The links fit from the wide breakpoint up; if a longer language ever doesn't,
                // they scroll rather than push the buttons off the bar.
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: _SectionLinks(onTap: scope.scrollTo),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ...actions,
              ] else ...[
                const SizedBox(width: 12),
                // The only flexible child, so Get started gives way (ellipsis) before anything overflows.
                Expanded(
                  child: Row(mainAxisAlignment: MainAxisAlignment.end, children: actions),
                ),
              ],
            ],
          ),
        ),
      ),
    );

    return ClipRect(
      child: BackdropFilter(enabled: stuck, filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10), child: bar),
    );
  }
}

/// The section links in a raised pill. A paper-sunk pill slides under whichever link the
/// pointer is over, and fades when it leaves.
class _SectionLinks extends StatefulWidget {
  const _SectionLinks({required this.onTap});

  final void Function(LandingSection? section) onTap;

  @override
  State<_SectionLinks> createState() => _SectionLinksState();
}

class _SectionLinksState extends State<_SectionLinks> {
  final _stack = GlobalKey();
  final _keys = {for (final s in LandingSection.values) s: GlobalKey()};
  Rect? _pill;
  bool _show = false;
  LandingSection? _hovered;

  void _over(LandingSection s) {
    final stack = _stack.currentContext?.findRenderObject() as RenderBox?;
    final link = _keys[s]!.currentContext?.findRenderObject() as RenderBox?;
    if (stack == null || link == null) return;
    setState(() {
      _pill = link.localToGlobal(Offset.zero, ancestor: stack) & link.size;
      _show = true;
      _hovered = s;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final slide = TkMotion.of(context, const Duration(milliseconds: 300));
    return MouseRegion(
      onExit: (_) => setState(() {
        _show = false;
        _hovered = null;
      }),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: tk.rule),
        ),
        child: Stack(
          key: _stack,
          children: [
            if (_pill != null)
              AnimatedPositioned(
                duration: slide,
                curve: TkMotion.spring,
                left: _pill!.left,
                top: _pill!.top,
                width: _pill!.width,
                height: _pill!.height,
                child: AnimatedOpacity(
                  opacity: _show ? 1 : 0,
                  duration: TkMotion.of(context, TkMotion.hover),
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
                  ),
                ),
              ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final s in LandingSection.values)
                  Padding(
                    padding: EdgeInsets.only(left: s.index == 0 ? 0 : 2),
                    child: MouseRegion(
                      onEnter: (_) => _over(s),
                      child: TkPressable(
                        key: _keys[s],
                        onTap: () => widget.onTap(s),
                        semanticLabel: s.label,
                        builder: (context, st) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: AnimatedDefaultTextStyle(
                            duration: TkMotion.of(context, TkMotion.hover),
                            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: _hovered == s || st.focused ? tk.ink : tk.inkMuted),
                            child: Text(s.label),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The section links (and Sign in on phones) folded into a menu.
class _SectionMenu extends StatelessWidget {
  const _SectionMenu({required this.withSignIn});

  final bool withSignIn;

  @override
  Widget build(BuildContext context) {
    final scope = LandingScope.maybeOf(context)!;
    return TkMenu(
      width: 220,
      items: [
        for (final s in LandingSection.values) TkMenuItem(label: s.label, onTap: () => scope.scrollTo(s)),
        if (withSignIn) ...[const TkMenuItem.divider(), TkMenuItem(label: 'Sign in', icon: LucideIcons.logIn, onTap: scope.signIn)],
      ],
      builder: (context, open, isOpen) => TkIconButton(
        icon: isOpen ? LucideIcons.x : LucideIcons.menu,
        label: isOpen ? 'Close menu' : 'Open menu',
        style: TkIconButtonStyle.round,
        active: isOpen,
        onPressed: open,
      ),
    );
  }
}

/// The language picker. The choice is kept for sign in; the name changes with the
/// "changing text" motion (old fades up 3px and out, new fades in from 3px below).
class _LanguagePicker extends StatelessWidget {
  const _LanguagePicker({required this.language, required this.compact});

  final LanguageChoice language;

  /// Phones: the globe and chevron only.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return ValueListenableBuilder<String>(
      valueListenable: language,
      builder: (context, code, _) {
        final current = landingLanguage(code);
        return TkMenu(
          width: 220,
          items: [for (final l in landingLanguages) TkMenuItem(label: l.native, trailing: l.english, checked: l.code == code, onTap: () => language.choose(l.code))],
          builder: (context, open, isOpen) => TkPressable(
            onTap: open,
            semanticLabel: 'Language: ${current.english}',
            builder: (context, s) => AnimatedContainer(
              duration: TkMotion.of(context, TkMotion.hover),
              height: 40,
              padding: EdgeInsets.symmetric(horizontal: compact ? 9 : 12),
              decoration: BoxDecoration(
                color: s.hovered || isOpen ? tk.paperSunk : tk.paperSunk.withValues(alpha: 0),
                borderRadius: BorderRadius.circular(TkSize.radiusPill),
                border: Border.all(color: tk.rule),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(LucideIcons.globe, size: 18, color: tk.ink),
                  if (!compact) ...[
                    const SizedBox(width: 6),
                    AnimatedSize(
                      duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                      curve: TkMotion.easeOut,
                      child: _ChangingText(
                        current.native,
                        style: withIndic(TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink)),
                      ),
                    ),
                  ],
                  const SizedBox(width: 6),
                  AnimatedRotation(
                    turns: isOpen ? .5 : 0,
                    duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                    curve: TkMotion.easeOut,
                    child: Icon(LucideIcons.chevronDown, size: 14, color: tk.inkMuted),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Text that changes with the brand book's "changing text" motion: the old text fades up
/// 3px and out over 110ms, the new fades in from 3px below over 200ms.
class _ChangingText extends StatelessWidget {
  const _ChangingText(this.text, {required this.style});

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final key = ValueKey(text);
    return AnimatedSwitcher(
      duration: TkMotion.of(context, const Duration(milliseconds: 200)),
      reverseDuration: TkMotion.of(context, const Duration(milliseconds: 110)),
      switchInCurve: TkMotion.easeOut,
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (current, previous) => Stack(alignment: Alignment.centerLeft, children: [...previous, ?current]),
      transitionBuilder: (child, animation) {
        final incoming = child.key == key;
        return AnimatedBuilder(
          animation: animation,
          builder: (context, c) => Opacity(
            opacity: animation.value.clamp(0, 1),
            child: Transform.translate(offset: Offset(0, (incoming ? 3 : -3) * (1 - animation.value)), child: c),
          ),
          child: child,
        );
      },
      child: Text(text, key: key, style: style, maxLines: 1),
    );
  }
}
