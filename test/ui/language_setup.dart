import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:tarklo/i18n/app_language.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// A language store that remembers in memory, so tests never touch the browser's storage.
class MemoryLanguageStore implements LanguageStore {
  String? saved;

  @override
  String? read() => saved;

  @override
  void write(String code) => saved = code;
}

/// Sets up the languages for a test file: date data for every language, a store that stays in
/// memory, and English again after each test (the language is a global).
void useLanguages() {
  late LanguageStore before;
  setUpAll(() async {
    await initializeDateFormatting();
    before = AppLanguage.store;
    AppLanguage.store = MemoryLanguageStore();
  });
  tearDownAll(() => AppLanguage.store = before);
  tearDown(() => AppLanguage.choose(AppLocale.en));
}

/// Shows the app in [lang] the way the language picker does (plural rules, dates, slang).
void speak(AppLocale lang) => AppLanguage.choose(lang);
