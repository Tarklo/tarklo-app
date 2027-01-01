// Pure helpers for the Question banks screen: matching, sorting, counting and the text of a
// question split into plain, highlighted and variable runs.

import 'package:intl/intl.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

enum BankSort {
  newest,
  hardest,
  mostMarks,
  byType;

  String get label => switch (this) {
    newest => t.banks.labels.sort.newest,
    hardest => t.banks.labels.sort.hardest,
    mostMarks => t.banks.labels.sort.mostMarks,
    byType => t.banks.labels.sort.byType,
  };
}

/// "Multiple choice", "Pick all that apply", "Numerical answer", "Written answer", …
String typeLongLabel(ItemType type) => switch (type) {
  QuestionType.mcq => t.banks.types.long.mcq,
  QuestionType.msq => t.banks.types.long.msq,
  QuestionType.nat => t.banks.types.long.nat,
  QuestionType.subjective => t.banks.types.long.subjective,
  QuestionType.fillBlank => t.banks.types.long.fillBlank,
  QuestionType.match => t.banks.types.long.match,
  QuestionType.ordering => t.banks.types.long.ordering,
  GroupItemType.group => t.banks.types.long.group,
};

/// The short name on tabs, badges and the legend: "MCQ", "Blanks", "Group".
String typeShortLabel(ItemType type) => switch (type) {
  QuestionType.mcq => t.banks.types.short.mcq,
  QuestionType.msq => t.banks.types.short.msq,
  QuestionType.nat => t.banks.types.short.nat,
  QuestionType.subjective => t.banks.types.short.subjective,
  QuestionType.fillBlank => t.banks.types.short.fillBlank,
  QuestionType.match => t.banks.types.short.match,
  QuestionType.ordering => t.banks.types.short.ordering,
  GroupItemType.group => t.banks.types.short.group,
};

/// The type's name in the Folio drawer's subtitle: "MCQ", "Numerical", "Fill in the blanks", …
String typeName(ItemType type) => switch (type) {
  QuestionType.mcq => t.banks.types.short.mcq,
  QuestionType.msq => t.banks.types.short.msq,
  QuestionType.nat => t.banks.types.short.nat,
  QuestionType.subjective => t.banks.types.short.subjective,
  QuestionType.fillBlank => t.banks.types.long.fillBlank,
  QuestionType.match => t.banks.types.long.match,
  QuestionType.ordering => t.banks.types.long.ordering,
  GroupItemType.group => t.banks.types.long.group,
};

/// "Easy", "Medium", "Hard"; empty when the question has no difficulty.
String difficultyLabel(Difficulty d) => switch (d) {
  Difficulty.easy => t.banks.labels.difficulty.easy,
  Difficulty.medium => t.banks.labels.difficulty.medium,
  Difficulty.hard => t.banks.labels.difficulty.hard,
  Difficulty.none => '',
};

/// "True or false", "Assertion and reason", "Essay"; empty for no preset.
String presetLabel(Preset p) => switch (p) {
  Preset.trueFalse => t.banks.types.kind.trueFalse,
  Preset.assertionReason => t.banks.types.kind.assertionReason,
  Preset.essay => t.banks.labels.essay,
  Preset.none => '',
};

/// "1 mark", "3 marks", "1.5 marks".
String marksLabel(num v) => t.banks.common.marks(n: v, value: v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1));

/// "1 question", "4 questions".
String questionCount(int n) => t.banks.common.questions(n: n);

/// "Today", "Tomorrow", "Yesterday", a weekday within the week ("Thu"), else "24 Nov".
String relDay(DateTime d, {DateTime? now}) {
  final n = now ?? DateTime.now();
  final diff = DateTime(d.year, d.month, d.day).difference(DateTime(n.year, n.month, n.day)).inDays;
  if (diff == 0) return t.banks.common.today;
  if (diff == 1) return t.banks.common.tomorrow;
  if (diff == -1) return t.banks.common.yesterday;
  if (diff.abs() < 7) return DateFormat('EEE').format(d);
  return DateFormat('d MMM').format(d);
}

/// "Physics · Class 10". A bare number for the grade reads as a class.
String bankTopic(Bank bank) {
  final grade = bank.grade.trim();
  final gradeLabel = grade.isEmpty ? '' : (RegExp(r'^\d').hasMatch(grade) ? t.banks.common.classGrade(grade: grade) : grade);
  return [bank.subject.trim(), gradeLabel].where((s) => s.isNotEmpty).join(' · ');
}

/// Stands in for a value in a translated line, so the value can be set in its own style: pass
/// these for the line's `{named}` values, then split the result with [valueRuns].
const mark1 = '\u0001';
const mark2 = '\u0002';

/// Splits a translated line whose values were passed as [mark1], [mark2] into (text, isValue)
/// runs, the values coming from [values] in that order.
List<(String, bool)> valueRuns(String line, List<String> values) {
  final out = <(String, bool)>[];
  final run = StringBuffer();
  void flush() {
    if (run.isEmpty) return;
    out.add((run.toString(), false));
    run.clear();
  }

  for (final unit in line.codeUnits) {
    final k = unit - 1;
    if (k >= 0 && k < values.length) {
      flush();
      out.add((values[k], true));
    } else {
      run.writeCharCode(unit);
    }
  }
  flush();
  return out;
}

String normaliseQuery(String raw) => raw.trim().toLowerCase();

/// Case-insensitive match on the text, options, lists, items, tags, and a group's title,
/// passage and parts. [query] is already normalised.
bool questionMatches(QuestionSummary q, String query) {
  if (query.isEmpty) return true;
  bool has(String s) => s.toLowerCase().contains(query);
  if (has(q.text) || has(q.title) || has(q.stimulus)) return true;
  if (q.options.any(has) || q.left.any(has) || q.right.any(has) || q.items.any(has) || q.tags.any(has)) return true;
  return q.children.any((c) => questionMatches(c, query));
}

/// The bank's own name, subject or tags match.
bool bankMatches(Bank bank, String query) {
  if (query.isEmpty) return true;
  if (bank.name.toLowerCase().contains(query) || bank.subject.toLowerCase().contains(query)) return true;
  return bank.tags.any((t) => t.toLowerCase().contains(query));
}

int difficultyRank(Difficulty d) => switch (d) {
  Difficulty.hard => 3,
  Difficulty.medium => 2,
  Difficulty.easy => 1,
  Difficulty.none => 0,
};

/// The questions to show: of [type] (all when null), matching [query], in [sort] order.
List<QuestionSummary> visibleQuestions(List<QuestionSummary> all, {ItemType? type, String query = '', BankSort sort = BankSort.newest}) {
  final list = [
    for (final q in all)
      if ((type == null || q.type == type) && questionMatches(q, query)) q,
  ];
  int newest(QuestionSummary a, QuestionSummary b) {
    final byTime = b.updatedAt.compareTo(a.updatedAt);
    return byTime != 0 ? byTime : b.id.compareTo(a.id);
  }

  list.sort(switch (sort) {
    BankSort.newest => newest,
    BankSort.hardest => (a, b) {
      final d = difficultyRank(b.difficulty) - difficultyRank(a.difficulty);
      return d != 0 ? d : newest(a, b);
    },
    BankSort.mostMarks => (a, b) {
      final d = b.points - a.points;
      return d != 0 ? d : newest(a, b);
    },
    BankSort.byType => (a, b) {
      final d = a.type.order - b.type.order;
      return d != 0 ? d : newest(a, b);
    },
  });
  return list;
}

TypeMix typeMixOf(Iterable<QuestionSummary> qs) {
  final n = <ItemType, int>{};
  for (final q in qs) {
    n[q.type] = (n[q.type] ?? 0) + 1;
  }
  return _mix((t) => n[t] ?? 0);
}

TypeMix _mix(int Function(ItemType t) count) => TypeMix(
  mcq: count(ItemType.mcq),
  msq: count(ItemType.msq),
  nat: count(ItemType.nat),
  subjective: count(ItemType.subjective),
  fillBlank: count(ItemType.fillBlank),
  match: count(ItemType.match),
  ordering: count(ItemType.ordering),
  group: count(ItemType.group),
);

TypeMix _addMix(TypeMix a, TypeMix b, int sign) => _mix((t) => (a.count(t) + sign * b.count(t)).clamp(0, 1 << 30));

/// The bank's counts taken from its full question list.
Bank recountBank(Bank bank, List<QuestionSummary> qs, {DateTime? updatedAt}) =>
    bank.copyWith(questionCount: qs.length, typeMix: typeMixOf(qs), totalPoints: qs.fold<int>(0, (n, q) => n + q.points), updatedAt: updatedAt);

/// The bank's counts after [added] arrive and [removed] leave, for banks whose list isn't loaded.
Bank adjustBank(Bank bank, {List<QuestionSummary> added = const [], List<QuestionSummary> removed = const [], DateTime? updatedAt}) {
  final count = bank.questionCount + added.length - removed.length;
  final points = bank.totalPoints + added.fold<int>(0, (n, q) => n + q.points) - removed.fold<int>(0, (n, q) => n + q.points);
  return bank.copyWith(
    questionCount: count < 0 ? 0 : count,
    totalPoints: points < 0 ? 0 : points,
    typeMix: _addMix(_addMix(bank.typeMix, typeMixOf(added), 1), typeMixOf(removed), -1),
    updatedAt: updatedAt,
  );
}

/// The same question (or group, with its parts), now living in [bank].
QuestionSummary inBank(QuestionSummary q, Bank bank) => q.copyWith(
  bankId: bank.id,
  bankName: bank.name,
  children: [for (final c in q.children) c.copyWith(bankId: bank.id, bankName: bank.name)],
);

/// Easy, medium and hard counts.
({int easy, int medium, int hard}) difficultyCounts(Iterable<QuestionSummary> qs) {
  var easy = 0, medium = 0, hard = 0;
  for (final q in qs) {
    switch (q.difficulty) {
      case Difficulty.easy:
        easy++;
      case Difficulty.medium:
        medium++;
      case Difficulty.hard:
        hard++;
      case Difficulty.none:
        break;
    }
  }
  return (easy: easy, medium: medium, hard: hard);
}

/// "1.8" marks a question, "0" for an empty bank.
String marksPerQuestion(int totalPoints, int count) {
  if (count == 0) return '0';
  final v = totalPoints / count;
  return v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);
}

/// Whether the card can offer Make variants (options to reshuffle or values to change) or
/// Split into parts (written answers).
bool canMakeVariants(QuestionSummary q) => q.hasVariables || q.options.isNotEmpty;
bool canSplit(QuestionSummary q) => q.type == QuestionType.subjective;

/// Ordering questions with 3 or more items can become a four-choice MCQ.
bool canConvertToMcq(QuestionSummary q) => q.type == QuestionType.ordering && q.items.length >= 3;

/// i, ii, iii … for List II.
String roman(int i) => const ['i', 'ii', 'iii', 'iv', 'v', 'vi', 'vii', 'viii', 'ix', 'x', 'xi', 'xii'][i.clamp(0, 11)];

/// "A–iii  B–iv  C–ii": each List I row with the List II items it matches.
String matchKey(List<String> left, List<MatchPair> pairs) => [
  for (var i = 0; i < left.length; i++)
    '${String.fromCharCode(65 + i)}–${[for (final p in pairs)
      if (p.left == i) roman(p.right)].join(',')}',
].join('  ');

/// "per pair", "adjacent pairs", "all or nothing".
String scoringLabel(Scoring s) => scoringName(s).toLowerCase();

/// "Per pair", "Adjacent pairs", "All or nothing".
String scoringName(Scoring s) => switch (s) {
  Scoring.perPair => t.banks.scoring.name.perPair,
  Scoring.perRow => t.banks.scoring.name.perRow,
  Scoring.adjacentPairs => t.banks.scoring.name.adjacentPairs,
  Scoring.perPosition => t.banks.scoring.name.perPosition,
  Scoring.allOrNothing => t.banks.scoring.name.allOrNothing,
};

/// "Working required · 1 mark", "Working optional"; null when no working is asked for.
String? workingLabel(WorkingPolicy w) {
  if (!w.asksForWorking) return null;
  final what = w.policy == WorkingMode.required ? t.banks.card.workingRequired : t.banks.card.workingOptional;
  final m = w.methodMarks;
  return m > 0 ? t.banks.card.workingMarks(n: m, what: what) : what;
}

/// "(a)", "(b)" … for a group's parts.
String partLabel(int i) => '(${String.fromCharCode(97 + i)})';

/// The `{{n}}` placeholders in a fill-in-the-blanks text, in order of first appearance.
List<int> blankNumbers(String text) {
  final out = <int>[];
  for (final m in _blankPattern.allMatches(text)) {
    final n = int.parse(m.group(1)!);
    if (!out.contains(n)) out.add(n);
  }
  return out;
}

final _blankPattern = RegExp(r'\{\{(\d+)\}\}');

enum SegmentKind { plain, match, variable, blank }

/// A run of question text. For a variable, [text] is its value (or its name until the value is known).
class TextSegment {
  const TextSegment(this.text, this.kind, {this.variable});

  final String text;
  final SegmentKind kind;
  final String? variable;

  @override
  bool operator ==(Object other) => other is TextSegment && other.text == text && other.kind == kind && other.variable == variable;

  @override
  int get hashCode => Object.hash(text, kind, variable);

  @override
  String toString() => '${kind.name}($text)';
}

final _variablePattern = RegExp(r'\{\{\s*(\w+)\s*\}\}|\{(\w+)\}');

/// Splits [text] into plain runs, [query] matches and template variables (`{R}` or `{{R}}`).
/// Variables are only read when the question [hasVariables]; when [values] is given only its
/// names count, shown with their values. With [blanks], `{{1}}` reads as blank 1 instead
/// (the segment's [TextSegment.variable] is its number).
List<TextSegment> questionSegments(String text, {bool hasVariables = false, Map<String, String>? values, String query = '', bool blanks = false}) {
  final out = <TextSegment>[];
  void addPlain(String run) {
    if (run.isEmpty) return;
    if (query.isEmpty) {
      out.add(TextSegment(run, SegmentKind.plain));
      return;
    }
    final lower = run.toLowerCase();
    var at = 0;
    while (true) {
      final hit = lower.indexOf(query, at);
      if (hit < 0) break;
      if (hit > at) out.add(TextSegment(run.substring(at, hit), SegmentKind.plain));
      out.add(TextSegment(run.substring(hit, hit + query.length), SegmentKind.match));
      at = hit + query.length;
    }
    if (at < run.length) out.add(TextSegment(run.substring(at), SegmentKind.plain));
  }

  if (blanks) {
    var at = 0;
    for (final m in _blankPattern.allMatches(text)) {
      addPlain(text.substring(at, m.start));
      out.add(TextSegment(m.group(1)!, SegmentKind.blank, variable: m.group(1)));
      at = m.end;
    }
    addPlain(text.substring(at));
    return out;
  }
  if (!hasVariables) {
    addPlain(text);
    return out;
  }
  var at = 0;
  for (final m in _variablePattern.allMatches(text)) {
    final name = m.group(1) ?? m.group(2)!;
    if (values != null && !values.containsKey(name)) continue;
    addPlain(text.substring(at, m.start));
    final value = values?[name];
    out.add(TextSegment(value == null || value.isEmpty ? name : value, SegmentKind.variable, variable: name));
    at = m.end;
  }
  addPlain(text.substring(at));
  return out;
}
