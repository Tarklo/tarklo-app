// Hand-written helpers around the generated translations (strings.g.dart).
//
// The translations live in lib/i18n/<language>/<page>/<topic>.json. After editing them run
// `make i18n` to regenerate strings.g.dart.

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'strings.g.dart';

// The generated `context.t` needs a TranslationProvider above it; ours (below) also works without
// one, so a widget under test can be pumped bare. Everything else generated is re-exported.
export 'strings.g.dart' hide BuildContextTranslationsExtension;

extension BuildContextTranslations on BuildContext {
  /// The lines in the language showing now. Inside the app this rebuilds the widget when the
  /// language changes; without a TranslationProvider (a bare widget test) it reads the current
  /// language once.
  Translations get t => dependOnInheritedWidgetOfExactType<InheritedLocaleData<AppLocale, Translations>>()?.translations ?? LocaleSettings.instance.currentTranslations;
}

/// The languages the app speaks, named in their own script and in English.
extension AppLocaleLook on AppLocale {
  /// The name in its own script ("हिन्दी"), as language pickers show it.
  String get native => switch (this) {
    AppLocale.en => 'English',
    AppLocale.hi => 'हिन्दी',
    AppLocale.mr => 'मराठी',
    AppLocale.ta => 'தமிழ்',
  };

  /// The English name, shown small beside the native one ("Hindi").
  String get english => switch (this) {
    AppLocale.en => 'English',
    AppLocale.hi => 'Hindi',
    AppLocale.mr => 'Marathi',
    AppLocale.ta => 'Tamil',
  };

  bool get devanagari => this == AppLocale.hi || this == AppLocale.mr;

  /// This language's lines, whatever language the app is showing right now. Screens that keep
  /// their own language in state (sign in) read from here; others use `context.t`.
  Translations get strings {
    configurePlurals();
    return _strings[this] ??= buildSync(cardinalResolver: _cardinal[languageCode], ordinalResolver: _ordinal[languageCode]);
  }

  /// Adds the script fallback the language needs: Mukta for Devanagari (brand book), Noto Sans
  /// Tamil for Tamil (the wireframe). Fonts load only when that language is picked.
  TextStyle script(TextStyle s) {
    final String? family = switch (this) {
      AppLocale.en => null,
      AppLocale.hi || AppLocale.mr => GoogleFonts.mukta(fontWeight: s.fontWeight).fontFamily,
      AppLocale.ta => GoogleFonts.notoSansTamil(fontWeight: s.fontWeight).fontFamily,
    };
    if (family == null) return s;
    return s.copyWith(fontFamilyFallback: [...?s.fontFamilyFallback, family]);
  }

  /// The families to fall back to for this language's letters, for text with no style of its own.
  List<String>? get fontFallback => switch (this) {
    AppLocale.en => null,
    AppLocale.hi || AppLocale.mr => [?GoogleFonts.mukta().fontFamily],
    AppLocale.ta => [?GoogleFonts.notoSansTamil().fontFamily],
  };
}

final _strings = <AppLocale, Translations>{};

/// The locale for a saved language code, English when it is missing or unknown.
AppLocale appLocaleFrom(String? code) => AppLocale.values.firstWhere((l) => l.languageCode == code, orElse: () => AppLocale.en);

/// Splits a line around its one value, to set the value in another style (an email address
/// in mono): `around((v) => t.auth.verifyEmail.body(email: v))` is (before, after). A line
/// without the value comes back whole, with an empty after.
(String, String) around(String Function(String value) line) {
  const mark = '\u0001';
  final text = line(mark);
  final i = text.indexOf(mark);
  if (i < 0) return (text, '');
  return (text.substring(0, i), text.substring(i + 1));
}

/// Hindi, Marathi and Tamil say "one" for 1 (Hindi for 0 as well) and use the same word after any
/// other number, so one form is enough. slang has no built-in rules for them.
PluralResolver _oneOther(bool Function(num n) isOne) =>
    (n, {zero, one, two, few, many, other}) => (isOne(n) ? (one ?? other) : other) ?? n.toString();
PluralResolver get _noOrdinal =>
    (n, {zero, one, two, few, many, other}) => other ?? n.toString();

final _cardinal = <String, PluralResolver>{'hi': _oneOther((n) => n == 0 || n == 1), 'mr': _oneOther((n) => n == 1), 'ta': _oneOther((n) => n == 1)};
final _ordinal = <String, PluralResolver>{for (final code in _cardinal.keys) code: _noOrdinal};

/// Gives slang those rules. Safe to call again.
void configurePlurals() {
  if (_pluralsConfigured) return;
  _pluralsConfigured = true;
  for (final code in _cardinal.keys) {
    LocaleSettings.setPluralResolverSync(language: code, cardinalResolver: _cardinal[code], ordinalResolver: _ordinal[code]);
  }
}

bool _pluralsConfigured = false;
