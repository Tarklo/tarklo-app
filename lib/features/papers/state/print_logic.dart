// How each question type prints on the paper and in its answer key: blanks, List I / List II,
// sequences, group parts and working boxes. Pure, so the live preview and the PDF agree.

import '../../../api/api.dart';
import 'paper_text.dart';

/// "A", "B", … "Z", then "AA".
String upperLetter(int i) => i < 26 ? String.fromCharCode(65 + i) : '${upperLetter(i ~/ 26 - 1)}${upperLetter(i % 26)}';

/// "i", "ii", "iii", "iv" … for List II.
String roman(int i) {
  var n = i + 1;
  const table = [(1000, 'm'), (900, 'cm'), (500, 'd'), (400, 'cd'), (100, 'c'), (90, 'xc'), (50, 'l'), (40, 'xl'), (10, 'x'), (9, 'ix'), (5, 'v'), (4, 'iv'), (1, 'i')];
  final out = StringBuffer();
  for (final (v, s) in table) {
    while (n >= v) {
      out.write(s);
      n -= v;
    }
  }
  return out.toString();
}

/// "a", "b", … for a group's parts.
String partLetter(int i) => i < 26 ? String.fromCharCode(97 + i) : '${partLetter(i ~/ 26 - 1)}${partLetter(i % 26)}';

// ---- Fill in the blanks ----

final _blankPattern = RegExp(r'\{\{\s*(\d+)\s*\}\}');

/// A run of plain text, or the place where blank [blank] goes.
typedef BlankPiece = ({String text, int? blank});

/// Splits a fill-in-the-blanks text at its `{{n}}` placeholders.
List<BlankPiece> blankPieces(String text) {
  final out = <BlankPiece>[];
  var at = 0;
  for (final m in _blankPattern.allMatches(text)) {
    if (m.start > at) out.add((text: text.substring(at, m.start), blank: null));
    out.add((text: '', blank: int.parse(m.group(1)!)));
    at = m.end;
  }
  if (at < text.length) out.add((text: text.substring(at), blank: null));
  return out;
}

/// The blank as a student sees it: "(1) ________".
String blankGap(int id) => '($id) ________';

/// What earns the marks for blank [id]: "ampere", "6 / 6.0 (±0.1)"; "–" when unknown.
String blankAnswer(QuestionSummary q, int id) {
  final b = q.blanks.where((b) => b.id == id).firstOrNull;
  if (b == null || b.accepted.isEmpty) return '–';
  final words = b.accepted.map((a) => a.trim()).where((a) => a.isNotEmpty).join(' / ');
  if (words.isEmpty) return '–';
  if (b.kind == BlankKind.number && b.tolerance > 0) return '$words (±${_trim(b.tolerance)})';
  return words;
}

String _trim(double v) => v == v.roundToDouble() ? v.toInt().toString() : v.toString();

/// The text with "(1) ________" for each blank.
String gappedText(String text) => text.replaceAllMapped(_blankPattern, (m) => blankGap(int.parse(m.group(1)!)));

/// The text with each blank's answer in place.
String filledText(QuestionSummary q) => q.text.replaceAllMapped(_blankPattern, (m) => blankAnswer(q, int.parse(m.group(1)!)));

/// "(1) ampere · (2) ohm".
String blanksKey(QuestionSummary q) {
  final ids = [for (final p in blankPieces(q.text)) ?p.blank];
  if (ids.isEmpty) return '–';
  return ids.map((id) => '($id) ${blankAnswer(q, id)}').join(' · ');
}

// ---- Match the following ----

bool isMatrix(QuestionSummary q) => q.matchMode == MatchMode.manyToMany;

/// One printed row of the List I / List II table ("" where a list has run out).
typedef MatchRow = ({String left, String right});

List<MatchRow> matchRows(QuestionSummary q) {
  final n = q.left.length > q.right.length ? q.left.length : q.right.length;
  return [for (var i = 0; i < n; i++) (left: i < q.left.length ? '${upperLetter(i)}. ${q.left[i]}' : '', right: i < q.right.length ? '${roman(i)}. ${q.right[i]}' : '')];
}

/// "A–iii, B–iv, C–i"; a matrix match lists every match of each row: "A–i, iii; B–ii".
String matchKey(QuestionSummary q) {
  final valid = [
    for (final p in q.pairs)
      if (p.left >= 0 && p.left < q.left.length && p.right >= 0 && p.right < q.right.length) p,
  ]..sort((a, b) => a.left != b.left ? a.left.compareTo(b.left) : a.right.compareTo(b.right));
  if (valid.isEmpty) return '–';
  if (!isMatrix(q)) return valid.map((p) => '${upperLetter(p.left)}–${roman(p.right)}').join(', ');
  final rows = <int, List<int>>{};
  for (final p in valid) {
    rows.putIfAbsent(p.left, () => []).add(p.right);
  }
  return rows.entries.map((e) => '${upperLetter(e.key)}–${e.value.map(roman).join(', ')}').join('; ');
}

// ---- Put in order ----

/// The order the items print in: entry k is the index (in the correct order) of the item
/// printed k-th. Shuffled the same way every time for a question, and never already correct.
List<int> printedOrder(QuestionSummary q) {
  final n = q.items.length;
  final order = List<int>.generate(n, (i) => i);
  if (n < 2) return order;
  // A small fixed generator, so the preview, the PDF and every device agree.
  var seed = (q.id * 2654435761 + n * 40503) & 0x7fffffff;
  int next(int bound) {
    seed = (seed * 1103515245 + 12345) & 0x7fffffff;
    return seed % bound;
  }

  for (var i = n - 1; i > 0; i--) {
    final j = next(i + 1);
    final t = order[i];
    order[i] = order[j];
    order[j] = t;
  }
  var sorted = true;
  for (var i = 0; i < n; i++) {
    if (order[i] != i) sorted = false;
  }
  if (sorted) order.add(order.removeAt(0));
  return order;
}

/// The items as printed: "A. Plot V against I".
List<String> printedItems(QuestionSummary q) {
  final order = printedOrder(q);
  return [for (var k = 0; k < order.length; k++) '${upperLetter(k)}. ${q.items[order[k]]}'];
}

/// The correct sequence in printed letters: "C, A, D, B".
String orderingKey(QuestionSummary q) {
  final order = printedOrder(q);
  if (order.isEmpty) return '–';
  final at = {for (var k = 0; k < order.length; k++) order[k]: k};
  return [for (var i = 0; i < order.length; i++) upperLetter(at[i]!)].join(', ');
}

// The lines below are printed on the paper, so they stay English like the PDF.
const sequenceLine = 'Write the correct sequence: ____________'; // i18n-ignore

// ---- Groups and working ----

/// A group prints its title (when it has one) above the stimulus.
String groupHeading(QuestionSummary q) => q.title.trim();

/// Questions that ask for working get a ruled "Show your working" box on the paper.
bool asksForWorking(QuestionSummary q) => q.working.policy != WorkingMode.none;

const workingLabel = 'Show your working'; // i18n-ignore

/// One line for lists and rows: a group's title (or its stimulus), blanks as "____".
String listText(QuestionSummary q) {
  if (q.isGroup) {
    final title = q.title.trim();
    return title.isNotEmpty ? title : q.stimulus.trim();
  }
  return plainText(q.text);
}

/// A question's text for a list, with any blanks as "____".
String plainText(String text) => text.replaceAll(_blankPattern, '____');

/// "1 part" / "3 parts" for a group; "" otherwise. Shown on screen, so in the language showing.
String partsLabel(QuestionSummary q) => q.isGroup ? partsText(q.children.length) : '';
