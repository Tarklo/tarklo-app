import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// Every editor the Add question menu opens: the seven types, a question group, and the
/// ready-made formats (which are MCQ or written questions with a preset).
enum EditorKind {
  mcq(QuestionType.mcq),
  msq(QuestionType.msq),
  nat(QuestionType.nat),
  subjective(QuestionType.subjective),
  fillBlank(QuestionType.fillBlank),
  match(QuestionType.match),
  ordering(QuestionType.ordering),
  group(null),
  trueFalse(QuestionType.mcq, Preset.trueFalse),
  assertionReason(QuestionType.mcq, Preset.assertionReason),
  essay(QuestionType.subjective, Preset.essay);

  const EditorKind(this.questionType, [this.preset = Preset.none]);

  /// "Fill in the blanks"; the drawer reads "New · Fill in the blanks".
  String get title => switch (this) {
    mcq => t.banks.types.long.mcq,
    msq => t.banks.types.long.msq,
    nat => t.banks.types.long.nat,
    subjective => t.banks.types.long.subjective,
    fillBlank => t.banks.types.long.fillBlank,
    match => t.banks.types.long.match,
    ordering => t.banks.types.long.ordering,
    group => t.banks.types.long.group,
    trueFalse => t.banks.types.kind.trueFalse,
    assertionReason => t.banks.types.kind.assertionReason,
    essay => t.banks.types.kind.essay,
  };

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

/// The four standard assertion and reason options, in their usual order and in the language
/// showing now (they are saved with the question).
List<String> get assertionReasonOptions => t.banks.editor.assertion.options;

/// "Assertion (A): " and "Reason (R): " in the language showing now.
String get assertionPrefix => '${t.banks.editor.assertion.assertion}: ';
String get reasonPrefix => '${t.banks.editor.assertion.reason}: ';

/// "Assertion (A): …\nReason (R): …".
String assertionReasonText(String assertion, String reason) => '$assertionPrefix${assertion.trim()}\n$reasonPrefix${reason.trim()}';

/// Splits an assertion and reason question back into its two statements. The lead-ins may have
/// been saved in any of the app's languages.
({String assertion, String reason}) splitAssertionReason(String text) {
  final lines = text.split('\n');
  final a = lines.isEmpty ? '' : lines.first;
  final r = lines.length < 2 ? '' : lines.sublist(1).join('\n');
  String strip(String s, Iterable<String> prefixes) {
    for (final prefix in prefixes) {
      if (s.startsWith(prefix)) return s.substring(prefix.length);
    }
    return s;
  }

  return (
    assertion: strip(a, [assertionPrefix, for (final l in AppLocale.values) '${l.strings.banks.editor.assertion.assertion}: ']).trim(),
    reason: strip(r, [reasonPrefix, for (final l in AppLocale.values) '${l.strings.banks.editor.assertion.reason}: ']).trim(),
  );
}

/// Whether a saved true or false option reads False, in any of the app's languages.
bool isFalseOption(String text) {
  final word = text.trim().toLowerCase();
  return AppLocale.values.any((l) => l.strings.banks.editor.trueFalse.falseLabel.toLowerCase() == word);
}
