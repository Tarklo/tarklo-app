import 'package:material_ui/material_ui.dart';
import 'package:google_sign_in_web/web_only.dart' as google_web;

/// Google's own "Continue with Google" button (an iframe it draws itself, so only its theme,
/// shape, width and wording can be set). Pill + the app's light/dark theme + the form's width
/// (Google caps it at 400px) is as close to the other pills as it gets.
///
/// `renderButton` builds a brand-new iframe every time it is called, which starts at zero
/// size and grows: rebuilt on each Sign in / Create account toggle it flashed and resized the
/// card. So the widget is built once per (theme, width) and the same instance is reused.
class GoogleSignInControl extends StatefulWidget {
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
  State<GoogleSignInControl> createState() => _GoogleSignInControlState();
}

class _GoogleSignInControlState extends State<GoogleSignInControl> {
  Widget? _button;
  (bool, double)? _builtFor;

  Widget _buttonFor(bool dark, double width) {
    final key = (dark, width);
    if (_builtFor != key || _button == null) {
      _builtFor = key;
      _button = google_web.renderButton(
        configuration: google_web.GSIButtonConfiguration(
          type: google_web.GSIButtonType.standard,
          theme: dark ? google_web.GSIButtonTheme.filledBlack : google_web.GSIButtonTheme.outline,
          size: google_web.GSIButtonSize.large,
          text: google_web.GSIButtonText.continueWith,
          shape: google_web.GSIButtonShape.pill,
          logoAlignment: google_web.GSIButtonLogoAlignment.left,
          minimumWidth: width,
        ),
      );
    }
    return _button!;
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: LayoutBuilder(
        builder: (context, box) {
          final width = (box.maxWidth.isFinite ? box.maxWidth : 400.0).clamp(200.0, 400.0).roundToDouble();
          return Center(child: SizedBox(height: 40, width: width, child: _buttonFor(dark, width)));
        },
      ),
    );
  }
}
