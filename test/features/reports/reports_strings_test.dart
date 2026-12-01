import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/reports/export/report_csv.dart';
import 'package:tarklo/features/reports/report_format.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../i18n/json_lines.dart';
import 'fixtures.dart';

void main() {
  group('reports strings', () {
    test('every language has every line, with the same placeholders', () {
      final placeholder = RegExp(r'\{[a-zA-Z0-9_]+\}');
      final english = jsonLines('en', 'reports');
      expect(english, isNotEmpty);
      for (final lang in AppLocale.values) {
        final other = jsonLines(lang.languageCode, 'reports');
        final missing = english.keys.where((k) => !other.containsKey(k)).toList();
        expect(missing, isEmpty, reason: '${lang.name} is missing $missing');
        for (final key in english.keys) {
          expect(placeholder.allMatches(other[key]!).map((m) => m[0]).toSet(), placeholder.allMatches(english[key]!).map((m) => m[0]).toSet(), reason: '${lang.name} $key');
        }
      }
    });

    test('counts take both plural forms in every language', () {
      for (final lang in AppLocale.values) {
        final l = lang.strings.reports;
        for (final n in [1, 3]) {
          expect(l.header.classCount(n: n), contains('$n'), reason: lang.name);
          expect(l.period.weeks(n: n), contains('$n'), reason: lang.name);
          expect(
            l.kpi.points(n: n, sign: '+'),
            contains('+$n'),
            reason: lang.name,
          );
          expect(
            l.chapters.tip(name: 'x', pct: '1%', n: n),
            contains('$n'),
            reason: lang.name,
          );
          expect(
            l.watchlist.avgLabel(pct: '1%', n: n),
            contains('$n'),
            reason: lang.name,
          );
          expect(
            l.spread.band(n: n, range: '0–9%'),
            contains('$n'),
            reason: lang.name,
          );
        }
      }
      expect(AppLocale.en.strings.reports.kpi.points(n: 1, sign: '+'), '+1 pt');
      expect(AppLocale.en.strings.reports.kpi.points(n: 3, sign: '-'), '-3 pts');
      expect(AppLocale.ta.strings.reports.header.studentCount(n: 3), '3 மாணவர்கள்');
    });

    test('English ordinals are 1st, 2nd, 3rd and 12th; the others give the bare number', () {
      final en = AppLocale.en.strings;
      expect([1, 2, 3, 4, 11, 12, 13, 21, 22, 23].map((n) => ordinal(n, l: en)), ['1st', '2nd', '3rd', '4th', '11th', '12th', '13th', '21st', '22nd', '23rd']);
      for (final lang in [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
        expect(ordinal(1, l: lang.strings), '1', reason: lang.name);
        expect(ordinal(23, l: lang.strings), '23', reason: lang.name);
      }
    });

    test('labels and phrases read from the language showing now, and the PDF can ask for English', () {
      configurePlurals();
      expect(periodLabel(12), 'This term');
      expect(periodLabel(5), 'Last 5 weeks');
      expect(periodPhrase(5), 'last 5 weeks');
      expect(QuestionType.nat.text, 'Numerical');
      expect(statusLabel(SubmissionStatus.handedIn), 'On time');
      expect(reportsDue(DateTime(2026, 11, 27, 17), now: DateTime(2026, 11, 26)), 'Due tomorrow, 17:00');
      LocaleSettings.setLocaleSync(AppLocale.hi);
      addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
      final hi = AppLocale.hi.strings.reports;
      expect(periodLabel(12), hi.period.label.w12);
      expect(periodPhrase(26), hi.period.phrase.w26);
      expect(periodLabel(12, l: AppLocale.en.strings), 'This term');
      expect(changeText(3.2), hi.kpi.points(n: 3, sign: '+'));
      expect(changeText(3.2, l: AppLocale.en.strings), '+3 pts');
      expect(changeText(.2), hi.kpi.noChange);
      expect(standingLabel(const Standing(rank: 3, of: 14)), hi.labels.standingTop(pct: 30));
      expect(standingLabel(const Standing(rank: 3, of: 14), l: AppLocale.en.strings), 'Top 30%');
      expect(statusLabel(SubmissionStatus.missing), hi.labels.status.missing);
      expect(QuestionType.subjective.text, hi.labels.type.subjective);
      expect(firstName(' '), hi.header.thisStudent);
      expect(isoDate(DateTime(2026, 11, 26)), '2026-11-26');
    });

    test('the spreadsheet headings follow the language, with plain ISO dates', () {
      configurePlurals();
      addTearDown(() => LocaleSettings.setLocaleSync(AppLocale.en));
      final o = ReportOverview.fromJson(overviewJson());
      final r = StudentReport.fromJson(studentJson('s-kabir', 1));
      for (final lang in [AppLocale.hi, AppLocale.mr, AppLocale.ta]) {
        LocaleSettings.setLocaleSync(lang);
        final c = lang.strings.reports.csv;
        final overview = overviewCsv(o, scope: lang.strings.reports.filters.allClasses).split('\r\n');
        expect(overview.first, '${c.title},${lang.strings.reports.filters.allClasses}', reason: lang.name);
        expect(overview, contains('${c.average},66.4,3.2'), reason: lang.name);
        expect(
          overview,
          contains('${c.period},${c.range(from: '2026-09-07', to: '2026-11-29')},${lang.strings.reports.period.weeks(n: 12)}'),
          reason: lang.name,
        );
        final student = studentCsv(r, weeks: 12);
        expect(student, contains('${c.student},Kabir Mehta'), reason: lang.name);
        expect(student, contains('${c.standing},${c.standingOf(rank: 3, total: 14)}'), reason: lang.name);
        expect(student, contains('Electricity unit test,2026-10-08,,58,${lang.strings.reports.labels.status.missing}'), reason: lang.name);
      }
    });
  });
}
