import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../blocs/auth/auth_bloc.dart';
import '../../ui/ui.dart';
import 'app_shell.dart';
import 'notifications_bell.dart';

/// The student's sections, in dock order. Pilo's tab carries the marigold dot.
abstract final class StudentSection {
  static const all = [
    ShellSection('/student', 'Today', LucideIcons.house),
    ShellSection('/student/homework', 'Homework', LucideIcons.clipboardList),
    ShellSection('/student/classes', 'Classes', LucideIcons.usersRound),
    ShellSection('/student/progress', 'Progress', LucideIcons.chartLine, onPhone: false),
    ShellSection('/student/pilo', 'Pilo', LucideIcons.messageCircle, dot: true),
    ShellSection('/student/doubts', 'Doubts', LucideIcons.messageCircleQuestion),
  ];

  /// The section a location belongs to. A piece of work (`/student/assignments/…`) lives under
  /// Homework; the profile under Today.
  static String sectionFor(String location) {
    if (location.startsWith('/student/assignments')) return '/student/homework';
    return AppShell.sectionFor(all, location, fallback: '/student');
  }
}

/// The frame around every student screen. Calm side of the system: the same dock, a cobalt
/// avatar (the student's pen), no Zuro anywhere.
class StudentShell extends StatelessWidget {
  const StudentShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppShell(
      sections: StudentSection.all,
      section: StudentSection.sectionFor(location),
      homePath: '/student',
      actions: const [NotificationsBell(), _StudentAccount(phone: false)],
      phoneActions: const [NotificationsBell(), _StudentAccount(phone: true)],
      child: child,
    );
  }
}

class _StudentAccount extends StatelessWidget {
  const _StudentAccount({required this.phone});

  final bool phone;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthBloc>().state;
    final student = auth is AuthSignedInAsStudent ? auth.student : null;
    final name = student?.name.trim().isNotEmpty == true ? student!.name.trim() : (student?.email ?? 'Student');
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance,
      builder: (context, mode, _) => AccountAvatarMenu(
        initials: AccountAvatarMenu.initialsOf(name),
        tone: TkTone.cobalt,
        items: [
          TkMenuItem.header(name, subtitle: student?.email),
          TkMenuItem(label: 'Profile and settings', icon: LucideIcons.userRound, onTap: () => context.go('/student/profile')),
          TkMenuItem(label: 'My progress', icon: LucideIcons.chartLine, onTap: () => context.go('/student/progress')),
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
