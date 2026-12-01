import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/classes/state/classes_logic.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../i18n/json_lines.dart';

void main() {
  group('classes strings', () {
    test('every language has every line, with the same placeholders', () {
      final placeholder = RegExp(r'\{[a-zA-Z0-9_]+\}');
      final english = jsonLines('en', 'classes');
      expect(english, isNotEmpty);
      for (final lang in AppLocale.values) {
        final other = jsonLines(lang.languageCode, 'classes');
        final missing = english.keys.where((k) => !other.containsKey(k)).toList();
        expect(missing, isEmpty, reason: '${lang.name} is missing $missing');
        for (final key in english.keys) {
          expect(placeholder.allMatches(other[key]!).map((m) => m[0]).toSet(), placeholder.allMatches(english[key]!).map((m) => m[0]).toSet(), reason: '${lang.name} $key');
        }
      }
    });

    test('counts take both plural forms in every language', () {
      for (final lang in AppLocale.values) {
        final c = lang.strings.classes.counts;
        expect(c.student(n: 1), contains('1'), reason: lang.name);
        expect(c.student(n: 3), contains('3'), reason: lang.name);
        expect(c.mark(n: 1.5), contains('1.5'), reason: lang.name);
        expect(c.comment(n: 2), contains('2'), reason: lang.name);
        expect(lang.strings.classes.assignment.detail.release(n: 4), contains('4'), reason: lang.name);
      }
      expect(AppLocale.en.strings.classes.counts.student(n: 1), '1 student');
      expect(AppLocale.en.strings.classes.counts.student(n: 3), '3 students');
      expect(AppLocale.ta.strings.classes.counts.student(n: 3), '3 மாணவர்கள்');
    });

    test('around puts the styled number where each language wants it', () {
      final en = AppLocale.en.strings.classes.assignments;
      expect(around((v) => en.handedIn(count: v, total: 14)), ('', ' of 14 handed in'));
      expect(around((v) => AppLocale.hi.strings.classes.assignments.handedIn(count: v, total: 14)), ('14 में से ', ' ने जमा किया'));
      for (final lang in AppLocale.values) {
        final (before, after) = around((v) => lang.strings.classes.marking.drawer.markedOf(n: 5, done: v));
        expect('$before$after', contains('5'), reason: lang.name);
        expect(before.length + after.length, lessThan(lang.strings.classes.marking.drawer.markedOf(n: 5, done: '2').length), reason: lang.name);
      }
    });

    test('model labels and phrases read from the language showing now', () {
      expect(AssignmentGroup.toMark.label, 'To mark');
      expect(typeMixLabel(const TypeMix(mcq: 4, nat: 3, group: 1)), '4 MCQ, 3 numerical, 1 group');
      expect(typeMixLabel(const TypeMix()), 'No questions');
      expect(dueInLabel(DateTime(2026, 11, 30), now: DateTime(2026, 11, 28)), 'Due in 2 days');
    });
  });
}
