import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../blocs/auth/auth_bloc.dart';
import '../../i18n/app_locale.dart';
import '../../ui/ui.dart';
import 'app_shell.dart';
import 'notifications_bell.dart';

Color _doodleDot(TarkloColors tk) => tk.marigold;

/// The student's sections, in dock order. Doodle's tab carries the marigold dot. Read while a screen
/// draws: the names are in the language showing at that moment.
abstract final class StudentSection {
  static List<ShellSection> get all {
    final l = t.shell.nav;
    return [
      ShellSection('/student', l.today, LucideIcons.house),
      ShellSection('/student/homework', l.homework, LucideIcons.clipboardList),
      ShellSection('/student/classes', l.classes, LucideIcons.usersRound),
      ShellSection('/student/progress', l.progress, LucideIcons.chartLine, onPhone: false),
      ShellSection('/student/doodle', 'Doodle', LucideIcons.messageCircle, dot: true, dotColor: _doodleDot), // i18n-ignore
      ShellSection('/student/doubts', l.doubts, LucideIcons.messageCircleQuestion),
    ];
  }

  /// The section a location belongs to. A piece of work (`/student/assignments/…`) lives under
  /// Homework; the profile under Today.
  static String sectionFor(String location) {
    if (location.startsWith('/student/assignments')) return '/student/homework';
    return AppShell.sectionFor(all, location, fallback: '/student');
  }
}

/// The frame around every student screen. Calm side of the system: the same dock, a cobalt
/// avatar (the student's pen), no Folio anywhere.
class StudentShell extends StatelessWidget {
  const StudentShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Marigold is the action colour on every student screen, and in the menus and sheets they open.
    return Theme(
      data: Theme.of(context).brightness == Brightness.dark ? TarkloTheme.studentEvening : TarkloTheme.studentDay,
      child: AppShell(
        sections: StudentSection.all,
        section: StudentSection.sectionFor(location),
        homePath: '/student',
        actions: const [NotificationsBell(student: true), _StudentAccount(phone: false)],
        phoneActions: const [NotificationsBell(student: true), _StudentAccount(phone: true)],
        child: child,
      ),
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
    final t = context.t.shell;
    final name = student?.name.trim().isNotEmpty == true ? student!.name.trim() : (student?.email ?? t.roles.student);
    // The Language row goes after these (AccountAvatarMenu builds it, and the chooser it opens).
    final top = [
      TkMenuItem.header(name, subtitle: student?.email),
      TkMenuItem(label: t.account.profile, icon: LucideIcons.userRound, onTap: () => context.go('/student/profile')),
      TkMenuItem(label: t.account.myProgress, icon: LucideIcons.chartLine, onTap: () => context.go('/student/progress')),
    ];
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance,
      builder: (context, mode, _) => AccountAvatarMenu(
        initials: AccountAvatarMenu.initialsOf(name),
        tone: TkTone.cobalt,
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
