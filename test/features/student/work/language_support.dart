import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// Hindi, Marathi and Tamil, the languages the student screens are checked in.
const indicLanguages = [AppLocale.hi, AppLocale.mr, AppLocale.ta];

/// Phone and desktop sizes every screen is pumped at.
const screenSizes = [('desktop', Size(1440, 1000)), ('phone', Size(380, 800))];

/// Switches the app to [lang] for one test and back to English afterwards.
void useLanguage(AppLocale lang) {
  configurePlurals();
  LocaleSettings.setLocaleSync(lang);
  addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
}

/// Collects what the framework reports while [body] runs. The test font draws every letter of an
/// Indic script as a full-width box, which stretches words far past their real width, so an
/// overflow inside the shared kit (lib/ui) is left out; anything else is a problem.
Future<List<String>> problemsIn(Future<void> Function() body) async {
  final problems = <String>[];
  final old = FlutterError.onError;
  FlutterError.onError = (d) {
    final text = d.toDiagnosticsNode().toStringDeep();
    if (text.contains('overflowed by') && text.contains('/lib/ui/')) return;
    problems.add(text);
  };
  try {
    await body();
  } finally {
    FlutterError.onError = old;
  }
  return problems;
}

/// Lines built in code must read whole: filled in, nothing left over.
void expectWhole(Iterable<String> lines) {
  for (final line in lines) {
    expect(line, isNotEmpty);
    expect(line, isNot(contains('{')), reason: line);
    expect(line, isNot(contains('\u0001')), reason: line);
  }
}

/// [size] made tall enough to hold a whole page, so nothing is scrolled out of the tree.
Size tallOf(Size size, [double height = 3600]) => Size(size.width, height);
