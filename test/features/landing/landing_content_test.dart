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
  // The demo copy reads from the language showing now; these tests are about the English.
  setUp(() => LocaleSettings.setLocaleSync(AppLocale.en));
  tearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));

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
      expect(chatSchedule(folioChat, reduced: false), const [ChatBeat(200, 1), ChatBeat(900, 1, 1), ChatBeat(1800, 2), ChatBeat(2500, 3), ChatBeat(3200, 3, 3), ChatBeat(4100, 4)]);
    });

    test('with reduced motion shows every line at once and never types', () {
      final beats = chatSchedule(doodleChat, reduced: true);
      expect(beats.every((b) => b.atMs == 200 && b.typingAt == null), isTrue);
      expect(beats.last.visible, doodleChat.length);
    });
  });

  group("Doodle's replies", () {
    StudentOption option(String key) => studentOptions.firstWhere((o) => o.key == key);

    test('exactly one option is right', () {
      expect(studentOptions.where((o) => o.correct).map((o) => o.answer), ['6 V']);
    });

    test('praise the right answer, hint on the wrong ones', () {
      final en = AppLocale.en.strings.landing.studentDemo.reply;
      expect(doodleReplyFor(option('B')), en.right);
      expect(doodleReplyFor(option('A')), en.close);
      expect(doodleReplyFor(option('C')), en.miss);
      expect(en.right, 'Yes. 0.5 × 12 = 6, so the voltage is 6 V. Nicely done.');
      expect(en.close, 'Close. You divided 12 by 0.5. Try multiplying instead: V = I × R.');
      expect(en.miss, 'Not quite. Which formula links V, I and R?');
    });
  });

  group('the demo in every language', () {
    for (final lang in AppLocale.values) {
      test('keeps V = I × R, 12 Ω and 0.5 A and reads whole in ${lang.name}', () {
        configurePlurals();
        LocaleSettings.setLocaleSync(lang);
        final d = lang.strings.landing;
        final lines = <String>[
          sheetStudent,
          sheetTest,
          sheetQuestionLabel,
          deskProgressTitle,
          deskProgressLine,
          deskFolioLine,
          ...deskFolioChips,
          deskDoodleWith,
          deskDoodleLine,
          folioChatContext,
          doodleChatContext,
          for (final l in [...folioChat, ...doodleChat]) l.text,
          for (final (name, _) in bankTags) name,
          for (final slot in tomorrowPlan) slot.topic,
          studentQuestionPlace,
          studentQuestionTime,
          for (final o in studentOptions) doodleReplyFor(o),
        ];
        for (final line in lines) {
          expect(line, isNotEmpty);
          expect(line, isNot(contains('{')), reason: line);
          expect(line, isNot(contains('\u0001')), reason: line);
          expect(line, isNot(contains('!')), reason: line);
        }
        // The numbers and symbols are the same everywhere.
        expect(doodleChat[2].text, contains('R = 12 Ω'));
        expect(doodleChat[2].text, contains('I = 0.5 A'));
        expect(doodleReplyFor(studentOptions.firstWhere((o) => o.correct)), allOf(contains('0.5 × 12 = 6'), contains('6 V')));
        expect(doodleReplyFor(studentOptions.firstWhere((o) => o.answer == '24 V')), contains('V = I × R'));
        expect(folioChat[1].chips, ['R = 18 Ω', 'R = 24 Ω', 'R = 30 Ω']);
        expect(bankTags.map((t) => t.$2), [42, 36, 28, 19, 31, 210, 264]);
        expect(tomorrowPlan.map((s) => s.className), ['10 B', '9 A', '10 A']);
        expect(deskFolioChips, hasLength(3));
        expect(d.bento.banks.tags, hasLength(7));
        expect(d.bento.plans.topics, hasLength(3));

        // The question puts the two values where the sentence says, set apart as tags.
        for (final (runs, v) in [
          (studentQuestion, ('12 Ω', '0.5 A')),
          for (final variant in sheetVariants) (sheetQuestion(variant), (variant.resistanceLabel, variant.currentLabel)),
        ]) {
          expect(runs.where((r) => r.$2).map((r) => r.$1), unorderedEquals([v.$1, v.$2]));
          expect(runs.where((r) => !r.$2).every((r) => r.$1.isNotEmpty), isTrue);
        }
      });
    }

    test('the English demo reads as it always did', () {
      final en = AppLocale.en.strings.landing;
      expect(sheetStudent, 'Diya S. · Class 10 B');
      expect(sheetTest, "Unit test · Ohm's law");
      expect(deskFolioChips, ['Keep all', 'Edit', 'Discard']);
      expect(folioChat.map((l) => l.text), [en.chats.folio.ask, en.chats.folio.reply, en.chats.folio.keep, en.chats.folio.added]);
      expect(folioChat.first.text, 'Make 3 variants of Q4 for tomorrow.');
      expect(doodleChat.first.text, "I don't get Q4.");
      expect(bankTags.first, ("Ohm's law", 42));
      expect(tomorrowPlan.first.topic, 'Refraction, part 2');
      expect([for (final (text, isVar) in studentQuestion) isVar ? '[$text]' : text].join(), 'A wire has resistance [12 Ω] and carries [0.5 A]. What is the voltage across it?');
      expect(sheetQuestionLabel, 'Q4. ');
      expect(
        [for (final (text, isVar) in sheetQuestion(sheetVariants[1])) isVar ? '[$text]' : text].join(),
        'A wire has resistance [18 Ω] and carries [0.25 A]. Find the voltage.',
      );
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
    final copy = [...folioChat.map((l) => l.text), ...doodleChat.map((l) => l.text), deskFolioLine, deskDoodleLine, for (final o in studentOptions) doodleReplyFor(o)];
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
