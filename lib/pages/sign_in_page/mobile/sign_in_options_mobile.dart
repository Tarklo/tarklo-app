import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/google_sign_in_control.dart';

class SignInOptionsMobile extends StatelessWidget {
  const SignInOptionsMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Sign In',
          style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 32),
        const GoogleSignInControl(height: 48, iconSize: 24, fontSize: 18),
        const SizedBox(height: 24),
        OutlinedButton(
          onPressed: () {
            context.go('/sign-in/email');
          },
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            minimumSize: const Size(double.infinity, 48),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.email,
                size: 24,
                color: Colors.black,
              ),
              const SizedBox(width: 8),
              Text(
                'Email',
                style: GoogleFonts.jost(fontSize: 18, color: Colors.black),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
