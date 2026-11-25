/// The format a question is stored and answered as.
///
/// Used by [VariationSpec.targetFormat] to ask for a variant that moves to a
/// different kind of question. See `PRODUCT.md` for why this is a deliberate,
/// non-default switch: changing format no longer gives two students an
/// equally easy paper.
enum QuestionFormat {
  mcq,
  msq,
  nat,
  subjective;

  String get wireValue => name;
}

/// What a teacher asked Tarklo to change when generating a variant of a
/// question.
///
/// These switches are independent and can be combined freely. They describe
/// *variants*: a question that still tests the same skill as the original.
/// A question that tests a different skill (a different outcome) is not a
/// variant — see "Related question" in `PRODUCT.md` — and is not modeled
/// here.
class VariationSpec {
  /// Change the numbers, names, and quantities inside the problem. The
  /// structure holds and the working changes with the values.
  final bool changeValues;

  /// Change the situation and the phrasing while the underlying problem
  /// stays put.
  final bool changeWording;

  /// Translate the question into another language. `null` means no
  /// translation. Holds an IETF language tag, e.g. `'hi'` for Hindi.
  final String? translateToLanguage;

  /// Move the question to a different format, e.g. MCQ to NAT. `null` means
  /// keep the original format.
  final QuestionFormat? targetFormat;

  const VariationSpec({
    this.changeValues = true,
    this.changeWording = true,
    this.translateToLanguage,
    this.targetFormat,
  });

  /// A spec that asks for nothing beyond the original question — useful as
  /// a base to build a request from with [copyWith].
  const VariationSpec.none() : changeValues = false, changeWording = false, translateToLanguage = null, targetFormat = null;

  VariationSpec copyWith({
    bool? changeValues,
    bool? changeWording,
    String? Function()? translateToLanguage,
    QuestionFormat? Function()? targetFormat,
  }) {
    return VariationSpec(
      changeValues: changeValues ?? this.changeValues,
      changeWording: changeWording ?? this.changeWording,
      translateToLanguage: translateToLanguage != null ? translateToLanguage() : this.translateToLanguage,
      targetFormat: targetFormat != null ? targetFormat() : this.targetFormat,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'changeValues': changeValues,
      'changeWording': changeWording,
      if (translateToLanguage != null) 'translateToLanguage': translateToLanguage,
      if (targetFormat != null) 'targetFormat': targetFormat!.wireValue,
    };
  }
}
