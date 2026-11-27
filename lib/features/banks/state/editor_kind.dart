import 'package:tarklo/api/api.dart';

/// Every editor the Add question menu opens: the seven types, a question group, and the
/// ready-made formats (which are MCQ or written questions with a preset).
enum EditorKind {
  mcq('Multiple choice', QuestionType.mcq),
  msq('Pick all that apply', QuestionType.msq),
  nat('Numerical answer', QuestionType.nat),
  subjective('Written answer', QuestionType.subjective),
  fillBlank('Fill in the blanks', QuestionType.fillBlank),
  match('Match the following', QuestionType.match),
  ordering('Put in order', QuestionType.ordering),
  group('Question group', null),
  trueFalse('True or false', QuestionType.mcq, Preset.trueFalse),
  assertionReason('Assertion and reason', QuestionType.mcq, Preset.assertionReason),
  essay('Essay or long answer', QuestionType.subjective, Preset.essay);

  const EditorKind(this.title, this.questionType, [this.preset = Preset.none]);

  /// "Fill in the blanks"; the drawer reads "New · Fill in the blanks".
  final String title;

  /// The type it saves as; null for a group.
  final QuestionType? questionType;
  final Preset preset;

  bool get isPreset => preset != Preset.none;

  /// The plain editor for each answerable type (no presets, no group), in menu order.
  static const List<EditorKind> types = [mcq, msq, nat, subjective, fillBlank, match, ordering];

  /// The ready-made formats.
  static const List<EditorKind> presets = [trueFalse, assertionReason, essay];

  /// Marks a new question of this kind starts with.
  int get defaultPoints => switch (this) {
    mcq || trueFalse || assertionReason => 1,
    subjective || match || ordering => 3,
    essay => 5,
    _ => 2,
  };

  /// The editor for a type without a preset.
  static EditorKind forType(QuestionType type) => switch (type) {
    QuestionType.mcq => mcq,
    QuestionType.msq => msq,
    QuestionType.nat => nat,
    QuestionType.subjective => subjective,
    QuestionType.fillBlank => fillBlank,
    QuestionType.match => match,
    QuestionType.ordering => ordering,
  };

  /// The editor for a tab's type, including Groups.
  static EditorKind forItem(ItemType type) => switch (type) {
    final QuestionType t => forType(t),
    GroupItemType.group => group,
  };

  /// The editor an existing question opens in: its preset's form when it has one.
  static EditorKind of(QuestionSummary q) {
    if (q.isGroup) return group;
    return switch ((q.type, q.preset)) {
      (QuestionType.mcq, Preset.trueFalse) => trueFalse,
      (QuestionType.mcq, Preset.assertionReason) => assertionReason,
      (QuestionType.subjective, Preset.essay) => essay,
      (final ItemType t, _) => forItem(t),
    };
  }
}

/// The four standard assertion and reason options, in their usual order.
const assertionReasonOptions = ['A and R are true, R explains A', 'A and R are true, R does not explain A', 'A is true, R is false', 'A is false, R is true'];

const assertionPrefix = 'Assertion (A): ';
const reasonPrefix = 'Reason (R): ';

/// "Assertion (A): …\nReason (R): …".
String assertionReasonText(String assertion, String reason) => '$assertionPrefix${assertion.trim()}\n$reasonPrefix${reason.trim()}';

/// Splits an assertion and reason question back into its two statements.
({String assertion, String reason}) splitAssertionReason(String text) {
  final lines = text.split('\n');
  final a = lines.isEmpty ? '' : lines.first;
  final r = lines.length < 2 ? '' : lines.sublist(1).join('\n');
  String strip(String s, String prefix) => s.startsWith(prefix) ? s.substring(prefix.length) : s;
  return (assertion: strip(a, assertionPrefix).trim(), reason: strip(r, reasonPrefix).trim());
}
