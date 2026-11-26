import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../blocs/auth/auth_bloc.dart';
import '../../ui/ui.dart';
import 'notifications_bell.dart';

/// The teacher's sections, in dock order.
class TeacherSection {
  const TeacherSection(this.path, this.label, this.icon, {this.dot = false});

  final String path;
  final String label;
  final IconData icon;

  /// A marigold dot after the label (Zuro).
  final bool dot;

  static const all = [
    TeacherSection('/home', 'Today', LucideIcons.house),
    TeacherSection('/classes', 'Classes', LucideIcons.usersRound),
    TeacherSection('/banks', 'Question banks', LucideIcons.library),
    TeacherSection('/papers', 'Papers', LucideIcons.fileText),
    TeacherSection('/zuro', 'Zuro', LucideIcons.messageCircle, dot: true),
    TeacherSection('/reports', 'Reports', LucideIcons.chartColumn),
  ];

  /// The section a location belongs to (`/assignments/new` lives under Classes).
  static String sectionFor(String location) {
    if (location.startsWith('/assignments')) return '/classes';
    for (final s in all) {
      if (location == s.path || location.startsWith('${s.path}/')) return s.path;
    }
    return '/home';
  }
}

/// The frame around every teacher screen: the floating pill dock across the top (lockup,
/// section pills, search, notifications, account). No sidebar. On phones the dock becomes
/// a top bar plus a bottom bar of five pills, with Reports in the account menu.
class TeacherShell extends StatelessWidget {
  const TeacherShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  static const phoneBreakpoint = 760.0;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final phone = MediaQuery.sizeOf(context).width < phoneBreakpoint;
    final section = TeacherSection.sectionFor(location);
    return Scaffold(
      backgroundColor: tk.paper,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _Dock(section: section, phone: phone),
            Expanded(child: child),
          ],
        ),
      ),
      bottomNavigationBar: phone ? _BottomPills(section: section) : null,
    );
  }
}

class _Dock extends StatelessWidget {
  const _Dock({required this.section, required this.phone});

  final String section;
  final bool phone;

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
                onTap: () => context.go('/home'),
                semanticLabel: 'Tarklo, go to Today',
                focusRadius: TkSize.radiusSm,
                builder: (context, s) => SvgPicture.asset(evening ? TkAssets.lockupEvening : TkAssets.lockup, height: phone ? 26 : 30, semanticsLabel: 'Tarklo'),
              ),
              const Spacer(),
              if (!phone)
                Flexible(
                  flex: 0,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: TkTabs<String>(
                      style: TkTabsStyle.cobalt,
                      selected: section,
                      onChanged: (p) => context.go(p),
                      tabs: [for (final s in TeacherSection.all) TkTab(value: s.path, label: s.label, dot: s.dot)],
                    ),
                  ),
                ),
              const Spacer(),
              if (!phone) ...[
                TkIconButton(icon: LucideIcons.search, label: 'Search questions', style: TkIconButtonStyle.round, onPressed: () => context.go('/banks?search=1')),
                const SizedBox(width: 10),
              ],
              const NotificationsBell(),
              const SizedBox(width: 10),
              _AccountMenu(phone: phone),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountMenu extends StatelessWidget {
  const _AccountMenu({required this.phone});

  final bool phone;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final auth = context.watch<AuthBloc>().state;
    final teacher = auth is AuthSignedInAsTeacher ? auth.teacher : null;
    final name = teacher?.name.trim().isNotEmpty == true ? teacher!.name.trim() : (teacher?.email ?? 'Teacher');
    final subjects = teacher?.subjects ?? const <String>[];
    final initials = _initials(name);
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance,
      builder: (context, mode, _) => TkMenu(
        width: 260,
        items: [
          TkMenuItem.header(name, subtitle: subjects.isEmpty ? teacher?.email : subjects.join(', ')),
          TkMenuItem(label: 'Profile and settings', icon: LucideIcons.settings, onTap: () => context.go('/profile')),
          if (phone) TkMenuItem(label: 'Reports', icon: LucideIcons.chartColumn, onTap: () => context.go('/reports')),
          const TkMenuItem(label: 'Language · English', icon: LucideIcons.languages),
          TkMenuItem(
            label: mode == ThemeMode.dark ? 'Day theme' : 'Evening theme',
            icon: mode == ThemeMode.dark ? LucideIcons.sun : LucideIcons.moon,
            onTap: ThemeController.instance.toggle,
          ),
          const TkMenuItem.divider(),
          TkMenuItem(label: 'Sign out', icon: LucideIcons.logOut, onTap: () => context.read<AuthBloc>().add(SignOut())),
        ],
        builder: (context, open, isOpen) => TkPressable(
          onTap: open,
          semanticLabel: 'Account',
          builder: (context, s) => AnimatedContainer(
            duration: TkMotion.of(context, TkMotion.hover),
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: s.hovered || isOpen ? tk.marigoldInk : Colors.transparent, width: 2),
            ),
            child: TkAvatar(initials: initials, size: 36, tone: TkTone.marigold),
          ),
        ),
      ),
    );
  }

  static String _initials(String name) {
    final parts = name.split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return 'T';
    if (parts.length == 1) return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}

class _BottomPills extends StatelessWidget {
  const _BottomPills({required this.section});

  final String section;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final items = TeacherSection.all.where((s) => s.path != '/reports').toList();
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
            for (final s in items)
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
                      decoration: BoxDecoration(color: on ? tk.cobalt : Colors.transparent, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(s.icon, size: 18, color: on ? tk.onCobalt : tk.inkMuted),
                          const SizedBox(height: 2),
                          Text(
                            s.path == '/banks' ? 'Banks' : s.label,
                            style: TkType.sans(fontSize: 11, fontWeight: FontWeight.w500, color: on ? tk.onCobalt : tk.inkMuted),
                            maxLines: 1,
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
