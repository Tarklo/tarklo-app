import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/features/landing/landing_content.dart';
import 'package:tarklo/i18n/app_language.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../i18n/json_lines.dart';

class _MemoryStore implements LanguageStore {
  _MemoryStore([this.saved]);
  String? saved;
  int writes = 0;

  @override
  String? read() => saved;

  @override
  void write(String code) {
    saved = code;
    writes++;
  }
}

void main() {
  group('hero sheet variants', () {
    test('keep V = I × R and format like a teacher writes', () {
      final shown = [for (final v in sheetVariants) (v.resistanceLabel, v.currentLabel, landingNum(v.voltage))];
      expect(shown, [('12 Ω', '0.5 A', '6'), ('18 Ω', '0.25 A', '4.5'), ('24 Ω', '2 A', '48')]);
    });

    test('landingNum drops trailing zeros only', () {
      expect(landingNum(6.0), '6');
      expect(landingNum(0.25), '0.25');
      expect(landingNum(12.5), '12.5');
      expect(landingNum(100), '100');
    });
  });

  group('chatSchedule', () {
    test('plays the wireframe timing: 700ms apart, typing for 900ms before AI lines', () {
      expect(chatSchedule(zuroChat, reduced: false), const [ChatBeat(200, 1), ChatBeat(900, 1, 1), ChatBeat(1800, 2), ChatBeat(2500, 3), ChatBeat(3200, 3, 3), ChatBeat(4100, 4)]);
    });

    test('with reduced motion shows every line at once and never types', () {
      final beats = chatSchedule(piloChat, reduced: true);
      expect(beats.every((b) => b.atMs == 200 && b.typingAt == null), isTrue);
      expect(beats.last.visible, piloChat.length);
    });
  });

  group("Pilo's replies", () {
    StudentOption option(String key) => studentOptions.firstWhere((o) => o.key == key);

    test('exactly one option is right', () {
      expect(studentOptions.where((o) => o.correct).map((o) => o.answer), ['6 V']);
    });

    test('praise the right answer, hint on the wrong ones', () {
      expect(piloReplyFor(option('B')), 'Yes. 0.5 × 12 = 6, so the voltage is 6 V. Nicely done.');
      expect(piloReplyFor(option('A')), 'Close. You divided 12 by 0.5. Try multiplying instead: V = I × R.');
      expect(piloReplyFor(option('C')), 'Not quite. Which formula links V, I and R?');
    });
  });

  test('attendance grid has 2 late, 1 absent and the rest present', () {
    final marks = [for (var n = 0; n < attendanceCells; n++) attendanceAt(n)];
    expect(marks.where((m) => m == AttendanceMark.late).length, 2);
    expect(marks.where((m) => m == AttendanceMark.absent).length, 1);
    expect(marks.where((m) => m == AttendanceMark.present).length, attendanceCells - 3);
  });

  test('marquee dots cycle cobalt, coral, mint', () {
    expect([for (var i = 0; i < 4; i++) marqueePen(i)], [MarqueePen.cobalt, MarqueePen.coral, MarqueePen.mint, MarqueePen.cobalt]);
  });

  test('the copy keeps the brand voice: no exclamation marks', () {
    final copy = [...zuroChat.map((l) => l.text), ...piloChat.map((l) => l.text), deskZuroLine, deskPiloLine, for (final o in studentOptions) piloReplyFor(o)];
    expect(copy.where((c) => c.contains('!')), isEmpty);
  });

  test('the landing copy keeps the brand voice in every language: no exclamation marks', () {
    for (final lang in AppLocale.values) {
      for (final e in jsonLines(lang.languageCode, 'landing').entries) {
        expect(e.value.contains('!'), isFalse, reason: '${lang.name} ${e.key}: ${e.value}');
      }
    }
  });

  test('every landing line exists in English, and each language only has lines English has', () {
    final english = jsonLines('en', 'landing');
    for (final lang in AppLocale.values.where((l) => l != AppLocale.en)) {
      final extra = jsonLines(lang.languageCode, 'landing').keys.where((k) => !english.containsKey(k));
      expect(extra, isEmpty, reason: '${lang.name} has lines English does not');
    }
  });

  test('the four languages cover the whole landing page', () {
    final english = jsonLines('en', 'landing');
    for (final lang in AppLocale.values.where((l) => l != AppLocale.en)) {
      final missing = english.keys.where((k) => !jsonLines(lang.languageCode, 'landing').containsKey(k));
      expect(missing, isEmpty, reason: '${lang.name} is missing $missing');
    }
  });

  group('AppLanguage', () {
    late LanguageStore saved;
    setUp(() => saved = AppLanguage.store);
    tearDown(() {
      AppLanguage.store = saved;
      LocaleSettings.setLocaleSync(AppLocale.en);
    });

    test('starts on English when nothing is saved', () {
      AppLanguage.store = _MemoryStore();
      expect(AppLanguage.restore(), AppLocale.en);
    });

    test('restores a saved language and ignores unknown codes', () {
      AppLanguage.store = _MemoryStore('ta');
      expect(AppLanguage.restore().english, 'Tamil');
      AppLanguage.store = _MemoryStore('fr');
      expect(AppLanguage.restore(), AppLocale.en);
    });

    test('saves the choice so every screen reads it, and the app switches language', () {
      final store = _MemoryStore();
      AppLanguage.store = store;
      AppLanguage.choose(AppLocale.hi);
      expect(store.saved, 'hi');
      expect(AppLanguage.current.native, 'हिन्दी');
      expect(LocaleSettings.currentLocale, AppLocale.hi);
      expect(t.landing.nav.signIn, 'साइन इन');
    });
  });
}
