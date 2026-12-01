import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'json_lines.dart';

/// Checks every translation file in lib/i18n, whatever page it is for, so a page that is
/// translated cannot be left half done.
void main() {
  final english = jsonLinesAll('en');
  final others = AppLocale.values.where((l) => l != AppLocale.en).toList();
  final placeholder = RegExp(r'\{[a-zA-Z0-9_]+\}');

  test('English has lines', () => expect(english, isNotEmpty));

  for (final lang in others) {
    group(lang.name, () {
      final lines = jsonLinesAll(lang.languageCode);

      test('has every line English has', () {
        final missing = english.keys.where((k) => !lines.containsKey(k)).toList();
        expect(missing, isEmpty, reason: '${lang.name} is missing ${missing.length} lines, for example ${missing.take(8).toList()}');
      });

      test('has no line English does not', () {
        final extra = lines.keys.where((k) => !english.containsKey(k)).toList();
        expect(extra, isEmpty, reason: '${lang.name} has ${extra.length} lines English lacks, for example ${extra.take(8).toList()}');
      });

      test('keeps every {placeholder} of the English line', () {
        final bad = <String>[];
        for (final e in english.entries) {
          final other = lines[e.key];
          if (other == null) continue;
          final a = placeholder.allMatches(e.value).map((m) => m[0]).toSet();
          final b = placeholder.allMatches(other).map((m) => m[0]).toSet();
          if (a.length != b.length || !a.containsAll(b)) bad.add('${e.key}: $a vs $b');
        }
        expect(bad, isEmpty, reason: bad.take(8).join('\n'));
      });

      test('is not left in English where it should be translated', () {
        // A line identical to English is allowed (names, "OK"), but a language that is mostly
        // English means a page was not translated.
        final same = english.entries.where((e) => e.value.length > 24 && lines[e.key] == e.value).length;
        final long = english.values.where((v) => v.length > 24).length;
        expect(long == 0 ? 0 : same / long, lessThan(.2), reason: '${lang.name} repeats English in $same of $long long lines');
      });
    });
  }

  test('no exclamation marks in any language (the brand voice)', () {
    for (final lang in AppLocale.values) {
      for (final e in jsonLinesAll(lang.languageCode).entries) {
        expect(e.value.contains('!'), isFalse, reason: '${lang.name} ${e.key}: ${e.value}');
      }
    }
  });
}
