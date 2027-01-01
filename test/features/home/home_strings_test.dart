import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/home/state/home_copy.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../i18n/json_lines.dart';
import 'home_fixtures.dart';

void main() {
  group('home strings', () {
    test('every language has every line, with the same placeholders', () {
      final placeholder = RegExp(r'\{[a-zA-Z0-9_]+\}');
      final english = jsonLines('en', 'home');
      expect(english, isNotEmpty);
      for (final lang in AppLocale.values) {
        final other = jsonLines(lang.languageCode, 'home');
        final missing = english.keys.where((k) => !other.containsKey(k)).toList();
        expect(missing, isEmpty, reason: '${lang.name} is missing $missing');
        for (final key in english.keys) {
          expect(placeholder.allMatches(other[key]!).map((m) => m[0]).toSet(), placeholder.allMatches(english[key]!).map((m) => m[0]).toSet(), reason: '${lang.name} $key');
        }
      }
    });

    test('counts take both plural forms in every language', () {
      for (final lang in AppLocale.values) {
        final l = lang.strings.home;
        for (final n in [1, 3]) {
          expect(l.nextUp.waiting(n: n), contains('$n'), reason: lang.name);
          expect(l.givenBack.from(n: n), contains('$n'), reason: lang.name);
          expect(l.progress.left.minutes(n: n), contains('$n'), reason: lang.name);
          expect(l.tomorrow.headline.allReady(n: n), contains('$n'), reason: lang.name);
        }
        expect(l.givenBack.letters, hasLength(7), reason: lang.name);
      }
      expect(AppLocale.en.strings.home.nextUp.waiting(n: 1), '1 hand-in is waiting for you.');
      expect(AppLocale.en.strings.home.nextUp.waiting(n: 9), '9 hand-ins are waiting for you.');
      expect(AppLocale.ta.strings.home.givenBack.from(n: 192), contains('192'));
    });

    test('the Today copy reads from the language showing now', () {
      configurePlurals();
      LocaleSettings.setLocaleSync(AppLocale.hi);
      addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
      final hi = AppLocale.hi.strings.home;
      expect(greetingLine(DayPart.evening, 'Meera'), hi.greeting.named(part: hi.greeting.evening, name: 'Meera'));
      expect(progressCopy(const HomeTasks(done: 2, total: 5, minutesLeft: 40)).$1, hi.progress.doneToday(done: 2, total: 5));
      expect(minutesLeftLine(80), hi.progress.left.hoursMinutes(h: 1, m: 20));
      expect(aboutMinutes(15), hi.format.about.minutes(n: 15));
      expect(durationShort(96), hi.format.duration.hoursMinutes(h: 1, m: 36));
      expect(folioQuestion(DayPart.morning), hi.folio.questionToday);
      expect(folioSuggestions(homeFrom(quietDayJson())), hi.folio.suggest.defaults);
      expect(weekBars(const HomeWeek(), DateTime(2026, 11, 25)).map((b) => b.label).toList(), [
        ...hi.givenBack.letters.take(2),
        hi.givenBack.today,
        ...hi.givenBack.letters.skip(3),
      ]);
    });
  });
}
