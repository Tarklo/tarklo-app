import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../blocs/auth/auth_bloc.dart';
import 'package:tarklo/theme/tarklo_theme.dart';

class GoogleSignInControl extends StatelessWidget {
  final double height;
  final double iconSize;
  final double fontSize;

  const GoogleSignInControl({
    super.key,
    this.height = 80,
    this.iconSize = 35,
    this.fontSize = 30,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {
        context.read<AuthBloc>().add(AttemptGoogleSignIn());
      },
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        minimumSize: Size(double.infinity, height),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/google.svg', width: iconSize),
          const SizedBox(width: 10),
          Text('Google', style: GoogleFonts.lexend(fontSize: fontSize, color: Tk.ink)), // i18n-ignore
          const SizedBox(width: 15),
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is Loading) {
                return SizedBox(
                  width: iconSize,
                  height: iconSize,
                  child: const CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(Tk.ink),
                  ),
                );
              }
              return const SizedBox();
            },
          ),
        ],
      ),
    );
  }
}
