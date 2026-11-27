// Pure helpers between the per-type questions (BankQuestion, QuestionInput), the list rows
// (QuestionSummary) and groups: list rows from saved questions, copies, variables, and the
// "Convert to MCQ" of an ordering question.

import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';

/// A template variable from `variableConfig`: `{R}` in the text, shown with its default value.
class QuestionVariable {
  const QuestionVariable({required this.name, this.description = '', this.value = ''});

  final String name;
  final String description;

  /// The default value as text ("12 Ω", "0.5").
  final String value;
}

/// The variables in [q]'s `variableConfig`, in the order the server sent them.
List<QuestionVariable> variablesOf(BankQuestion q) => [
  for (final entry in q.variableConfig.entries)
    QuestionVariable(name: entry.key, description: readString(asJson(entry.value)['description']), value: _valueText(asJson(entry.value)['defaultValue'])),
];

String _valueText(Object? value) {
  if (value == null) return '';
  if (value is double && value == value.roundToDouble()) return value.toInt().toString();
  if (value is Map) return readString(value['value'] ?? value['text'] ?? value);
  return value.toString();
}

/// The list row the bank screen keeps, built from a saved question.
QuestionSummary summaryOf(BankQuestion q, {required String bankName}) {
  final base = QuestionSummary(
    type: q.type,
    id: q.id,
    bankId: q.bankId,
    bankName: bankName,
    text: q.text,
    points: q.points,
    difficulty: q.difficulty,
    tags: q.tags,
    groupId: q.groupId,
    position: q.position,
    preset: q.preset,
    working: q.working,
    hasVariables: q.variableConfig.isNotEmpty,
    updatedAt: q.updatedAt,
  );
  return switch (q) {
    final McqQuestion m => base.copyWith(options: m.options, answerIndex: m.answerIndex),
    final MsqQuestion m => base.copyWith(options: m.options, answerIndices: m.answerIndices),
    final NatQuestion n => base.copyWith(answer: n.answer),
    final SubjectiveQuestion s => base.copyWith(
      idealAnswer: s.idealAnswer,
      criteria: [for (final r in s.gradingCriteria.rubricItems) r.description],
      criteriaPoints: [for (final r in s.gradingCriteria.rubricItems) r.points.toDouble()],
      expectedWords: s.expectedWords,
    ),
    final FillBlankQuestion f => base.copyWith(blanks: f.blanks),
    final MatchQuestion m => base.copyWith(left: m.left, right: m.right, pairs: m.pairs, matchMode: m.matchMode, scoring: m.scoring),
    final OrderingQuestion o => base.copyWith(items: o.items, scoring: o.scoring),
    _ => base,
  };
}

/// The list row for a group, with its parts by position.
QuestionSummary groupSummary(QuestionGroup g, {String? bankName}) => QuestionSummary(
  type: ItemType.group,
  id: g.id,
  bankId: g.bankId,
  bankName: bankName ?? g.bankName,
  text: '',
  title: g.title,
  stimulus: g.stimulus,
  points: g.points != 0 ? g.points : g.children.fold<int>(0, (n, c) => n + c.points),
  difficulty: g.difficulty,
  tags: g.tags,
  children: [...g.children]..sort((a, b) => a.position.compareTo(b.position)),
  updatedAt: g.updatedAt,
);

/// [q] as its own question again, out of any group.
QuestionSummary withoutGroup(QuestionSummary q) => QuestionSummary(
  type: q.type,
  id: q.id,
  bankId: q.bankId,
  bankName: q.bankName,
  text: q.text,
  points: q.points,
  difficulty: q.difficulty,
  tags: q.tags,
  preset: q.preset,
  working: q.working,
  options: q.options,
  answerIndex: q.answerIndex,
  answerIndices: q.answerIndices,
  answer: q.answer,
  idealAnswer: q.idealAnswer,
  criteria: q.criteria,
  criteriaPoints: q.criteriaPoints,
  expectedWords: q.expectedWords,
  blanks: q.blanks,
  left: q.left,
  right: q.right,
  pairs: q.pairs,
  matchMode: q.matchMode,
  scoring: q.scoring,
  items: q.items,
  hasVariables: q.hasVariables,
  updatedAt: DateTime.now(),
);

/// The whole of [q] as a create body: variables included, placed in [groupId] (top level when null).
QuestionInput copyInput(BankQuestion q, {int? groupId}) {
  final vars = q.variableConfig.isEmpty ? null : q.variableConfig;
  return switch (q) {
    final McqQuestion m => McqInput(
      question: m.text,
      points: m.points,
      difficulty: m.difficulty,
      tags: m.tags,
      groupId: groupId,
      preset: m.preset,
      working: m.working,
      options: m.options,
      answerIndex: m.answerIndex,
      optionDataType: m.optionDataType,
      variableConfig: vars,
    ),
    final MsqQuestion m => MsqInput(
      question: m.text,
      points: m.points,
      difficulty: m.difficulty,
      tags: m.tags,
      groupId: groupId,
      preset: m.preset,
      working: m.working,
      options: m.options,
      answerIndices: m.answerIndices,
      optionDataType: m.optionDataType,
      variableConfig: vars,
    ),
    final NatQuestion n => NatInput(
      question: n.text,
      points: n.points,
      difficulty: n.difficulty,
      tags: n.tags,
      groupId: groupId,
      preset: n.preset,
      working: n.working,
      answer: n.answer,
      answerDataType: n.answerDataType,
      precision: n.precision,
      answerFormula: n.answerFormula,
      tolerance: n.tolerance,
      variableConfig: vars,
    ),
    final SubjectiveQuestion s => SubjectiveInput(
      question: s.text,
      points: s.points,
      difficulty: s.difficulty,
      tags: s.tags,
      groupId: groupId,
      preset: s.preset,
      working: s.working,
      idealAnswer: s.idealAnswer,
      gradingCriteria: s.gradingCriteria,
      expectedWords: s.expectedWords,
      variableConfig: vars,
    ),
    final FillBlankQuestion f => FillBlankInput(
      question: f.text,
      points: f.points,
      difficulty: f.difficulty,
      tags: f.tags,
      groupId: groupId,
      preset: f.preset,
      working: f.working,
      blanks: f.blanks,
    ),
    final MatchQuestion m => MatchInput(
      question: m.text,
      points: m.points,
      difficulty: m.difficulty,
      tags: m.tags,
      groupId: groupId,
      preset: m.preset,
      working: m.working,
      left: m.left,
      right: m.right,
      pairs: m.pairs,
      matchMode: m.matchMode,
      scoring: m.scoring,
    ),
    final OrderingQuestion o => OrderingInput(
      question: o.text,
      points: o.points,
      difficulty: o.difficulty,
      tags: o.tags,
      groupId: groupId,
      preset: o.preset,
      working: o.working,
      items: o.items,
      scoring: o.scoring,
    ),
    _ => throw ArgumentError.value(q, 'q', 'unknown question type'),
  };
}

// ---------------------------------------------------------------- Convert to MCQ

/// "A", "B", … for item [i].
String itemLetter(int i) => String.fromCharCode(65 + i);

/// The four sequences an ordering question becomes as an MCQ.
class OrderingAsMcq {
  const OrderingAsMcq({required this.labelled, required this.options, required this.answerIndex});

  /// The items in the order they are printed, A first.
  final List<String> labelled;

  /// Four sequences of letters ("C–A–D–B"); [answerIndex] is the right one.
  final List<String> options;
  final int answerIndex;

  String get answer => options[answerIndex];
}

/// A polynomial hash kept under 2^31, so it is exact on every platform (web numbers included):
/// the same items always give the same choices.
int _stableHash(Iterable<String> parts) {
  var h = 7;
  for (final p in parts) {
    for (final unit in [...p.codeUnits, 0x1f]) {
      h = (h * 31 + unit) % 2147483647;
    }
  }
  return h == 0 ? 1 : h;
}

/// Park–Miller: a seeded generator whose products stay well inside 2^53.
class _Seeded {
  _Seeded(this._s);
  int _s;

  int next(int max) {
    _s = (_s * 48271) % 2147483647;
    return _s % max;
  }

  void shuffle<T>(List<T> list) {
    for (var i = list.length - 1; i > 0; i--) {
      final j = next(i + 1);
      final t = list[i];
      list[i] = list[j];
      list[j] = t;
    }
  }
}

/// Turns the [items] (in the correct order) into four sequences to choose from. The items are
/// printed under shuffled letters so the right sequence isn't simply A–B–C–D; the three others
/// swap the first pair, swap the last pair and reverse the sequence (or the next distinct
/// permutation when those repeat). The same items always give the same result. Null when there
/// are fewer than 3 items: 2 items only have 2 orders.
OrderingAsMcq? orderingChoices(List<String> items) {
  final n = items.length;
  if (n < 3) return null;
  final rng = _Seeded(_stableHash(items));
  // printed[k] = index (in the correct order) of the item printed under letter k.
  final printed = List<int>.generate(n, (i) => i);
  rng.shuffle(printed);
  if (List.generate(n, (i) => i).every((i) => printed[i] == i)) {
    printed.add(printed.removeAt(0));
  }
  final letterOf = List<int>.filled(n, 0);
  for (var k = 0; k < n; k++) {
    letterOf[printed[k]] = k;
  }
  final right = [for (var i = 0; i < n; i++) letterOf[i]];

  List<int> swap(List<int> s, int a, int b) {
    final c = [...s];
    final t = c[a];
    c[a] = c[b];
    c[b] = t;
    return c;
  }

  String key(List<int> s) => s.join(',');
  final seen = {key(right)};
  final picks = <List<int>>[];
  void offer(List<int> s) {
    if (picks.length < 3 && seen.add(key(s))) picks.add(s);
  }

  offer(swap(right, 0, 1));
  offer(swap(right, n - 2, n - 1));
  offer(right.reversed.toList());
  offer([...right.skip(1), right.first]);
  offer(swap(right, 0, n - 1));
  for (var a = 0; a < n && picks.length < 3; a++) {
    for (var b = a + 1; b < n && picks.length < 3; b++) {
      offer(swap(right, a, b));
    }
  }

  String text(List<int> s) => s.map(itemLetter).join('–');
  final options = [text(right), for (final p in picks) text(p)];
  final order = List<int>.generate(options.length, (i) => i);
  rng.shuffle(order);
  return OrderingAsMcq(labelled: [for (final k in printed) items[k]], options: [for (final i in order) options[i]], answerIndex: order.indexOf(0));
}

/// An MCQ in the same bank made from an ordering question: the items listed under letters, and
/// four sequences to choose from. Null when there are fewer than 3 items.
McqInput? orderingToMcq(QuestionSummary q) {
  final c = orderingChoices(q.items);
  if (c == null) return null;
  final lines = [for (var k = 0; k < c.labelled.length; k++) '${itemLetter(k)}. ${c.labelled[k]}'];
  return McqInput(
    question: '${q.text.trim()}\n${lines.join('\n')}',
    points: q.points < 1 ? 1 : q.points,
    difficulty: q.difficulty == Difficulty.none ? null : q.difficulty,
    tags: q.tags,
    options: c.options,
    answerIndex: c.answerIndex,
  );
}
