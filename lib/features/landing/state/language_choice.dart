import 'package:material_ui/material_ui.dart';
import 'package:universal_html/html.dart' as html;

import '../landing_content.dart';

/// Where the visitor's language choice is kept so it carries over to sign in.
abstract interface class LanguageStore {
  String? read();
  void write(String code);
}

/// The browser's localStorage under `tarklo-lang`, as in the wireframe. Storage can be
/// blocked (private windows), so every access is guarded and the page still works.
class BrowserLanguageStore implements LanguageStore {
  const BrowserLanguageStore();

  static const key = 'tarklo-lang';

  @override
  String? read() {
    try {
      return html.window.localStorage[key];
    } catch (_) {
      return null;
    }
  }

  @override
  void write(String code) {
    try {
      html.window.localStorage[key] = code;
    } catch (_) {}
  }
}

/// The landing page's language picker state: a language code from [landingLanguages].
class LanguageChoice extends ValueNotifier<String> {
  LanguageChoice({LanguageStore store = const BrowserLanguageStore()}) : _store = store, super(_initial(store));

  final LanguageStore _store;

  static String _initial(LanguageStore store) {
    final saved = store.read();
    return landingLanguages.any((l) => l.code == saved) ? saved! : landingLanguages.first.code;
  }

  LandingLanguage get language => landingLanguage(value);

  void choose(String code) {
    if (!landingLanguages.any((l) => l.code == code)) return;
    value = code;
    _store.write(code);
  }
}
