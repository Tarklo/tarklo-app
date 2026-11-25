import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

import '../widgets/google_sign_in_control.dart';
import 'package:tarklo/theme/tarklo_theme.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class SignInOptionsDesktop extends StatelessWidget {
  const SignInOptionsDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 70),
      child: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: 500, // Minimum height to maintain layout
          ),
          child: IntrinsicHeight(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 30),
                Text(
                  'Sign In', // Use localized string
                  style: GoogleFonts.bricolageGrotesque(
                    fontSize: 70,
                    fontWeight: FontWeight.w400
                  ),
                ),
                SizedBox(height: 80),

                const GoogleSignInControl(),

                const SizedBox(height: 50),

                // Email Sign In Button
                OutlinedButton(
                  onPressed: () {
                    context.go('/sign-in/email');
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    minimumSize: const Size(double.infinity, 80),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        LucideIcons.mail,
                        size: 35,
                        color: Tk.ink,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Email', // Use localized string
                        style: GoogleFonts.bricolageGrotesque(fontSize: 30, color: Tk.ink),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
