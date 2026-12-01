// How a piece of work is laid out for the student: one step per question, a group's parts sharing
// one step, then review and done. Steps live in the URL (?step=q3, review, done).

import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../answers/answer_logic.dart';

/// One step of the attempt: a single question, or a group's stimulus with its parts.
class WorkItem {
  const WorkItem({required this.number, required this.parts});

  /// 1-based, as in "Q3".
  final int number;

  /// One question, or every part of a group in order.
  final List<StudentQuestion> parts;

  StudentQuestion get first => parts.first;

  bool get isGroup => parts.length > 1 || first.inGroup;

  int get points => parts.fold(0, (sum, q) => sum + q.points);

  String get stimulus => first.stimulus;

  String get groupTitle => first.groupTitle;

  /// "Multiple choice", "Question group"…
  String get typeLabel => isGroup ? t.student.work.types.group : typeLabelOf(first);

  bool answered(Map<int, Json> responses) => parts.every((q) => isAnswered(q, responses[q.id]));

  bool flagged(Set<int> flags) => parts.any((q) => flags.contains(q.id));

  bool contains(int questionId) => parts.any((q) => q.id == questionId);
}

/// The type as a student reads it, taking presets into account.
String typeLabelOf(StudentQuestion q) {
  final l = t.student.work.types;
  if (q.preset == Preset.trueFalse) return l.trueFalse;
  if (q.preset == Preset.assertionReason) return l.assertionReason;
  if (q.preset == Preset.essay) return l.essay;
  return switch (q.type) {
    QuestionType.mcq => l.mcq,
    QuestionType.msq => l.msq,
    QuestionType.nat => l.nat,
    QuestionType.subjective => l.subjective,
    QuestionType.fillBlank => l.fillBlank,
    QuestionType.match => l.match,
    QuestionType.ordering => l.ordering,
  };
}

/// Groups [questions] (in position order) into steps: consecutive parts of one group share a step.
List<WorkItem> buildItems(List<StudentQuestion> questions) {
  final sorted = [...questions]..sort((a, b) => a.position.compareTo(b.position));
  final items = <WorkItem>[];
  for (final q in sorted) {
    final last = items.isEmpty ? null : items.last;
    if (q.groupId != null && last != null && last.first.groupId == q.groupId) {
      items[items.length - 1] = WorkItem(number: last.number, parts: [...last.parts, q]);
    } else {
      items.add(WorkItem(number: items.length + 1, parts: [q]));
    }
  }
  return items;
}

/// The step index (0-based) holding [questionId], or -1.
int itemIndexOf(List<WorkItem> items, int questionId) => items.indexWhere((i) => i.contains(questionId));

sealed class WorkStep {
  const WorkStep();
}

class QuestionStep extends WorkStep {
  const QuestionStep(this.index);

  /// 0-based.
  final int index;

  @override
  bool operator ==(Object other) => other is QuestionStep && other.index == index;

  @override
  int get hashCode => index.hashCode;
}

class ReviewStep extends WorkStep {
  const ReviewStep();

  @override
  bool operator ==(Object other) => other is ReviewStep;

  @override
  int get hashCode => 1;
}

class DoneStep extends WorkStep {
  const DoneStep();

  @override
  bool operator ==(Object other) => other is DoneStep;

  @override
  int get hashCode => 2;
}

/// Reads `q3`, `review` or `done`. Anything else (or a number out of range) opens the first
/// unanswered question, or Q1.
WorkStep parseStep(String? step, List<WorkItem> items, Map<int, Json> responses) {
  if (step == 'review') return const ReviewStep();
  if (step == 'done') return const DoneStep();
  final m = RegExp(r'^q(\d+)$').firstMatch(step ?? '');
  final n = m == null ? null : int.tryParse(m.group(1)!);
  if (n != null && n >= 1 && n <= items.length) return QuestionStep(n - 1);
  final open = items.indexWhere((i) => !i.answered(responses));
  return QuestionStep(open < 0 ? 0 : open);
}

/// The URL value for [step].
String stepParam(WorkStep step) => switch (step) {
  QuestionStep(:final index) => 'q${index + 1}',
  ReviewStep() => 'review',
  DoneStep() => 'done',
};
