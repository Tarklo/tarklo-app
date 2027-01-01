import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';

import 'choice_answer.dart';
import 'fill_blank_answer.dart';
import 'match_answer.dart';
import 'numerical_answer.dart';
import 'ordering_answer.dart';
import 'written_answer.dart';

/// The answer box for any question type. Used by the attempt and by the question with Doodle.
///
/// [onChanged] gets the response without working photos (the caller keeps those). Fill in the
/// blanks draws the question text itself, so callers skip the text for that type
/// ([drawsQuestionText]).
class AnswerInputView extends StatelessWidget {
  const AnswerInputView({super.key, required this.question, required this.response, required this.onChanged, this.readOnly = false, this.compact = false, this.onSubmitted});

  final StudentQuestion question;
  final Json? response;
  final ValueChanged<Json> onChanged;
  final bool readOnly;

  /// Group parts: options in a row, a shorter written box.
  final bool compact;

  /// Enter in a one-line answer (the Doodle page's Check).
  final VoidCallback? onSubmitted;

  /// True for types whose answer box carries the question text (fill in the blanks).
  static bool drawsQuestionText(StudentQuestion q) => q.type == QuestionType.fillBlank;

  @override
  Widget build(BuildContext context) {
    final q = question;
    final key = ValueKey('answer-${q.id}');
    return switch (q.type) {
      QuestionType.mcq || QuestionType.msq => ChoiceAnswer(
        key: key,
        question: q,
        response: response,
        onChanged: onChanged,
        readOnly: readOnly,
        row: q.preset == Preset.trueFalse || (compact && q.options.every((o) => o.text.length <= 24)),
      ),
      QuestionType.nat => NumericalAnswer(key: key, question: q, response: response, onChanged: onChanged, readOnly: readOnly, onSubmitted: onSubmitted),
      QuestionType.subjective => WrittenAnswer(key: key, question: q, response: response, onChanged: onChanged, readOnly: readOnly, compact: compact),
      QuestionType.fillBlank => FillBlankAnswer(key: key, question: q, response: response, onChanged: onChanged, readOnly: readOnly, fontSize: compact ? 17 : 19),
      QuestionType.match => MatchAnswer(key: key, question: q, response: response, onChanged: onChanged, readOnly: readOnly),
      QuestionType.ordering => OrderingAnswer(key: key, question: q, response: response, onChanged: onChanged, readOnly: readOnly),
    };
  }
}
