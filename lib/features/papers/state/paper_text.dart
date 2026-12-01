// The words the Papers screens build in code: names for model enums that live in lib/api, counts,
// durations and "edited 5 min ago". They read the language showing now, so call them while drawing.
//
// The printed paper (the A4 preview and the PDF) does not use these: its text stays English, see
// paper_pdf.dart.

import 'package:intl/intl.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// A question type's short name: "MCQ", "Numerical", "Group".
String typeLabel(ItemType type) => switch (type.questionType) {
  null => t.papers.labels.type.group,
  QuestionType.mcq => t.papers.labels.type.mcq,
  QuestionType.msq => t.papers.labels.type.msq,
  QuestionType.nat => t.papers.labels.type.nat,
  QuestionType.subjective => t.papers.labels.type.subjective,
  QuestionType.fillBlank => t.papers.labels.type.fillBlank,
  QuestionType.match => t.papers.labels.type.match,
  QuestionType.ordering => t.papers.labels.type.ordering,
};

/// "Easy", "Medium", "Hard"; empty when a question has no difficulty.
String difficultyLabel(Difficulty d) => switch (d) {
  Difficulty.easy => t.papers.labels.difficulty.easy,
  Difficulty.medium => t.papers.labels.difficulty.medium,
  Difficulty.hard => t.papers.labels.difficulty.hard,
  Difficulty.none => '',
};

String _shown(num v) => v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);

/// "1 mark" / "3 marks", with half marks shown as 1.5.
String marksText(num v) => marksLine(v)(_shown(v));

/// The marks line with its number left to the caller, to set the number in its own style (see
/// `around`).
String Function(String value) marksLine(num v) =>
    (value) => t.papers.counts.marks(n: v, value: value);

/// "1 question" / "12 questions".
String questionsText(int n) => t.papers.counts.questions(n: n, value: n);

/// "1 part" / "3 parts".
String partsText(int n) => t.papers.counts.parts(n: n);

String Function(String value) papersLine(int n) =>
    (value) => t.papers.counts.papers(n: n, value: value);

String Function(String value) draftsLine(int n) =>
    (value) => t.papers.counts.drafts(n: n, value: value);

/// "45 min", "1 h 30 min", "3 h".
String durationText(int minutes) {
  final d = t.papers.time;
  if (minutes < 60) return d.min(n: minutes);
  final h = minutes ~/ 60, m = minutes % 60;
  return m == 0 ? d.hours(h: h) : d.hoursMinutes(h: h, m: m);
}

/// "about 15 min", "about 1 h 20 min".
String aboutText(int minutes) {
  final d = t.papers.time;
  if (minutes < 60) return d.aboutMin(n: minutes);
  final h = minutes ~/ 60, m = minutes % 60;
  return m == 0 ? d.aboutHours(h: h) : d.aboutHoursMinutes(h: h, m: m);
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

enum _When { now, yesterday, other }

/// "Just now", "12 min ago", "2 h ago", "Yesterday", a weekday within the week ("Thu"), else "24 Nov".
(_When, String) _ago(DateTime d, DateTime n) {
  final a = t.papers.time.ago;
  final diff = n.difference(d);
  if (diff.inMinutes < 1) return (_When.now, a.now);
  if (diff.inMinutes < 60) return (_When.other, a.minutes(n: diff.inMinutes));
  if (diff.inHours < 24 && _day(d) == _day(n)) return (_When.other, a.hours(n: diff.inHours));
  final days = _day(d).difference(_day(n)).inDays;
  if (days == 0) return (_When.other, a.today);
  if (days == 1) return (_When.other, a.tomorrow);
  if (days == -1) return (_When.yesterday, a.yesterday);
  if (days.abs() < 7) return (_When.other, DateFormat('EEE').format(d));
  return (_When.other, DateFormat('d MMM').format(d));
}

/// "12 min ago", "2 h ago", "Yesterday", "24 Nov".
String paperAgo(DateTime d, {DateTime? now}) => _ago(d, now ?? DateTime.now()).$2;

/// "edited just now", "edited yesterday", "edited 12 min ago", "edited 24 Nov".
String paperEdited(DateTime d, {DateTime? now}) {
  final e = t.papers.time.edited;
  final (kind, text) = _ago(d, now ?? DateTime.now());
  return switch (kind) {
    _When.now => e.now,
    _When.yesterday => e.yesterday,
    _When.other => e.when(when: text),
  };
}

/// Stands in for a value in a translated line, so the value can be set in its own style: pass these
/// for the line's `{named}` values, then split the result with [valueRuns].
const mark1 = '\u0001';
const mark2 = '\u0002';

/// Splits a translated line whose values were passed as [mark1], [mark2] into runs of (text, which).
/// A plain run has no `which`; a value's run has its position in [values], so a caller can set each
/// value in its own style wherever the language puts it.
List<(String, int?)> valueRuns(String line, List<String> values) {
  final out = <(String, int?)>[];
  final run = StringBuffer();
  void flush() {
    if (run.isEmpty) return;
    out.add((run.toString(), null));
    run.clear();
  }

  for (final unit in line.codeUnits) {
    final k = unit - 1;
    if (k >= 0 && k < values.length) {
      flush();
      out.add((values[k], k));
    } else {
      run.writeCharCode(unit);
    }
  }
  flush();
  return out;
}
