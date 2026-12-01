import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/doubts/state/doubts_logic.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../i18n/json_lines.dart';

void main() {
  group('doubts strings', () {
    test('every language has every line, with the same placeholders', () {
      final placeholder = RegExp(r'\{[a-zA-Z0-9_]+\}');
      final english = jsonLines('en', 'doubts');
      expect(english, isNotEmpty);
      for (final lang in AppLocale.values) {
        final other = jsonLines(lang.languageCode, 'doubts');
        final missing = english.keys.where((k) => !other.containsKey(k)).toList();
        expect(missing, isEmpty, reason: '${lang.name} is missing $missing');
        for (final key in english.keys) {
          expect(placeholder.allMatches(other[key]!).map((m) => m[0]).toSet(), placeholder.allMatches(english[key]!).map((m) => m[0]).toSet(), reason: '${lang.name} $key');
        }
      }
    });

    test('counts and toasts take both plural forms in every language', () {
      for (final lang in AppLocale.values) {
        final l = lang.strings.doubts;
        for (final n in [1, 3]) {
          expect(l.groups.students(n: n), contains('$n'), reason: lang.name);
          expect(l.groups.moreDoubts(n: n), contains('$n'), reason: lang.name);
          expect(l.summary.open(n: n), contains('$n'), reason: lang.name);
          expect(l.toasts.markedMany(n: n), contains('$n'), reason: lang.name);
          expect(l.toasts.groupSentMany(n: n), contains('$n'), reason: lang.name);
        }
      }
      expect(AppLocale.en.strings.doubts.summary.open(n: 1), '1 open doubt');
      expect(AppLocale.ta.strings.doubts.groups.students(n: 3), '3 மாணவர்கள்');
    });

    test('names, places, kinds and ages read from the language showing now', () {
      configurePlurals();
      expect(namesList(['Aarav Shah', 'Sana Qureshi', 'Dev Rao'], max: 4), 'Aarav, Sana and Dev');
      expect(namesList(['A B', 'C D', 'E F', 'G H', 'I J'], max: 3), 'A, C and 3 more');
      expect(firstName(''), 'the student');
      expect(doubtsAbout(42), 'about 42 min');
      expect(doubtsAbout(80), 'about 1 h 20 min');
      final now = DateTime(2026, 11, 26, 12);
      expect(doubtsAgo(now.subtract(const Duration(seconds: 20)), now: now), 'Just now');
      expect(doubtsAgo(now.subtract(const Duration(minutes: 12)), now: now), '12 min ago');
      expect(doubtsAgo(now.subtract(const Duration(hours: 2)), now: now), '2 h ago');
      expect(doubtsAgo(now.subtract(const Duration(days: 1)), now: now), 'Yesterday');
      LocaleSettings.setLocaleSync(AppLocale.hi);
      addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
      final hi = AppLocale.hi.strings.doubts;
      expect(firstName(''), hi.labels.theStudent);
      expect(kindLabel(DoubtKind.extension), hi.labels.kind.extension);
      expect(statusLabel(DoubtStatus.inClass), hi.labels.status.inClass);
      expect(whereLabel(null), hi.labels.noAssignment);
      expect(doubtsAbout(42), hi.format.about.minutes(n: 42));
      expect(doubtsAgo(now.subtract(const Duration(minutes: 12)), now: now), hi.format.ago.minutes(n: 12));
      expect(summaryHeadline(open: 0, groups: const []), hi.summary.caughtUp);
      expect(summaryHeadline(open: 3, groups: const []), hi.summary.count(doubts: hi.summary.open(n: 3)));
    });
  });
}
