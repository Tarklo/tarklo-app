// Pure helpers for a student's answers: what counts as answered, word counts, numerical values with
// units, fill-in-the-blank text and the labels students see (a, b, c… and i, ii, iii…).

import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../state/work_text.dart';

/// Option letters: a, b, c…
String optionLetter(int i) => i < 26 ? String.fromCharCode(97 + i) : '${i + 1}';

/// List I labels: A, B, C…
String rowLetter(int i) => i < 26 ? String.fromCharCode(65 + i) : '${i + 1}';

/// List II labels: i, ii, iii…
String roman(int n) {
  const table = [(10, 'x'), (9, 'ix'), (5, 'v'), (4, 'iv'), (1, 'i')];
  var left = n + 1;
  final out = StringBuffer();
  for (final (value, glyph) in table) {
    while (left >= value) {
      out.write(glyph);
      left -= value;
    }
  }
  return out.toString();
}

/// The response without the student's working (attachments are kept separately).
Json withoutAttachments(Json? response) => {...?response}..remove('attachments');

/// Upload ids in a response.
List<int> attachmentsOf(Json? response) => readIntList(response?['attachments']);

/// True when [response] answers [q] fully: every blank filled, every List I row matched, the order
/// confirmed. Working photos alone don't count.
bool isAnswered(StudentQuestion q, Json? response) {
  if (response == null) return false;
  final r = AnswerResponse(response);
  switch (q.type) {
    case QuestionType.mcq:
      return r.choice != null;
    case QuestionType.msq:
      return r.choices.isNotEmpty;
    case QuestionType.nat:
      return splitNumeric(r.value ?? '').$1.isNotEmpty;
    case QuestionType.subjective:
      return (r.text ?? '').trim().isNotEmpty;
    case QuestionType.fillBlank:
      final ids = blankIdsOf(q);
      final blanks = r.blanks;
      return ids.isNotEmpty && ids.every((id) => (blanks[id] ?? '').trim().isNotEmpty);
    case QuestionType.match:
      final pairs = r.pairs;
      return q.left.isNotEmpty && List.generate(q.left.length, (i) => i).every((i) => pairs.any((p) => p.left == i));
    case QuestionType.ordering:
      return r.order.length == q.items.length && q.items.isNotEmpty;
  }
}

/// Words in [text], counting runs of non-space characters.
int wordCount(String text) => text.trim().isEmpty ? 0 : text.trim().split(RegExp(r'\s+')).length;

/// "120 words · aim for 150–200", or just the count when there is no range.
String wordCountLabel(int words, WordRange? range) {
  final count = wordsText(words);
  final l = t.student.work.counts;
  if (range == null || (range.min == 0 && range.max == 0)) return count;
  if (range.max <= 0) return l.wordsAtLeast(words: count, min: range.min);
  if (range.min <= 0) return l.wordsUpTo(words: count, max: range.max);
  return l.wordsRange(words: count, min: range.min, max: range.max);
}

final _leadingNumber = RegExp(r'^\s*([-+]?(?:\d[\d,]*)?(?:\.\d*)?(?:[eE][-+]?\d+)?)\s*(.*?)\s*$');

/// Splits "24 Ω" into ("24", "Ω"). Text that doesn't start with a number comes back as (text, "").
(String, String) splitNumeric(String value) {
  final m = _leadingNumber.firstMatch(value);
  final number = m?.group(1) ?? '';
  if (m == null || number.isEmpty || !RegExp(r'\d').hasMatch(number)) return (value.trim(), '');
  return (number, m.group(2) ?? '');
}

/// The stored value: the number with the unit after it ("24 Ω"). The server compares the leading
/// number, so the unit never changes the mark.
String joinNumeric(String number, String unit) {
  final n = number.trim(), u = unit.trim();
  if (n.isEmpty) return '';
  return u.isEmpty ? n : '$n $u';
}

/// Units offered beside a numerical answer.
const commonUnits = ['Ω', 'A', 'V', 'W', 'J', 'N', 'C', 'Hz', 'D', 'm', 'cm', 'mm', 'km', 'kg', 'g', 's', 'm/s', 'm/s²', 'Pa', 'K', '°C', 'kWh', 'mol', 'L', 'mL', '%'];

/// Up to [max] of [commonUnits] for the unit picker: units written in the question text first (a
/// question in volts and ohms lists V and Ω at the top), then the most common, plus [current] when
/// it isn't one of them.
List<String> unitsFor(String questionText, {String current = '', int max = 10}) {
  final mentioned = <String>[];
  for (final u in commonUnits) {
    final escaped = RegExp.escape(u);
    if (RegExp('\\d\\s*$escaped(?![A-Za-z])').hasMatch(questionText)) mentioned.add(u);
  }
  final list = [...mentioned, ...commonUnits.where((u) => !mentioned.contains(u))].take(max).toList();
  if (current.isNotEmpty && !list.contains(current)) list.add(current);
  return list;
}

/// One piece of a fill-in-the-blank text: plain text, or the blank with [blankId].
class BlankPiece {
  const BlankPiece.text(this.text) : blankId = null;
  const BlankPiece.blank(int this.blankId) : text = '';

  final String text;
  final int? blankId;

  bool get isBlank => blankId != null;
}

final _placeholder = RegExp(r'\{\{\s*(\d+)\s*\}\}');

/// Splits "Current is measured with an {{1}} in {{2}}." into text and blanks.
List<BlankPiece> blankPieces(String text) {
  final out = <BlankPiece>[];
  var at = 0;
  for (final m in _placeholder.allMatches(text)) {
    if (m.start > at) out.add(BlankPiece.text(text.substring(at, m.start)));
    out.add(BlankPiece.blank(int.parse(m.group(1)!)));
    at = m.end;
  }
  if (at < text.length) out.add(BlankPiece.text(text.substring(at)));
  return out;
}

/// The blank ids of a fill-in-the-blank question, from the server or else the text.
List<int> blankIdsOf(StudentQuestion q) {
  if (q.blankIds.isNotEmpty) return q.blankIds;
  return [
    for (final p in blankPieces(q.text))
      if (p.isBlank) p.blankId!,
  ];
}

/// Question text with blanks shown as "____" (for lists and the Doodle hand-off).
String plainQuestionText(String text) => text.replaceAll(_placeholder, '____');

/// The ordering a student sees before moving anything: the items as served.
List<int> initialOrder(StudentQuestion q, Json? response) {
  final saved = AnswerResponse(response ?? const {}).order;
  final ids = [for (final i in q.items) i.index];
  if (saved.length == ids.length && saved.toSet().containsAll(ids)) return saved;
  return ids;
}

/// Moves the item at [from] one place up (-1) or down (+1).
List<int> moveItem(List<int> order, int from, int by) {
  final to = from + by;
  if (from < 0 || from >= order.length || to < 0 || to >= order.length) return order;
  final next = [...order];
  final tmp = next[from];
  next[from] = next[to];
  next[to] = tmp;
  return next;
}

/// Sets or toggles [right] for List I row [left]. One-to-one rows hold one pair (picking again
/// replaces it); many-to-many rows toggle.
List<MatchPair> pickMatch(List<MatchPair> pairs, int left, int right, {required bool many}) {
  if (many) {
    final has = pairs.any((p) => p.left == left && p.right == right);
    return has ? pairs.where((p) => !(p.left == left && p.right == right)).toList() : [...pairs, MatchPair(left, right)];
  }
  return [...pairs.where((p) => p.left != left), MatchPair(left, right)]..sort((a, b) => a.left.compareTo(b.left));
}

/// A short, single-line description of a student's answer (review tables, the Doodle hand-off).
String answerSummary(StudentQuestion q, Json? response) {
  if (response == null || !isAnswered(q, response)) {
    return attachmentsOf(response).isNotEmpty ? t.student.work.answers.working.photo : '';
  }
  final r = AnswerResponse(response);
  String optionText(int index) {
    final pos = q.options.indexWhere((o) => o.index == index);
    return pos < 0 ? '' : '${optionLetter(pos)}. ${q.options[pos].text}';
  }

  return switch (q.type) {
    QuestionType.mcq => optionText(r.choice!),
    QuestionType.msq => r.choices.map(optionText).join('; '),
    QuestionType.nat => r.value ?? '',
    QuestionType.subjective => (r.text ?? '').trim(),
    QuestionType.fillBlank => blankIdsOf(q).map((id) => r.blanks[id] ?? '').join(', '),
    QuestionType.match => [
      for (var i = 0; i < q.left.length; i++)
        '${rowLetter(i)} → ${r.pairs.where((p) => p.left == i).map((p) => _rightLabel(q, p.right)).join(', ')}', // i18n-ignore: the student's own answer
    ].join('; '),
    QuestionType.ordering => r.order.map((i) => q.items.where((it) => it.index == i).map((it) => it.text).firstOrNull ?? '').join(' → '),
  };
}

String _rightLabel(StudentQuestion q, int originalIndex) {
  final pos = q.right.indexWhere((r) => r.index == originalIndex);
  return pos < 0 ? '?' : roman(pos);
}

/// The List II label (i, ii…) a student saw for [originalIndex].
String rightLabel(StudentQuestion q, int originalIndex) => _rightLabel(q, originalIndex);
