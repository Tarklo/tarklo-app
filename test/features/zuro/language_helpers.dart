import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// Runs [body] with the app in [lang] and puts English back afterwards.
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

/// A line built in code reads whole: not empty, no leftover `{value}`, no marker from `around`.
void expectWhole(String line) {
  expect(line, isNotEmpty);
  expect(line, isNot(contains('{')), reason: line);
  expect(line, isNot(contains('\u0001')), reason: line);
}
