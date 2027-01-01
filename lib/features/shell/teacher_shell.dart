import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../blocs/auth/auth_bloc.dart';
import '../../i18n/app_locale.dart';
import '../../ui/ui.dart';
import 'app_shell.dart';
import 'notifications_bell.dart';

/// The teacher's sections, in dock order. Read while a screen draws: the names are in the language
/// showing at that moment.
abstract final class TeacherSection {
  static List<ShellSection> get all {
    final l = t.shell.nav;
    return [
      ShellSection('/home', l.today, LucideIcons.house),
      ShellSection('/classes', l.classes, LucideIcons.usersRound),
      ShellSection('/doubts', l.doubts, LucideIcons.messageCircleQuestion),
      ShellSection('/banks', l.banks, LucideIcons.library, short: l.banksShort),
      ShellSection('/papers', l.papers, LucideIcons.fileText, onPhone: false),
      ShellSection('/folio', 'Folio', LucideIcons.messageCircle, dot: true), // i18n-ignore
      ShellSection('/reports', l.reports, LucideIcons.chartColumn, onPhone: false),
    ];
  }

  /// The section a location belongs to (`/assignments/new` lives under Classes).
  static String sectionFor(String location) {
    if (location.startsWith('/assignments')) return '/classes';
    // Profile and settings is reached from the account menu: no pill is lit.
    if (location == '/profile' || location.startsWith('/profile/')) return '/profile';
    return AppShell.sectionFor(all, location, fallback: '/home');
  }
}

/// The frame around every teacher screen: the pill dock with search, notifications and the
/// account menu. On phones, Papers and Reports move into the account menu.
class TeacherShell extends StatelessWidget {
  const TeacherShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppShell(
      sections: TeacherSection.all,
      section: TeacherSection.sectionFor(location),
      homePath: '/home',
      actions: [
        TkIconButton(icon: LucideIcons.search, label: context.t.shell.account.searchQuestions, style: TkIconButtonStyle.round, onPressed: () => context.go('/banks?search=1')),
        const NotificationsBell(),
        const _TeacherAccount(phone: false),
      ],
      phoneActions: const [NotificationsBell(), _TeacherAccount(phone: true)],
      child: child,
    );
  }
}

class _TeacherAccount extends StatelessWidget {
  const _TeacherAccount({required this.phone});

  final bool phone;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthBloc>().state;
    final teacher = auth is AuthSignedInAsTeacher ? auth.teacher : null;
    final t = context.t.shell;
    final name = teacher?.name.trim().isNotEmpty == true ? teacher!.name.trim() : (teacher?.email ?? t.roles.teacher);
    final subjects = teacher?.subjects ?? const <String>[];
    // The Language row goes after these (AccountAvatarMenu builds it, and the chooser it opens).
    final top = [
      TkMenuItem.header(name, subtitle: subjects.isEmpty ? teacher?.email : subjects.join(', ')),
      TkMenuItem(label: t.account.profile, icon: LucideIcons.settings, onTap: () => context.go('/profile')),
      if (phone) ...[
        TkMenuItem(label: t.nav.papers, icon: LucideIcons.fileText, onTap: () => context.go('/papers')),
        TkMenuItem(label: t.nav.reports, icon: LucideIcons.chartColumn, onTap: () => context.go('/reports')),
      ],
    ];
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance,
      builder: (context, mode, _) => AccountAvatarMenu(
        initials: AccountAvatarMenu.initialsOf(name),
        languageAt: top.length,
        items: [
          ...top,
          TkMenuItem(
            label: mode == ThemeMode.dark ? t.account.dayTheme : t.account.eveningTheme,
            icon: mode == ThemeMode.dark ? LucideIcons.sun : LucideIcons.moon,
            onTap: ThemeController.instance.toggle,
          ),
          const TkMenuItem.divider(),
          TkMenuItem(label: t.account.signOut, icon: LucideIcons.logOut, onTap: () => context.read<AuthBloc>().add(SignOut())),
        ],
      ),
    );
  }
}
