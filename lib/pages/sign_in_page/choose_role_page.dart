import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tarklo/blocs/auth/auth_bloc.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ChooseRolePage extends StatelessWidget {
  const ChooseRolePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is! AuthSignedInAsAnonymous) {
          context.go('/');
        }

        if (state is AuthSignedInAsTeacher) {
          context.go('/teacher-dashboard');
        }

        if (state is AuthSignedInAsStudent) {
          context.go('/student');
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Tk.paper,
          body: Center(
            child: Container(
              width: 900,
              height: 800,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Tk.inkMuted.withValues(alpha: 0.5), spreadRadius: 5, blurRadius: 7, offset: const Offset(0, 3))],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: FilledButton.tonal(
                      onPressed: () {
                        context.read<AuthBloc>().add(ChooseTeacherRole(user: (state as AuthSignedInAsAnonymous).user));
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Tk.ink,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(20), bottomLeft: Radius.circular(20)),
                        ),
                        padding: const EdgeInsets.all(40),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(color: Tk.ink, borderRadius: BorderRadius.circular(8)),
                            child: Icon(LucideIcons.userRound, size: 100, color: Colors.white),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            context.t.shell.roles.teacher,
                            style: LocaleSettings.currentLocale.script(GoogleFonts.bricolageGrotesque(fontSize: 32, fontWeight: FontWeight.w400)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(width: 1, height: 800, color: Tk.inkMuted.withValues(alpha: 0.5)),
                  Expanded(
                    child: FilledButton.tonal(
                      onPressed: () {
                        context.read<AuthBloc>().add(ChooseStudentRole(user: (state as AuthSignedInAsAnonymous).user));
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Tk.ink,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(topRight: Radius.circular(20), bottomRight: Radius.circular(20)),
                        ),
                        padding: const EdgeInsets.all(40),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(color: Tk.ink, borderRadius: BorderRadius.circular(8)),
                            child: Icon(LucideIcons.graduationCap, size: 100, color: Colors.white),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            context.t.shell.roles.student,
                            style: LocaleSettings.currentLocale.script(GoogleFonts.bricolageGrotesque(fontSize: 32, fontWeight: FontWeight.w400)),
                          ),
                        ],
                      ),
                    ),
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
