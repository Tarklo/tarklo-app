import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'language_setup.dart';

/// The phrase helpers in lib/ui/tk_format.dart in every language. English is as it always was.
void main() {
  useLanguages();

  // Thursday 26 November 2026, mid-afternoon.
  final now = DateTime(2026, 11, 26, 15);
  DateTime days(int n, [int hour = 17]) => DateTime(2026, 11, 26 + n, hour);

  group('in English', () {
    setUp(() => speak(AppLocale.en));

    test('relative days', () {
      expect(tkRelDay(now, now: now), 'Today');
      expect(tkRelDay(days(1), now: now), 'Tomorrow');
      expect(tkRelDay(days(-1), now: now), 'Yesterday');
      expect(tkRelDay(days(3), now: now), 'Sun');
      expect(tkRelDay(days(-3), now: now), 'Mon');
      expect(tkRelDay(days(28), now: now), '24 Dec');
    });

    test('due dates never say overdue', () {
      expect(tkDue(null, now: now), 'No due date');
      expect(tkDue(days(0), now: now), 'Due today, 17:00');
      expect(tkDue(days(1), now: now), 'Due tomorrow, 17:00');
      expect(tkDue(days(-1), now: now), 'Closed yesterday');
      expect(tkDue(days(3), now: now), 'Due Sun, 29 Nov');
      expect(tkDue(days(-3), now: now), 'Closed Mon, 23 Nov');
    });

    test('how long ago', () {
      expect(tkAgo(now, now: now), 'Just now');
      expect(tkAgo(now.subtract(const Duration(minutes: 12)), now: now), '12 min ago');
      expect(tkAgo(now.subtract(const Duration(hours: 2)), now: now), '2 h ago');
      expect(tkAgo(days(-1), now: now), 'Yesterday');
      expect(tkAgo(days(-3), now: now), 'Mon');
    });

    test('lengths of time', () {
      expect(tkAbout(15), 'about 15 min');
      expect(tkAbout(60), 'about 1 h');
      expect(tkAbout(80), 'about 1 h 20 min');
      expect(tkDuration(20), '20m');
      expect(tkDuration(120), '2h');
      expect(tkDuration(260), '4h 20m');
    });

    test('marks and counts', () {
      expect(tkMarksLabel(1), '1 mark');
      expect(tkMarksLabel(3), '3 marks');
      expect(tkMarksLabel(1.5), '1.5 marks');
      expect(tkMarksLabel(0), '0 marks');
      expect(tkCount(1, 'question', 'questions'), '1 question');
      expect(tkCount(4, 'question', 'questions'), '4 questions');
    });

    test('dates', () {
      expect(tkDate(now), 'Thu, 26 Nov');
      expect(tkLongDate(now), 'Thursday, 26 November');
      expect(tkTime(now), '15:00');
    });
  });

  // What each language says for the same moments. The lines come from lib/i18n/<language>/common/format.json.
  final said = {
    AppLocale.hi: (today: 'आज', tomorrow: 'कल', yesterday: 'बीता कल', ago: '12 मिनट पहले', due: 'आज 17:00 तक जमा करना है', about: 'लगभग 1 घंटे 20 मिनट', marks: '3 अंक'),
    AppLocale.mr: (
      today: 'आज',
      tomorrow: 'उद्या',
      yesterday: 'काल',
      ago: '12 मिनिटांपूर्वी',
      due: 'आज १७:०० पर्यंत जमा करायचे आहे',
      about: 'सुमारे 1 तास 20 मिनिटे',
      marks: '3 गुण',
    ),
    AppLocale.ta: (
      today: 'இன்று',
      tomorrow: 'நாளை',
      yesterday: 'நேற்று',
      ago: '12 நிமிடங்களுக்கு முன்',
      due: 'இன்று 17:00-க்குள் சமர்ப்பிக்க வேண்டும்',
      about: 'சுமார் 1 மணி 20 நிமிடம்',
      marks: '3 மதிப்பெண்கள்',
    ),
  };

  for (final e in said.entries) {
    group('in ${e.key.english}', () {
      setUp(() => speak(e.key));

      test('says the words in the language', () {
        expect(tkRelDay(now, now: now), e.value.today);
        expect(tkRelDay(days(1), now: now), e.value.tomorrow);
        expect(tkRelDay(days(-1), now: now), e.value.yesterday);
        expect(tkAgo(now.subtract(const Duration(minutes: 12)), now: now), e.value.ago);
        expect(tkDue(days(0), now: now), e.value.due);
        expect(tkAbout(80), e.value.about);
        expect(tkMarksLabel(3), e.value.marks);
      });

      test('every phrase reads whole', () {
        final lines = [
          tkRelDay(days(1), now: now),
          tkRelDay(days(3), now: now),
          tkDue(null),
          tkDue(days(0), now: now),
          tkDue(days(1), now: now),
          tkDue(days(-1), now: now),
          tkDue(days(3), now: now),
          tkDue(days(-3), now: now),
          tkAgo(now, now: now),
          tkAgo(now.subtract(const Duration(minutes: 12)), now: now),
          tkAgo(now.subtract(const Duration(hours: 2)), now: now),
          tkAbout(15),
          tkAbout(60),
          tkAbout(80),
          tkDuration(20),
          tkDuration(120),
          tkDuration(260),
          tkMarksLabel(1),
          tkMarksLabel(1.5),
          tkDate(now),
          tkLongDate(now),
        ];
        for (final line in lines) {
          expect(line, isNotEmpty);
          expect(line, isNot(contains('{')), reason: line);
          expect(line, isNot(contains('\u0001')), reason: line);
        }
        // Weekday and month names follow the language too, not only the phrases around them.
        expect(tkLongDate(now), isNot('Thursday, 26 November'));
        expect(tkAgo(now.subtract(const Duration(minutes: 12)), now: now), isNot('12 min ago'));
      });
    });
  }
}
