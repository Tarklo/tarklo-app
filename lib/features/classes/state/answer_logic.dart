// Pure helpers for showing handed-in answers of every question type against the key.
//
// Answers come with their stored response (MarkingAnswer.rawResponse). When a server leaves it
// out, the parse helpers read the display text back instead: fill_blank "(1) ampere, (2) ohm",
// match "left → right; …", ordering "a → b → c", using the question's own items.

import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/tk_states.dart' show tkMarks;

/// Questions the teacher marks: written answers, and any answer that keeps method marks for the working.
bool teacherMarks(MarkingQuestion q) => q.type == QuestionType.subjective || q.working.methodMarks > 0;

/// "Q1", "Q2", "Q3a", "Q3b", "Q4": a group's parts share one number.
Map<int, String> questionLabels(List<MarkingQuestion> questions) {
  final sorted = [...questions]..sort((a, b) => a.position.compareTo(b.position));
  final out = <int, String>{};
  var n = 0;
  int? lastGroup;
  for (final q in sorted) {
    final group = q.groupId;
    if (group == null || group != lastGroup) n++;
    lastGroup = group;
    out[q.questionId] = group == null || q.part.isEmpty ? 'Q$n' : 'Q$n${q.part}';
  }
  return out;
}

/// "Auto-marked 2 of 3 — the method mark is yours", or null when the question keeps no method marks
/// or nothing was auto-marked.
String? autoScoreLine(MarkingQuestion q, MarkingAnswer a) {
  final method = q.working.methodMarks;
  final auto = a.autoScore;
  if (method <= 0 || auto == null) return null;
  final autoPart = (q.points - method).clamp(0, q.points);
  final tail = method == 1 ? 'the method mark is yours' : 'the $method method marks are yours';
  return 'Auto-marked ${tkMarks(auto)} of $autoPart — $tail';
}

/// The teacher's starting mark: what's saved, else the auto-marked part rounded down to a half mark.
double? startingScore(MarkingAnswer a) {
  if (a.score != null) return a.score;
  final auto = a.autoScore;
  if (auto == null) return null;
  return (auto * 2).floor() / 2;
}

// ---- Fill in the blanks ----

/// One run of a fill-in-the-blanks text: plain words, or blank [blankId].
class BlankRun {
  const BlankRun.text(this.text) : blankId = null;
  const BlankRun.blank(this.blankId) : text = '';

  final String text;
  final int? blankId;

  bool get isBlank => blankId != null;
}

final _placeholder = RegExp(r'\{\{\s*(\d+)\s*\}\}');

/// Splits "Current is measured in {{1}} and resistance in {{2}}." into text and blank runs.
List<BlankRun> blankRuns(String text) {
  final out = <BlankRun>[];
  var i = 0;
  for (final m in _placeholder.allMatches(text)) {
    if (m.start > i) out.add(BlankRun.text(text.substring(i, m.start)));
    out.add(BlankRun.blank(int.parse(m.group(1)!)));
    i = m.end;
  }
  if (i < text.length) out.add(BlankRun.text(text.substring(i)));
  return out;
}

final _blankLabel = RegExp(r'(?:^|, )\((\d+)\) ');

/// Reads "(1) ampere, (2) ohm" into {1: "ampere", 2: "ohm"}.
Map<int, String> parseBlankResponse(String response) {
  final matches = _blankLabel.allMatches(response).toList();
  final out = <int, String>{};
  for (var i = 0; i < matches.length; i++) {
    final m = matches[i];
    final end = i + 1 < matches.length ? matches[i + 1].start : response.length;
    out[int.parse(m.group(1)!)] = response.substring(m.end, end).trim();
  }
  return out;
}

final _leadingNumber = RegExp(r'^\s*[-+]?(\d+\.?\d*|\.\d+)([eE][-+]?\d+)?');

double? _number(String s) {
  final m = _leadingNumber.firstMatch(s);
  return m == null ? null : double.tryParse(m.group(0)!.trim());
}

/// Whether [value] earns blank [b]'s marks, the way the server marks it.
bool blankCorrect(Blank b, String value) {
  final v = value.trim();
  if (v.isEmpty) return false;
  for (final accepted in b.accepted) {
    if (b.kind == BlankKind.number) {
      final x = _number(v), y = _number(accepted);
      if (x != null && y != null) {
        if ((x - y).abs() <= (b.tolerance < 0 ? 0 : b.tolerance) + 1e-9) return true;
        continue;
      }
    }
    final a = accepted.trim();
    if (b.caseSensitive ? a == v : a.toLowerCase() == v.toLowerCase()) return true;
  }
  return false;
}

// ---- Match the following ----

/// Reads "Ammeter → current; Voltmeter → potential difference" back into index pairs using the
/// question's lists (item texts may themselves hold "; " or " → "). Stops at anything it can't place.
List<MatchPair> parseMatchResponse(String response, List<String> left, List<String> right) {
  final out = <MatchPair>[];
  var rest = response;
  while (rest.isNotEmpty) {
    final l = _longest(left, (it) => rest.startsWith('$it → '));
    if (l == null) break;
    rest = rest.substring(left[l].length + 3);
    final r = _longest(right, (it) => rest == it || rest.startsWith('$it; '));
    if (r == null) break;
    out.add(MatchPair(l, r));
    rest = rest.length == right[r].length ? '' : rest.substring(right[r].length + 2);
  }
  return out;
}

int? _longest(List<String> items, bool Function(String item) fits) {
  int? best;
  for (var i = 0; i < items.length; i++) {
    if (fits(items[i]) && (best == null || items[i].length > items[best].length)) best = i;
  }
  return best;
}

/// One List I row as answered: the right-hand items the student chose, and whether the row matches the key.
class MatchRow {
  const MatchRow({required this.left, required this.chosen, required this.key, required this.correct});

  final int left;
  final List<int> chosen;
  final List<int> key;
  final bool correct;
}

List<MatchRow> matchRows(int leftCount, List<MatchPair> answer, List<MatchPair> key) {
  return [
    for (var l = 0; l < leftCount; l++)
      () {
        final chosen = [
          for (final p in answer)
            if (p.left == l) p.right,
        ]..sort();
        final k = [
          for (final p in key)
            if (p.left == l) p.right,
        ]..sort();
        return MatchRow(left: l, chosen: chosen, key: k, correct: chosen.isNotEmpty && _sameList(chosen, k));
      }(),
  ];
}

bool _sameList(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

// ---- Put in order ----

/// Reads "a → b → c" back into indices of the correct-order [items]. Unknown pieces are -1.
List<int> parseOrderResponse(String response, List<String> items) {
  if (response.trim().isEmpty) return const [];
  final out = <int>[];
  var rest = response;
  while (rest.isNotEmpty) {
    int? best;
    for (var i = 0; i < items.length; i++) {
      final it = items[i];
      final fits = rest == it || rest.startsWith('$it → ');
      if (fits && (best == null || it.length > items[best].length)) best = i;
    }
    if (best == null) {
      final cut = rest.indexOf(' → ');
      out.add(-1);
      if (cut < 0) break;
      rest = rest.substring(cut + 3);
      continue;
    }
    out.add(best);
    final taken = items[best].length;
    rest = rest.length == taken ? '' : rest.substring(taken + 3);
  }
  return out;
}
