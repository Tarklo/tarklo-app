import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:universal_html/html.dart' as html;

import 'app_locale.dart';

/// Where the visitor's language choice is kept so it carries over between screens and visits.
abstract interface class LanguageStore {
  String? read();
  void write(String code);
}

/// The browser's localStorage under `tarklo-lang`, as in the wireframe. Storage can be
/// blocked (private windows), so every access is guarded and the app still works.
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

/// The one place the app's language is chosen and remembered. The choice is also the slang
/// locale, so anything built from `context.t` changes with it.
abstract final class AppLanguage {
  static LanguageStore store = const BrowserLanguageStore();

  static AppLocale get current => LocaleSettings.currentLocale;

  /// Sets the saved language (English when there is none). Call once before runApp.
  static AppLocale restore() => _apply(appLocaleFrom(store.read()));

  /// Switches the app to [locale], remembers it, and redraws everything that is showing.
  static void choose(AppLocale locale) {
    store.write(locale.languageCode);
    _apply(locale);
    rebuildAll();
  }

  static AppLocale _apply(AppLocale locale) {
    configurePlurals();
    // Dates and numbers drawn with intl follow the language too, once its data is loaded
    // (main loads it before the first frame).
    try {
      if (DateFormat.localeExists(locale.languageCode)) Intl.defaultLocale = locale.languageCode;
    } catch (_) {
      // Date data is not loaded (a bare test): dates stay as they are.
    }
    return LocaleSettings.setLocaleSync(locale);
  }

  /// Marks every widget dirty so text read through `t` (a label on an enum, a line built in a
  /// cubit) is read again in the new language. State and scroll positions are kept.
  static void rebuildAll() {
    void visit(Element e) {
      e.markNeedsBuild();
      e.visitChildren(visit);
    }

    try {
      WidgetsBinding.instance.rootElement?.visitChildren(visit);
    } catch (_) {
      // No widgets yet (a bare test).
    }
  }
}
