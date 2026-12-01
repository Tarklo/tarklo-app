import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../blocs/auth/auth_bloc.dart';
import '../../ui/ui.dart';
import 'app_shell.dart';
import 'notifications_bell.dart';

/// The teacher's sections, in dock order.
abstract final class TeacherSection {
  static const all = [
    ShellSection('/home', 'Today', LucideIcons.house),
    ShellSection('/classes', 'Classes', LucideIcons.usersRound),
    ShellSection('/doubts', 'Doubts', LucideIcons.messageCircleQuestion),
    ShellSection('/banks', 'Question banks', LucideIcons.library, short: 'Banks'),
    ShellSection('/papers', 'Papers', LucideIcons.fileText, onPhone: false),
    ShellSection('/zuro', 'Zuro', LucideIcons.messageCircle, dot: true),
    ShellSection('/reports', 'Reports', LucideIcons.chartColumn, onPhone: false),
  ];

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
        TkIconButton(icon: LucideIcons.search, label: 'Search questions', style: TkIconButtonStyle.round, onPressed: () => context.go('/banks?search=1')),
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
    final name = teacher?.name.trim().isNotEmpty == true ? teacher!.name.trim() : (teacher?.email ?? 'Teacher');
    final subjects = teacher?.subjects ?? const <String>[];
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance,
      builder: (context, mode, _) => AccountAvatarMenu(
        initials: AccountAvatarMenu.initialsOf(name),
        items: [
          TkMenuItem.header(name, subtitle: subjects.isEmpty ? teacher?.email : subjects.join(', ')),
          TkMenuItem(label: 'Profile and settings', icon: LucideIcons.settings, onTap: () => context.go('/profile')),
          if (phone) ...[
            TkMenuItem(label: 'Papers', icon: LucideIcons.fileText, onTap: () => context.go('/papers')),
            TkMenuItem(label: 'Reports', icon: LucideIcons.chartColumn, onTap: () => context.go('/reports')),
          ],
          const TkMenuItem(label: 'Language · English', icon: LucideIcons.languages),
          TkMenuItem(
            label: mode == ThemeMode.dark ? 'Day theme' : 'Evening theme',
            icon: mode == ThemeMode.dark ? LucideIcons.sun : LucideIcons.moon,
            onTap: ThemeController.instance.toggle,
          ),
          const TkMenuItem.divider(),
          TkMenuItem(label: 'Sign out', icon: LucideIcons.logOut, onTap: () => context.read<AuthBloc>().add(SignOut())),
        ],
      ),
    );
  }
}
