import 'dart:ui' show Size;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// Collects what the framework reports while [body] runs. The test font draws every letter of
/// an Indic script as a full-width box, which stretches words far past their real width, so an
/// overflow inside the shared kit (lib/ui) is left out; anything else is a problem. [alsoIgnore] names
/// other files whose overflow is only the test font's doing (the panel it sits in is squeezed).
Future<List<String>> problemsIn(Future<void> Function() body, {List<String> alsoIgnore = const []}) async {
  final problems = <String>[];
  final old = FlutterError.onError;
  FlutterError.onError = (d) {
    final text = d.toDiagnosticsNode().toStringDeep();
    if (text.contains('overflowed by') && (text.contains('/lib/ui/') || alsoIgnore.any(text.contains))) return;
    problems.add(text);
  };
  try {
    await body();
  } finally {
    FlutterError.onError = old;
  }
  return problems;
}

/// Runs [body] with the app showing [lang], and back in English afterwards.
void inLanguage(AppLocale lang) {
  configurePlurals();
  LocaleSettings.setLocaleSync(lang);
  addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
}

/// A line that came out of a translation whole: not empty, no unset {value}, no marker.
void expectWhole(String line) {
  expect(line, isNotEmpty);
  expect(line, isNot(contains('{')), reason: line);
  expect(line, isNot(contains('\u0001')), reason: line);
}

/// The sizes every language is pumped at.
const languageSizes = [('desktop', Size(1440, 1000)), ('phone', Size(380, 800))];
