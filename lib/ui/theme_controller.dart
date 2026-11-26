import 'package:material_ui/material_ui.dart';

/// Day or Evening, switched from the account menu. Starts on Day.
///
/// Older screens under `lib/pages/` still carry light-tuned colours; the new teacher screens
/// read `context.tk` and work in both.
class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController._() : super(ThemeMode.light);

  static final instance = ThemeController._();

  bool get evening => value == ThemeMode.dark;

  void toggle() => value = evening ? ThemeMode.light : ThemeMode.dark;
}
