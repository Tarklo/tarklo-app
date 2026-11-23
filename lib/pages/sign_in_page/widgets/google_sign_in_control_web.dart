import 'package:material_ui/material_ui.dart';
import 'package:google_sign_in_web/web_only.dart' as google_web;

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
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Center(
        child: google_web.renderButton(
          configuration: google_web.GSIButtonConfiguration(
            type: google_web.GSIButtonType.standard,
            theme: google_web.GSIButtonTheme.outline,
            size: google_web.GSIButtonSize.large,
            text: google_web.GSIButtonText.signinWith,
            shape: google_web.GSIButtonShape.rectangular,
            logoAlignment: google_web.GSIButtonLogoAlignment.left,
          ),
        ),
      ),
    );
  }
}
