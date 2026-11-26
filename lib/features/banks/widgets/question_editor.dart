import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../ui/ui.dart';
import '../data/question_editor_api.dart';
import '../state/bank_logic.dart';
import 'bits.dart';
import 'editor_sections.dart';
import 'form_bits.dart';

/// What the editor drawer hands back after a save.
class EditorResult {
  const EditorResult({required this.summary, required this.created});

  final QuestionSummary summary;
  final bool created;
}

/// The editor drawer for one question type: the question, then options and the answer (MCQ,
/// MSQ), the answer and tolerance (numerical) or the ideal answer and marking points (written);
/// then marks, difficulty and tags. Editing loads the whole question first and keeps its variables.
class QuestionEditor extends StatefulWidget {
  const QuestionEditor({super.key, required this.type, required this.bankId, required this.bankName, required this.api, this.existing});

  final QuestionType type;
  final int bankId;
  final String bankName;
  final QuestionEditorApi api;

  /// The question being edited; null for a new one.
  final QuestionSummary? existing;

  @override
  State<QuestionEditor> createState() => _QuestionEditorState();
}

class _QuestionEditorState extends State<QuestionEditor> {
  final _text = TextEditingController();
  final _answer = TextEditingController();
  final _tolerance = TextEditingController();
  final _ideal = TextEditingController();
  final List<OptionRow> _options = [];
  final List<PointRow> _points = [];
  final Set<Object> _seenRows = {};

  QuestionDraft? _loaded;
  bool _loading = false;
  String? _loadError;

  late int _marks = switch (widget.type) {
    QuestionType.mcq => 1,
    QuestionType.subjective => 3,
    _ => 2,
  };
  Difficulty _difficulty = Difficulty.medium;
  List<String> _tags = [];

  Map<String, String> _errors = {};
  int _shake = 0;
  String? _serverError;
  bool _saving = false;

  QuestionType get _type => widget.type;
  bool get _editing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    if (_editing) {
      _load();
    } else {
      if (_type == QuestionType.mcq || _type == QuestionType.msq) {
        for (var i = 0; i < 4; i++) {
          _options.add(OptionRow(correct: _type == QuestionType.mcq && i == 0));
        }
      }
      if (_type == QuestionType.subjective) _points.add(PointRow());
    }
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      final d = await widget.api.getQuestion(widget.existing!.ref);
      if (!mounted) return;
      _fill(d);
      setState(() {
        _loaded = d;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadError = "Couldn't load the question. Check your connection and try again.";
      });
    }
  }

  void _fill(QuestionDraft d) {
    _text.text = d.text;
    _marks = d.points < 1 ? 1 : d.points;
    _difficulty = d.difficulty == Difficulty.none ? Difficulty.medium : d.difficulty;
    _tags = [...d.tags];
    _options.clear();
    for (var i = 0; i < d.options.length; i++) {
      _options.add(OptionRow(text: d.options[i], correct: _type == QuestionType.msq ? d.answerIndices.contains(i) : d.answerIndex == i));
    }
    while ((_type == QuestionType.mcq || _type == QuestionType.msq) && _options.length < 2) {
      _options.add(OptionRow());
    }
    _answer.text = d.answer;
    _tolerance.text = d.tolerance == 0 ? '' : _num(d.tolerance);
    _ideal.text = d.idealAnswer;
    _points
      ..clear()
      ..addAll([for (final p in d.markingPoints) PointRow(text: p.description, marks: p.points)]);
  }

  static String _num(double v) => v == v.roundToDouble() ? v.toInt().toString() : v.toString();

  @override
  void dispose() {
    for (final c in [_text, _answer, _tolerance, _ideal]) {
      c.dispose();
    }
    for (final r in _seenRows) {
      if (r is OptionRow) r.controller.dispose();
      if (r is PointRow) r.controller.dispose();
    }
    super.dispose();
  }

  void _clear(String key) {
    if (_errors.containsKey(key)) setState(() => _errors = {..._errors}..remove(key));
  }

  /// Checks the form and builds the question, or shows what is missing.
  QuestionDraft? _build() {
    final errors = <String, String>{};
    final text = _text.text.trim();
    if (text.isEmpty) errors['text'] = 'Write the question.';
    final filled = [
      for (final r in _options)
        if (r.controller.text.trim().isNotEmpty) r,
    ];
    if (_type == QuestionType.mcq || _type == QuestionType.msq) {
      final right = filled.where((r) => r.correct).length;
      if (filled.length < 2) {
        errors['options'] = 'Add at least 2 options.';
      } else if (_type == QuestionType.mcq && right != 1) {
        errors['options'] = 'Pick the right answer.';
      } else if (_type == QuestionType.msq && right == 0) {
        errors['options'] = 'Tick at least one right answer.';
      }
    }
    var tolerance = 0.0;
    if (_type == QuestionType.nat) {
      if (_answer.text.trim().isEmpty) errors['answer'] = 'Give the answer.';
      final raw = _tolerance.text.trim();
      final parsed = raw.isEmpty ? 0.0 : double.tryParse(raw);
      if (parsed == null || parsed < 0) {
        errors['tolerance'] = 'Use a number, 0 or more.';
      } else {
        tolerance = parsed;
      }
    }
    if (_type == QuestionType.subjective && _ideal.text.trim().isEmpty) errors['ideal'] = 'Write the ideal answer.';
    if (errors.isNotEmpty) {
      setState(() {
        _errors = errors;
        _shake++;
      });
      return null;
    }
    final base = _loaded ?? QuestionDraft(type: _type, bankId: widget.bankId);
    return base.copyWith(
      text: text,
      points: _marks,
      difficulty: _difficulty,
      tags: _tags,
      options: [for (final r in filled) r.controller.text.trim()],
      answerIndex: filled.indexWhere((r) => r.correct).clamp(0, filled.isEmpty ? 0 : filled.length - 1),
      answerIndices: [
        for (var i = 0; i < filled.length; i++)
          if (filled[i].correct) i,
      ],
      answer: _answer.text.trim(),
      tolerance: tolerance,
      idealAnswer: _ideal.text.trim(),
      markingPoints: [
        for (final r in _points)
          if (r.controller.text.trim().isNotEmpty) MarkingPoint(description: r.controller.text.trim(), points: r.marks),
      ],
    );
  }

  Future<void> _save() async {
    if (_saving) return;
    final draft = _build();
    if (draft == null) return;
    setState(() {
      _saving = true;
      _serverError = null;
    });
    try {
      final saved = _editing ? await widget.api.updateQuestion(draft) : await widget.api.createQuestion(widget.bankId, draft);
      final summary = (saved.bankId == null ? saved.copyWith(bankId: widget.bankId) : saved).toSummary(bankName: widget.bankName);
      if (!mounted) return;
      Navigator.of(context).pop(EditorResult(summary: summary, created: !_editing));
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _serverError = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _serverError = "Couldn't save the question. Check your connection and try again.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    _seenRows
      ..addAll(_options)
      ..addAll(_points);
    final title = '${_editing ? 'Edit' : 'New'} · ${typeLongLabel(_type)}';
    final subtitle = '${widget.bankName} · ${_editing ? tkMarksLabel(widget.existing!.points) : 'not saved yet'}';
    final Widget body;
    if (_loading) {
      body = const TkLoading(label: 'Loading the question…');
    } else if (_loadError != null) {
      body = TkErrorState(message: _loadError!, onRetry: _load);
    } else {
      body = _form(context);
    }
    return TkDrawerScaffold(
      leading: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(color: tk.cobaltSoft, shape: BoxShape.circle),
        child: Icon(TkQuestionTypes.icon(_type.wire), size: 22, color: tk.cobalt),
      ),
      title: title,
      subtitle: subtitle,
      body: body,
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InlineError(_serverError),
          if (_serverError != null) const SizedBox(height: 10),
          Row(
            children: [
              TkButton(label: 'Cancel', variant: TkButtonVariant.outline, onPressed: _saving ? null : () => Navigator.of(context).maybePop()),
              const SizedBox(width: 10),
              Expanded(
                child: TkButton(label: 'Save question', busy: _saving, busyLabel: 'Saving…', expand: true, onPressed: _loading || _loadError != null ? null : _save),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _form(BuildContext context) {
    final tk = context.tk;
    final variables = _loaded?.variables ?? const <QuestionVariable>[];
    const gap = SizedBox(height: 18);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TkTextField(
          label: 'Question',
          controller: _text,
          autofocus: !_editing,
          minLines: 3,
          maxLines: 8,
          hint: switch (_type) {
            QuestionType.mcq => 'Which instrument measures current in a circuit?',
            QuestionType.msq => 'Which of these does resistance depend on? Pick all that apply.',
            QuestionType.nat => 'A wire of resistance 12 Ω carries 0.5 A. Find the potential difference across it.',
            QuestionType.subjective => "State Ohm's law and describe an experiment to verify it.",
          },
          error: _errors['text'],
          onChanged: (_) => _clear('text'),
        ),
        if (variables.isNotEmpty) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('Variables', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
              for (final v in variables) VariableChip(v.value.isEmpty ? v.name : '${v.name} = ${v.value}', fontSize: 13),
            ],
          ),
          const SizedBox(height: 4),
          Text('Zuro changes these between variants. Keep their names in braces as they are.', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
        ],
        gap,
        ..._typeFields(context),
        gap,
        LayoutBuilder(
          builder: (context, c) {
            final marks = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Marks',
                  style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
                ),
                const SizedBox(height: 6),
                IntStepper(value: _marks, min: 1, max: 100, label: 'marks', onChanged: (v) => setState(() => _marks = v)),
              ],
            );
            final difficulty = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Difficulty',
                  style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
                ),
                const SizedBox(height: 6),
                TkTabs<Difficulty>(
                  dense: true,
                  selected: _difficulty,
                  onChanged: (d) => setState(() => _difficulty = d),
                  tabs: [
                    for (final d in [Difficulty.easy, Difficulty.medium, Difficulty.hard]) TkTab(value: d, label: d.label),
                  ],
                ),
              ],
            );
            return Wrap(spacing: 28, runSpacing: 16, children: [marks, difficulty]);
          },
        ),
        gap,
        TagInput(tags: _tags, max: 8, help: 'Tags help you and Zuro find questions later.', onChanged: (t) => setState(() => _tags = t)),
      ],
    );
  }

  List<Widget> _typeFields(BuildContext context) {
    switch (_type) {
      case QuestionType.mcq:
      case QuestionType.msq:
        return [
          OptionsEditor(
            rows: _options,
            multi: _type == QuestionType.msq,
            error: _errors['options'],
            shake: _errors.containsKey('options') ? _shake : null,
            onChanged: () => setState(() => _errors = {..._errors}..remove('options')),
          ),
        ];
      case QuestionType.nat:
        return [
          LayoutBuilder(
            builder: (context, c) {
              final answer = TkTextField(label: 'Answer', controller: _answer, mono: true, hint: '6 V', error: _errors['answer'], onChanged: (_) => _clear('answer'));
              final tolerance = TkTextField(
                label: 'Tolerance',
                controller: _tolerance,
                mono: true,
                hint: '0',
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                error: _errors['tolerance'],
                help: '± allowed either side',
                onChanged: (_) => _clear('tolerance'),
              );
              if (c.maxWidth < 360) return Column(children: [answer, const SizedBox(height: 14), tolerance]);
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: answer),
                  const SizedBox(width: 12),
                  Expanded(flex: 2, child: tolerance),
                ],
              );
            },
          ),
          const SizedBox(height: 8),
          Text('Students get the marks for any answer within the tolerance. Write the unit if it matters.', style: TkType.sans(fontSize: 12, color: context.tk.inkMuted)),
        ];
      case QuestionType.subjective:
        return [
          TkTextField(
            label: 'Ideal answer',
            controller: _ideal,
            minLines: 3,
            maxLines: 10,
            hint: 'The current through a conductor is proportional to the potential difference across it…',
            error: _errors['ideal'],
            onChanged: (_) => _clear('ideal'),
          ),
          const SizedBox(height: 18),
          MarkingPointsEditor(rows: _points, totalMarks: _marks, onChanged: () => setState(() {})),
        ];
    }
  }
}
