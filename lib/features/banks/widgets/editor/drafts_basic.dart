// The forms for MCQ and MSQ, numerical and written answers, and the ready-made formats built on
// them: true or false and assertion and reason (MCQs), and essay (a written answer with a word range).

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../../ui/ui.dart';
import '../../state/editor_kind.dart';
import '../editor_sections.dart';
import 'type_draft.dart';

const _gap = SizedBox(height: 18);

TkTextField _questionField(TextEditingController c, FormScope s, {String label = 'Question', required String hint, int minLines = 3}) =>
    TkTextField(label: label, controller: c, autofocus: !s.editing, minLines: minLines, maxLines: 8, hint: hint, error: s.error('text'), onChanged: (_) => s.clear('text'));

/// MCQ (one right option) or MSQ (any number).
class ChoiceDraft extends TypeDraft {
  ChoiceDraft({required this.multi}) {
    for (var i = 0; i < 4; i++) {
      options.add(OptionRow(correct: !multi && i == 0));
    }
    _all.addAll(options);
  }

  final bool multi;
  final text = TextEditingController();
  final List<OptionRow> options = [];
  final Set<OptionRow> _all = {};

  @override
  void fill(BankQuestion q) {
    text.text = q.text;
    final (opts, right) = switch (q) {
      final McqQuestion m => (m.options, {m.answerIndex}),
      final MsqQuestion m => (m.options, m.answerIndices.toSet()),
      _ => (const <String>[], const <int>{}),
    };
    options
      ..clear()
      ..addAll([for (var i = 0; i < opts.length; i++) OptionRow(text: opts[i], correct: right.contains(i))]);
    while (options.length < 2) {
      options.add(OptionRow());
    }
    _all.addAll(options);
  }

  @override
  List<Widget> fields(BuildContext context, FormScope s) => [
    _questionField(text, s, hint: multi ? 'Which of these does resistance depend on? Pick all that apply.' : 'Which instrument measures current in a circuit?'),
    _gap,
    OptionsEditor(
      rows: options,
      multi: multi,
      error: s.error('options'),
      shake: s.errors.containsKey('options') ? s.shake : null,
      onChanged: () {
        _all.addAll(options);
        s.clear('options');
        s.changed();
      },
    ),
  ];

  List<OptionRow> get _filled => [
    for (final r in options)
      if (r.controller.text.trim().isNotEmpty) r,
  ];

  @override
  Map<String, String> validate() {
    final e = <String, String>{};
    if (text.text.trim().isEmpty) e['text'] = 'Write the question.';
    final filled = _filled;
    final right = filled.where((r) => r.correct).length;
    if (filled.length < 2) {
      e['options'] = 'Add at least 2 options.';
    } else if (!multi && right != 1) {
      e['options'] = 'Pick the right answer.';
    } else if (multi && right == 0) {
      e['options'] = 'Tick at least one right answer.';
    }
    return e;
  }

  @override
  QuestionInput input(CommonFields c) {
    final filled = _filled;
    final opts = [for (final r in filled) r.controller.text.trim()];
    if (multi) {
      return MsqInput(
        question: text.text.trim(),
        points: c.points,
        difficulty: c.difficulty,
        tags: c.tags,
        working: c.working,
        groupId: c.groupId,
        options: opts,
        answerIndices: [
          for (var i = 0; i < filled.length; i++)
            if (filled[i].correct) i,
        ],
      );
    }
    return McqInput(
      question: text.text.trim(),
      points: c.points,
      difficulty: c.difficulty,
      tags: c.tags,
      working: c.working,
      groupId: c.groupId,
      options: opts,
      answerIndex: filled.indexWhere((r) => r.correct),
    );
  }

  @override
  void dispose() {
    text.dispose();
    for (final r in _all) {
      r.controller.dispose();
    }
  }
}

/// True or false: a statement and which it is. Saved as an MCQ with the options True and False.
class TrueFalseDraft extends TypeDraft {
  final text = TextEditingController();
  bool isTrue = true;

  @override
  void fill(BankQuestion q) {
    text.text = q.text;
    if (q is McqQuestion) {
      final picked = q.answerIndex >= 0 && q.answerIndex < q.options.length ? q.options[q.answerIndex].trim().toLowerCase() : 'true';
      isTrue = picked != 'false';
    }
  }

  @override
  List<Widget> fields(BuildContext context, FormScope s) => [
    _questionField(text, s, label: 'Statement', hint: 'Light travels faster in glass than in air.', minLines: 2),
    _gap,
    const FieldLabel('The statement is'),
    Align(
      alignment: Alignment.centerLeft,
      child: Segments<bool>(
        values: const [true, false],
        selected: isTrue,
        label: (v) => v ? 'True' : 'False',
        onChanged: (v) {
          isTrue = v;
          s.changed();
        },
      ),
    ),
    const HelpLine('Saved as an MCQ with two options, so it prints and marks like one.'),
  ];

  @override
  Map<String, String> validate() => {if (text.text.trim().isEmpty) 'text': 'Write the statement.'};

  @override
  QuestionInput input(CommonFields c) => McqInput(
    question: text.text.trim(),
    points: c.points,
    difficulty: c.difficulty,
    tags: c.tags,
    working: c.working,
    groupId: c.groupId,
    preset: Preset.trueFalse,
    options: const ['True', 'False'],
    answerIndex: isTrue ? 0 : 1,
  );

  @override
  void dispose() => text.dispose();
}

/// Assertion and reason: the two statements and which of the four standard options is right.
class AssertionDraft extends TypeDraft {
  final assertion = TextEditingController();
  final reason = TextEditingController();
  int answer = 0;

  @override
  void fill(BankQuestion q) {
    final parts = splitAssertionReason(q.text);
    assertion.text = parts.assertion;
    reason.text = parts.reason;
    if (q is McqQuestion) answer = q.answerIndex.clamp(0, assertionReasonOptions.length - 1);
  }

  @override
  List<Widget> fields(BuildContext context, FormScope s) {
    final tk = context.tk;
    return [
      TkTextField(
        label: 'Assertion (A)',
        controller: assertion,
        autofocus: !s.editing,
        maxLines: 3,
        minLines: 1,
        hint: 'Copper is used for household wiring.',
        error: s.error('assertion'),
        onChanged: (_) => s.clear('assertion'),
      ),
      const SizedBox(height: 14),
      TkTextField(
        label: 'Reason (R)',
        controller: reason,
        maxLines: 3,
        minLines: 1,
        hint: 'Copper has a low resistivity.',
        error: s.error('reason'),
        onChanged: (_) => s.clear('reason'),
      ),
      _gap,
      const FieldLabel('Correct option'),
      for (var k = 0; k < assertionReasonOptions.length; k++)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Semantics(
            inMutuallyExclusiveGroup: true,
            checked: answer == k,
            child: TkPressable(
              onTap: () {
                answer = k;
                s.changed();
              },
              semanticLabel: assertionReasonOptions[k],
              pressScale: .99,
              focusRadius: 12,
              builder: (context, st) => AnimatedContainer(
                duration: TkMotion.of(context, TkMotion.hover),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
                decoration: BoxDecoration(
                  color: answer == k ? tk.mintSoft : (st.hovered ? tk.paperSunk : tk.paperRaised),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: answer == k ? tk.mintInk : tk.rule),
                ),
                child: Row(
                  children: [
                    Icon(answer == k ? LucideIcons.circleCheck : LucideIcons.circle, size: 18, color: answer == k ? tk.mintInk : tk.inkMuted),
                    const SizedBox(width: 10),
                    Text('(${String.fromCharCode(97 + k)})', style: TkType.mono(fontSize: 13, color: tk.inkMuted)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(assertionReasonOptions[k], style: TkType.sans(fontSize: 14, color: tk.ink)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      const HelpLine('The four standard options are filled in for you. It stays editable in this form.', top: 2),
    ];
  }

  @override
  Map<String, String> validate() => {if (assertion.text.trim().isEmpty) 'assertion': 'Write the assertion.', if (reason.text.trim().isEmpty) 'reason': 'Write the reason.'};

  @override
  QuestionInput input(CommonFields c) => McqInput(
    question: assertionReasonText(assertion.text, reason.text),
    points: c.points,
    difficulty: c.difficulty,
    tags: c.tags,
    working: c.working,
    groupId: c.groupId,
    preset: Preset.assertionReason,
    options: assertionReasonOptions,
    answerIndex: answer,
  );

  @override
  void dispose() {
    assertion.dispose();
    reason.dispose();
  }
}

/// A numerical answer with a tolerance either side.
class NatDraft extends TypeDraft {
  final text = TextEditingController();
  final answer = TextEditingController();
  final tolerance = TextEditingController();

  @override
  void fill(BankQuestion q) {
    text.text = q.text;
    if (q is NatQuestion) {
      answer.text = q.answer;
      tolerance.text = q.tolerance == 0 ? '' : _num(q.tolerance);
    }
  }

  static String _num(double v) => v == v.roundToDouble() ? v.toInt().toString() : v.toString();

  @override
  List<Widget> fields(BuildContext context, FormScope s) => [
    _questionField(text, s, hint: 'A wire of resistance 12 Ω carries 0.5 A. Find the potential difference across it.'),
    _gap,
    LayoutBuilder(
      builder: (context, c) {
        final a = TkTextField(label: 'Answer', controller: answer, mono: true, hint: '6 V', error: s.error('answer'), onChanged: (_) => s.clear('answer'));
        final t = TkTextField(
          label: 'Tolerance',
          controller: tolerance,
          mono: true,
          hint: '0',
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          error: s.error('tolerance'),
          help: '± allowed either side',
          onChanged: (_) => s.clear('tolerance'),
        );
        if (c.maxWidth < 360) return Column(children: [a, const SizedBox(height: 14), t]);
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 3, child: a),
            const SizedBox(width: 12),
            Expanded(flex: 2, child: t),
          ],
        );
      },
    ),
    const HelpLine('Students get the marks for any answer within the tolerance. Write the unit if it matters.', top: 8),
  ];

  double? get _tolerance {
    final raw = tolerance.text.trim();
    final v = raw.isEmpty ? 0.0 : double.tryParse(raw);
    return v == null || v < 0 ? null : v;
  }

  @override
  Map<String, String> validate() => {
    if (text.text.trim().isEmpty) 'text': 'Write the question.',
    if (answer.text.trim().isEmpty) 'answer': 'Give the answer.',
    if (_tolerance == null) 'tolerance': 'Use a number, 0 or more.',
  };

  @override
  QuestionInput input(CommonFields c) => NatInput(
    question: text.text.trim(),
    points: c.points,
    difficulty: c.difficulty,
    tags: c.tags,
    working: c.working,
    groupId: c.groupId,
    answer: answer.text.trim(),
    tolerance: _tolerance ?? 0,
  );

  @override
  void dispose() {
    text.dispose();
    answer.dispose();
    tolerance.dispose();
  }
}

/// A written answer: the ideal answer and marking points. As an essay it also has the
/// expected length in words.
class WrittenDraft extends TypeDraft {
  WrittenDraft({required this.essay}) {
    points.add(PointRow());
    _all.addAll(points);
    if (essay) {
      minWords.text = '150';
      maxWords.text = '250';
    }
  }

  final bool essay;
  final text = TextEditingController();
  final ideal = TextEditingController();
  final minWords = TextEditingController();
  final maxWords = TextEditingController();
  final List<PointRow> points = [];
  final Set<PointRow> _all = {};
  GradingCriteria _kept = const GradingCriteria();

  @override
  void fill(BankQuestion q) {
    text.text = q.text;
    if (q is! SubjectiveQuestion) return;
    ideal.text = q.idealAnswer;
    _kept = q.gradingCriteria;
    points
      ..clear()
      ..addAll([for (final p in q.gradingCriteria.rubricItems) PointRow(text: p.description, marks: p.points)]);
    _all.addAll(points);
    final w = q.expectedWords;
    if (w != null && w.max > 0) {
      minWords.text = '${w.min}';
      maxWords.text = '${w.max}';
    }
  }

  @override
  List<Widget> fields(BuildContext context, FormScope s) => [
    _questionField(text, s, hint: essay ? 'Explain how a fuse protects a household circuit.' : "State Ohm's law and describe an experiment to verify it."),
    if (essay) ...[
      _gap,
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: TkTextField(
              label: 'Fewest words',
              controller: minWords,
              mono: true,
              keyboardType: TextInputType.number,
              error: s.error('minWords'),
              onChanged: (_) => s.clear('minWords'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TkTextField(
              label: 'Most words',
              controller: maxWords,
              mono: true,
              keyboardType: TextInputType.number,
              error: s.error('maxWords'),
              onChanged: (_) => s.clear('maxWords'),
            ),
          ),
        ],
      ),
      const HelpLine('The paper leaves about one line per 12 words.'),
    ],
    _gap,
    TkTextField(
      label: essay ? 'What a strong answer covers' : 'Ideal answer',
      controller: ideal,
      minLines: 3,
      maxLines: 10,
      hint: essay
          ? 'A fuse melts when the current is too high, breaking the circuit before wires overheat…'
          : 'The current through a conductor is proportional to the potential difference across it…',
      error: s.error('ideal'),
      onChanged: (_) => s.clear('ideal'),
    ),
    _gap,
    MarkingPointsEditor(
      rows: points,
      totalMarks: s.points,
      onChanged: () {
        _all.addAll(points);
        s.changed();
      },
    ),
  ];

  @override
  Map<String, String> validate() {
    final e = <String, String>{};
    if (text.text.trim().isEmpty) e['text'] = 'Write the question.';
    if (ideal.text.trim().isEmpty) e['ideal'] = essay ? 'Say what a strong answer covers.' : 'Write the ideal answer.';
    if (essay) {
      final lo = int.tryParse(minWords.text.trim());
      final hi = int.tryParse(maxWords.text.trim());
      if (lo == null || lo < 1) e['minWords'] = 'Use a whole number.';
      if (hi == null || hi < 1) {
        e['maxWords'] = 'Use a whole number.';
      } else if (lo != null && hi < lo) {
        e['maxWords'] = 'At least the fewest.';
      }
    }
    return e;
  }

  @override
  QuestionInput input(CommonFields c) => SubjectiveInput(
    question: text.text.trim(),
    points: c.points,
    difficulty: c.difficulty,
    tags: c.tags,
    working: c.working,
    groupId: c.groupId,
    preset: essay ? Preset.essay : null,
    idealAnswer: ideal.text.trim(),
    gradingCriteria: GradingCriteria(
      keywords: _kept.keywords,
      minWordCount: _kept.minWordCount,
      rubricItems: [
        for (final r in points)
          if (r.controller.text.trim().isNotEmpty) RubricItem(description: r.controller.text.trim(), points: r.marks),
      ],
    ),
    expectedWords: essay ? WordRange(min: int.parse(minWords.text.trim()), max: int.parse(maxWords.text.trim())) : null,
  );

  @override
  void dispose() {
    for (final c in [text, ideal, minWords, maxWords]) {
      c.dispose();
    }
    for (final r in _all) {
      r.controller.dispose();
    }
  }
}
