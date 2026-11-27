import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/reports/export/report_csv.dart';
import 'package:tarklo/features/reports/report_format.dart';

import 'fixtures.dart';

void main() {
  test('periods normalise to what the server accepts', () {
    expect(normaliseWeeks(8), 8);
    expect(normaliseWeeks(26), 26);
    expect(normaliseWeeks(5), defaultWeeks);
    expect(normaliseWeeks(null), defaultWeeks);
    expect(periodLabel(12), 'This term');
    expect(periodPhrase(4), 'last month');
  });

  test('changes read as whole points', () {
    expect(changeText(3.2), '+3 pts');
    expect(changeText(-1.5), '-2 pts');
    expect(changeText(1), '+1 pt');
    expect(changeText(.4), 'No change');
  });

  test('histogram puts 100 in the top band and clamps strays', () {
    final bins = histogramBins([0, 9.9, 10, 55, 99, 100, 120, -3]);
    expect(bins, [3, 1, 0, 0, 0, 1, 0, 0, 0, 3]);
    expect(meanOf([]), isNull);
    expect(meanOf([40, 60]), 50);
  });

  test('percent range keeps 40–100 unless a value is lower', () {
    expect(percentRange([55, 80, null]), (lo: 40.0, hi: 100.0));
    expect(percentRange([33, 80]), (lo: 30.0, hi: 100.0));
    expect(percentRange([-4]), (lo: 0.0, hi: 100.0));
    expect(gridValues(40, 100), [40, 60, 80, 100]);
    expect(gridValues(0, 100), [0, 20, 40, 60, 80, 100]);
  });

  test('x labels thin out on narrow charts and keep the last week', () {
    expect(labelIndices(12, 660), List.generate(12, (i) => i));
    final narrow = labelIndices(12, 200);
    expect(narrow.last, 11);
    expect(narrow.length, lessThan(6));
    expect(labelIndices(1, 100), [0]);
  });

  test('standing reads as top or lower tens', () {
    expect(standingLabel(const Standing(rank: 3, of: 14)), 'Top 30%');
    expect(standingLabel(const Standing(rank: 1, of: 30)), 'Top 10%');
    expect(standingLabel(const Standing(rank: 12, of: 14)), 'Lower 30%');
    expect(ordinal(1), '1st');
    expect(ordinal(12), '12th');
    expect(ordinal(23), '23rd');
  });

  test('routes carry class, student and non-default weeks', () {
    expect(reportsRoute(), '/reports');
    expect(reportsRoute(classId: 4), '/reports?class=4');
    expect(reportsRoute(classId: 4, studentId: 'u-1', weeks: 8), '/reports?class=4&student=u-1&weeks=8');
  });

  test('an overview with nothing marked is empty', () {
    final full = ReportOverview.fromJson(overviewJson());
    expect(overviewIsEmpty(full), isFalse);
    final empty = ReportOverview.fromJson({
      'classes': <Object>[],
      'weeks': 12,
      'from': '2026-09-07',
      'to': '2026-11-29',
      'weekly': [
        {'weekStart': '2026-09-07', 'overall': null, 'byClass': <Object>[]},
      ],
      'byType': <String, Object>{},
    });
    expect(overviewIsEmpty(empty), isTrue);
  });

  group('csv', () {
    test('overview tables with escaping and a formula guard', () {
      final o = ReportOverview.fromJson(overviewJson());
      final csv = overviewCsv(o, scope: 'All classes');
      final lines = csv.split('\r\n');
      expect(lines.first, 'Tarklo report,All classes');
      expect(lines, contains('Average (%),66.4,3.2'));
      expect(lines, contains('Week starting,All classes,10 B,10 A,9 C'));
      expect(lines, contains('2026-09-07,60,58,64,70'));
      expect(lines, contains("Ohm's law,78,210"));
      expect(lines, contains('MSQ,'));
      expect(csv, contains('Ishita Rao,10 B,44,18,62 / 55 / 49 / 44,Ray diagrams'));
      expect(
        toCsv([
          ['=SUM(A1)', 'a,b', 'say "hi"', null, 2.5],
        ]),
        '\'=SUM(A1),"a,b","say ""hi""",,2.5',
      );
    });

    test('student report rows', () {
      final r = StudentReport.fromJson(studentJson('s-kabir', 1));
      final csv = studentCsv(r, weeks: 12);
      expect(csv, contains('Student,Kabir Mehta'));
      expect(csv, contains('Electricity unit test,2026-10-08,,58,Missing'));
      expect(csv, contains('Written,12.5,40'));
    });
  });
}
