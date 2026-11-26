import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/blocs/auth/auth_bloc.dart';
import 'package:tarklo/pages/sign_in_page/widgets/google_sign_in_control.dart';
import 'package:tarklo/ui/ui.dart';

/// Continue with Google as an outline pill.
///
/// On the web, Google Identity Services only signs in through its own rendered button, so
/// the app's [GoogleSignInControl] (web variant) draws it; the auth bloc picks the result up
/// from `authenticationEvents`. Everywhere else this is the outline pill and it sends
/// [AttemptGoogleSignIn], exactly as the control's io variant does.
class GoogleButton extends StatelessWidget {
  const GoogleButton({super.key, required this.label, required this.busy, required this.onStart, this.style});

  final String label;
  final bool busy;

  /// Called before the bloc event so the flow can show the busy state.
  final VoidCallback onStart;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) return const GoogleSignInControl(height: 52, iconSize: 20, fontSize: 16);
    final tk = context.tk;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: TkPressable(
        onTap: busy
            ? null
            : () {
                onStart();
                context.read<AuthBloc>().add(AttemptGoogleSignIn());
              },
        pressScale: .98,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          curve: TkMotion.easeOut,
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: s.hovered ? tk.paperSunk : tk.paperRaised,
            borderRadius: BorderRadius.circular(TkSize.radiusPill),
            border: Border.all(color: tk.ruleStrong, width: 1.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSwitcher(
                duration: TkMotion.of(context, const Duration(milliseconds: 180)),
                child: busy
                    ? SizedBox(
                        key: const ValueKey('busy'),
                        width: 20,
                        height: 20,
                        child: Padding(
                          padding: const EdgeInsets.all(1),
                          child: CircularProgressIndicator(strokeWidth: 2.5, color: tk.ink),
                        ),
                      )
                    : SvgPicture.asset('assets/google.svg', key: const ValueKey('g'), width: 20, height: 20),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style ?? TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
