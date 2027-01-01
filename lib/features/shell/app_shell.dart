import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../i18n/app_language.dart';
import '../../i18n/app_locale.dart';
import '../../ui/ui.dart';

/// One section in a dock. The labels are plain text: a shell builds its sections while it draws
/// (see [TeacherSection.all]), from the translations in the language showing then.
class ShellSection {
  const ShellSection(this.path, this.label, this.icon, {this.dot = false, this.dotColor, this.short, this.onPhone = true});

  final String path;
  final String label;
  final IconData icon;

  /// A dot after the label (the AI's section), in [dotColor] when it isn't Folio's.
  final bool dot;
  final Color Function(TarkloColors tk)? dotColor;

  /// A shorter label for the phone bottom bar.
  final String? short;

  /// Whether it gets a pill in the phone bottom bar (the rest live in the account menu).
  final bool onPhone;
}

/// The frame around every signed-in screen: the floating pill dock across the top (lockup,
/// section pills, actions, account). No sidebar. On phones the dock becomes a top bar plus a
/// bottom bar of pills. Teacher and student shells configure it.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.sections, required this.section, required this.homePath, required this.actions, required this.child, this.phoneActions});

  final List<ShellSection> sections;

  /// The selected section's path.
  final String section;
  final String homePath;

  /// Widgets on the right of the dock (bell, account…), on desktop.
  final List<Widget> actions;

  /// Widgets on the right of the phone top bar; defaults to [actions].
  final List<Widget>? phoneActions;
  final Widget child;

  static const phoneBreakpoint = 760.0;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final phone = MediaQuery.sizeOf(context).width < phoneBreakpoint;
    return Scaffold(
      backgroundColor: tk.paper,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _Dock(sections: sections, section: section, homePath: homePath, phone: phone, actions: phone ? (phoneActions ?? actions) : actions),
            Expanded(child: child),
          ],
        ),
      ),
      bottomNavigationBar: phone ? _BottomPills(sections: sections.where((s) => s.onPhone).toList(), section: section) : null,
    );
  }

  /// The section a location belongs to: the longest section path that prefixes it.
  static String sectionFor(List<ShellSection> sections, String location, {required String fallback}) {
    String? best;
    for (final s in sections) {
      if (location == s.path || location.startsWith('${s.path}/')) {
        if (best == null || s.path.length > best.length) best = s.path;
      }
    }
    return best ?? fallback;
  }
}

class _Dock extends StatelessWidget {
  const _Dock({required this.sections, required this.section, required this.homePath, required this.phone, required this.actions});

  final List<ShellSection> sections;
  final String section;
  final String homePath;
  final bool phone;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final evening = Theme.of(context).brightness == Brightness.dark;
    return TkEntrance(
      offset: -10,
      child: TkPageFrame(
        bottom: 0,
        child: SizedBox(
          height: phone ? 64 : 84,
          child: Row(
            children: [
              TkPressable(
                onTap: () => context.go(homePath),
                semanticLabel: context.t.shell.nav.home,
                focusRadius: TkSize.radiusSm,
                builder: (context, s) => SvgPicture.asset(evening ? TkAssets.lockupEvening : TkAssets.lockup, height: phone ? 26 : 30, semanticsLabel: 'Tarklo'), // i18n-ignore
              ),
              // The tabs sit in the middle of what the lockup and the actions leave. When a longer
              // language, or a narrow window, leaves them too little, they scroll sideways.
              if (phone)
                const Spacer()
              else
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Center(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: TkTabs<String>(
                          style: TkTabsStyle.cobalt,
                          selected: section,
                          onChanged: (p) => context.go(p),
                          tabs: [for (final s in sections) TkTab(value: s.path, label: s.label, dot: s.dot, dotColor: s.dotColor?.call(context.tk))],
                        ),
                      ),
                    ),
                  ),
                ),
              for (var i = 0; i < actions.length; i++) ...[if (i > 0) const SizedBox(width: 10), actions[i]],
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomPills extends StatelessWidget {
  const _BottomPills({required this.sections, required this.section});

  final List<ShellSection> sections;
  final String section;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 10),
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: tk.rule),
          boxShadow: TkShadow.float(context),
        ),
        child: Row(
          children: [
            for (final s in sections)
              Expanded(
                child: TkPressable(
                  onTap: () => context.go(s.path),
                  semanticLabel: s.label,
                  builder: (context, st) {
                    final on = s.path == section;
                    return AnimatedContainer(
                      duration: TkMotion.of(context, TkMotion.slide),
                      curve: TkMotion.spring,
                      height: 48,
                      decoration: BoxDecoration(color: on ? tk.action : tk.action.clear, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(s.icon, size: 18, color: on ? tk.onAction : tk.inkMuted),
                          const SizedBox(height: 2),
                          Text(
                            s.short ?? s.label,
                            style: TkType.sans(fontSize: 11, fontWeight: FontWeight.w500, color: on ? tk.onAction : tk.inkMuted),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The account avatar button that opens a menu. Shared by both shells. [languageAt] puts a
/// Language row in the menu: it shows the language in use ("Language · हिन्दी") and swaps the
/// account menu for a chooser of the four languages, each in its own script with the current one
/// checked. Choosing one switches the whole app, and the choice is kept.
class AccountAvatarMenu extends StatefulWidget {
  const AccountAvatarMenu({super.key, required this.initials, required this.items, this.tone = TkTone.marigold, this.languageAt});

  final String initials;
  final List<TkMenuItem> items;
  final TkTone tone;

  /// Where in [items] the Language row goes; null leaves it out.
  final int? languageAt;

  @override
  State<AccountAvatarMenu> createState() => _AccountAvatarMenuState();

  /// "Meera Iyer" → "MI".
  static String initialsOf(String name) {
    final parts = name.split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}

class _AccountAvatarMenuState extends State<AccountAvatarMenu> {
  /// Opens the language chooser; set while the avatar builds, called by the Language row.
  VoidCallback? _openLanguages;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.shell.account;
    final current = AppLanguage.current;
    final at = widget.languageAt?.clamp(0, widget.items.length);
    final items = at == null
        ? widget.items
        : [
            ...widget.items.take(at),
            TkMenuItem(
              label: l.language(name: current.native),
              icon: LucideIcons.languages,
              onTap: () => _openLanguages?.call(),
            ),
            ...widget.items.skip(at),
          ];
    return TkMenu(
      width: 260,
      items: items,
      builder: (context, open, isOpen) => TkMenu(
        width: 240,
        items: [
          TkMenuItem.header(l.languageTitle),
          for (final lang in AppLocale.values) TkMenuItem(label: lang.native, trailing: lang.english, checked: lang == current, onTap: () => AppLanguage.choose(lang)),
        ],
        builder: (context, openLanguages, languagesOpen) {
          _openLanguages = openLanguages;
          return TkPressable(
            onTap: open,
            semanticLabel: l.account,
            builder: (context, s) => AnimatedContainer(
              duration: TkMotion.of(context, TkMotion.hover),
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: s.hovered || isOpen || languagesOpen ? widget.tone.ink(tk) : widget.tone.ink(tk).clear, width: 2),
              ),
              child: TkAvatar(initials: widget.initials, size: 36, tone: widget.tone),
            ),
          );
        },
      ),
    );
  }
}
