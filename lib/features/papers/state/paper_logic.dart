// Pure rules for question papers (CONTRACT §4), shared by the cubit, the preview and the PDF.

import '../../../api/api.dart';
import 'print_logic.dart';

/// The list segment.
enum PaperFilter { all, draft, ready }

List<PaperSummary> filterPapers(List<PaperSummary> papers, PaperFilter filter) => switch (filter) {
  PaperFilter.all => papers,
  PaperFilter.draft => [
    for (final p in papers)
      if (p.status == PaperStatus.draft) p,
  ],
  PaperFilter.ready => [
    for (final p in papers)
      if (p.status == PaperStatus.ready) p,
  ],
};

/// "45 min", "1 h 30 min", "3 h", as printed on the paper: English, like the rest of the page and the
/// PDF. On screen, the language's own words are `durationText` in paper_text.dart.
String durationLabel(int minutes) {
  if (minutes < 60) return '$minutes min';
  final h = minutes ~/ 60, m = minutes % 60;
  return m == 0 ? '$h h' : '$h h $m min'; // i18n-ignore
}

/// round(totalMarks × 2.2), as the server computes `estimatedMinutes`.
int estimateMinutes(int totalMarks) => (totalMarks * 2.2).round();

int sectionMarks(PaperSection section) => section.items.fold(0, (n, q) => n + q.points);

/// The questions an item counts as: a group's parts (each taking the group's difficulty when it
/// has none of its own), or the question itself.
Iterable<QuestionSummary> answerableParts(QuestionSummary q) sync* {
  if (!q.isGroup) {
    yield q;
    return;
  }
  for (final c in q.children) {
    yield c.difficulty == Difficulty.none ? c.copyWith(difficulty: q.difficulty) : c;
  }
}

/// Marks per difficulty, counting a group's parts as the server does. Questions without a
/// difficulty count in none of them.
DifficultySplit splitOf(Iterable<QuestionSummary> items) {
  var easy = 0, medium = 0, hard = 0;
  for (final q in items.expand(answerableParts)) {
    switch (q.difficulty) {
      case Difficulty.easy:
        easy += q.points;
      case Difficulty.medium:
        medium += q.points;
      case Difficulty.hard:
        hard += q.points;
      case Difficulty.none:
        break;
    }
  }
  return DifficultySplit(easy: easy, medium: medium, hard: hard);
}

Iterable<QuestionSummary> allItems(List<PaperSection> sections) => sections.expand((s) => s.items);

/// An item's ref plus, for a group, its parts' refs: a question may not be on a paper both
/// alone and inside its group.
Set<QuestionRef> refsOf(QuestionSummary q) => {q.ref, for (final c in q.children) c.ref};

Set<QuestionRef> usedRefs(PaperDetail paper) => {for (final q in allItems(paper.sections)) ...refsOf(q)};

/// True when [q] (or any part of it) is already in [used].
bool isUsed(QuestionSummary q, Set<QuestionRef> used) => refsOf(q).any(used.contains);

/// [paper] with [sections], every derived number recomputed. Editing the sections of a ready
/// paper moves it back to draft, as the server does.
PaperDetail withSections(PaperDetail paper, List<PaperSection> sections, {DateTime? now}) {
  final fixed = [for (final s in sections) s.copyWith(marks: sectionMarks(s))];
  final items = allItems(fixed).toList();
  final total = items.fold(0, (n, q) => n + q.points);
  return paper.copyWith(
    sections: fixed,
    totalMarks: total,
    questionCount: items.expand(answerableParts).length,
    difficulty: splitOf(items),
    estimatedMinutes: estimateMinutes(total),
    status: PaperStatus.draft,
    updatedAt: now ?? DateTime.now(),
  );
}

/// The summary a list card shows for [paper].
PaperSummary summaryOf(PaperSummary paper) => PaperSummary(
  id: paper.id,
  title: paper.title,
  classLabel: paper.classLabel,
  subject: paper.subject,
  durationMinutes: paper.durationMinutes,
  targetMarks: paper.targetMarks,
  totalMarks: paper.totalMarks,
  questionCount: paper.questionCount,
  status: paper.status,
  hasSetB: paper.hasSetB,
  createdAt: paper.createdAt,
  updatedAt: paper.updatedAt,
);

// ---- Section edits (all return new lists; null when the edit is out of range) ----

List<PaperSection>? moveItem(List<PaperSection> sections, int section, int index, int delta) {
  if (section < 0 || section >= sections.length) return null;
  final items = [...sections[section].items];
  final to = index + delta;
  if (index < 0 || index >= items.length || to < 0 || to >= items.length) return null;
  final q = items.removeAt(index);
  items.insert(to, q);
  return [for (var i = 0; i < sections.length; i++) i == section ? sections[i].copyWith(items: items) : sections[i]];
}

List<PaperSection>? removeItem(List<PaperSection> sections, int section, int index) {
  if (section < 0 || section >= sections.length) return null;
  final items = [...sections[section].items];
  if (index < 0 || index >= items.length) return null;
  items.removeAt(index);
  return [for (var i = 0; i < sections.length; i++) i == section ? sections[i].copyWith(items: items) : sections[i]];
}

/// Puts [q] back at [index] (clamped). Null if it is already somewhere in the paper.
List<PaperSection>? insertItem(List<PaperSection> sections, int section, int index, QuestionSummary q) {
  if (section < 0 || section >= sections.length) return null;
  final used = {for (final x in allItems(sections)) ...refsOf(x)};
  if (isUsed(q, used)) return null;
  final items = [...sections[section].items];
  items.insert(index.clamp(0, items.length), q);
  return [for (var i = 0; i < sections.length; i++) i == section ? sections[i].copyWith(items: items) : sections[i]];
}

/// Appends the questions not already in the paper (a question may appear once per paper, on
/// its own or as part of a group).
({List<PaperSection> sections, List<QuestionSummary> added})? appendItems(List<PaperSection> sections, int section, List<QuestionSummary> qs) {
  if (section < 0 || section >= sections.length) return null;
  final used = {for (final q in allItems(sections)) ...refsOf(q)};
  final added = <QuestionSummary>[];
  for (final q in qs) {
    if (isUsed(q, used)) continue;
    used.addAll(refsOf(q));
    added.add(q);
  }
  if (added.isEmpty) return (sections: sections, added: added);
  return (
    sections: [
      for (var i = 0; i < sections.length; i++) i == section ? sections[i].copyWith(items: [...sections[i].items, ...added]) : sections[i],
    ],
    added: added,
  );
}

List<PaperSection>? renameSection(List<PaperSection> sections, int section, String name, String note) {
  if (section < 0 || section >= sections.length || name.trim().isEmpty) return null;
  return [for (var i = 0; i < sections.length; i++) i == section ? sections[i].copyWith(name: name.trim(), note: note.trim()) : sections[i]];
}

// ---- Marks meter ----

enum MarksFit { adds, under, over }

({MarksFit fit, int delta}) marksFit(int total, int target) {
  if (total == target) return (fit: MarksFit.adds, delta: 0);
  return total > target ? (fit: MarksFit.over, delta: total - target) : (fit: MarksFit.under, delta: target - total);
}

/// Width of each difficulty segment as a fraction of the bar (easy, medium, hard): the bar is
/// the larger of the target and the total, so an over-full paper still fits.
(double, double, double) splitFractions(DifficultySplit split, int total, int target) {
  final whole = total > target ? total : target;
  if (whole <= 0) return (0, 0, 0);
  double f(int v) => (v > target ? target : v) / whole;
  return (f(split.easy), f(split.medium), f(split.hard));
}

// ---- Printing ----

/// "a", "b", … "z", then "aa".
String optionLetter(int i) => i < 26 ? String.fromCharCode(97 + i) : '${optionLetter(i ~/ 26 - 1)}${optionLetter(i % 26)}';

/// A question's options and answers as printed in one set.
class PrintedOptions {
  const PrintedOptions({required this.options, this.answerIndex, this.answerIndices = const []});

  final List<String> options;
  final int? answerIndex;
  final List<int> answerIndices;

  bool isKey(int i) => i == answerIndex || answerIndices.contains(i);
}

/// Set A prints the options as authored. Set B rotates every option list by one (the second
/// option comes first, the first goes last) and the answer key follows.
PrintedOptions printedOptions(QuestionSummary q, {required bool setB}) {
  final n = q.options.length;
  if (!setB || n < 2) return PrintedOptions(options: q.options, answerIndex: q.answerIndex, answerIndices: q.answerIndices);
  int shift(int i) => (i + n - 1) % n;
  return PrintedOptions(
    options: [...q.options.sublist(1), q.options.first],
    answerIndex: q.answerIndex == null ? null : shift(q.answerIndex!),
    answerIndices: [for (final i in q.answerIndices) shift(i)]..sort(),
  );
}

/// The answer line for the key: "(b) Ammeter", "(a) ampere, (c) kelvin", "6 V", the written
/// answer, "(1) ampere · (2) ohm", "A–iii, B–iv", "C, A, D, B", or a group's parts in turn.
String answerText(QuestionSummary q, {required bool setB}) {
  switch (q.type) {
    case GroupItemType.group:
      if (q.children.isEmpty) return '–';
      return [for (final (i, c) in q.children.indexed) '(${partLetter(i)}) ${answerText(c, setB: setB)}'].join('; ');
    case QuestionType.fillBlank:
      return blanksKey(q);
    case QuestionType.match:
      return matchKey(q);
    case QuestionType.ordering:
      return orderingKey(q);
    case QuestionType.mcq:
    case QuestionType.msq:
      final p = printedOptions(q, setB: setB);
      final keys = [
        for (var i = 0; i < p.options.length; i++)
          if (p.isKey(i)) i,
      ];
      if (keys.isEmpty) return '–';
      if (keys.length == 1) return '(${optionLetter(keys.first)}) ${p.options[keys.first]}';
      return keys.map((i) => '(${optionLetter(i)}) ${p.options[i]}').join(', ');
    case QuestionType.nat:
      return (q.answer ?? '').trim().isEmpty ? '–' : q.answer!.trim();
    case QuestionType.subjective:
      final ideal = (q.idealAnswer ?? '').trim();
      if (ideal.isNotEmpty) return ideal;
      return q.criteria.isEmpty ? '–' : q.criteria.join('; ');
  }
}

/// Default instructions when the paper has none of its own.
const defaultInstructions = ['All questions are compulsory.', 'Marks for each question are shown on the right.']; // i18n-ignore

List<String> instructionLines(String instructions) {
  final lines = [
    for (final l in instructions.split('\n'))
      if (l.trim().isNotEmpty) l.trim(),
  ];
  return lines.isEmpty ? defaultInstructions : lines;
}

/// "Unit test · Set B.pdf", with characters file systems refuse replaced. A file name, so English.
String pdfFileName(PaperSummary paper, {required bool setB}) {
  final base = paper.title.trim().isEmpty ? 'Question paper' : paper.title.trim(); // i18n-ignore
  final set = paper.hasSetB ? ' · Set ${setB ? 'B' : 'A'}' : ''; // i18n-ignore
  return '${base.replaceAll(RegExp(r'[\\/:*?"<>|]'), '-')}$set.pdf';
}
