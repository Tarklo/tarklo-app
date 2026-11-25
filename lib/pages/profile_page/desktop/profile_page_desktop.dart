import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../blocs/auth/auth_bloc.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ProfilePageDesktop extends StatelessWidget {
  const ProfilePageDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tk.paper,
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Profile', style: GoogleFonts.bricolageGrotesque(fontSize: 42, fontWeight: FontWeight.w500, color: Tk.ink)),
            BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                if (state is AuthSignedInAsTeacher) {
                  return Card(
                    color: Tk.paperSunk,
                    elevation: 4,
                    margin: const EdgeInsets.all(32),
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            radius: 50,
                            child: state.user.photoUrl == null
                                ? const Icon(LucideIcons.userRound, size: 60)
                                : ClipOval(child: Image.network(state.user.photoUrl!, fit: BoxFit.fill)),
                          ),
                          const SizedBox(height: 24),
                          Text(state.user.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 8),
                          Text(state.user.email, style: const TextStyle(fontSize: 18)),
                          const SizedBox(height: 32),
                          ElevatedButton.icon(
                            icon: const Icon(LucideIcons.logOut),
                            label: const Text('Sign Out'),
                            onPressed: () {
                              context.read<AuthBloc>().add(SignOut());
                              context.go('/');
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (state is Loading) {
                  return const CircularProgressIndicator();
                } else if (state is AuthFailure) {
                  return Text('Error: ${state.message}');
                } else {
                  return const Text('No user data available.');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
