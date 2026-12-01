import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../../ui/ui.dart';
import '../../state/bank_logic.dart';
import '../../state/editor_kind.dart';
import '../../state/question_inputs.dart';
import '../bits.dart';
import '../form_bits.dart';
import 'draft_blanks.dart';
import 'draft_match.dart';
import 'draft_ordering.dart';
import 'drafts_basic.dart';
import 'type_draft.dart';
import 'working_section.dart';

/// The icon in the editor's header and the Add question menu.
IconData editorIcon(EditorKind k) => switch (k) {
  EditorKind.mcq => LucideIcons.circleDot,
  EditorKind.msq => LucideIcons.squareCheck,
  EditorKind.nat => LucideIcons.hash,
  EditorKind.subjective => LucideIcons.alignLeft,
  EditorKind.fillBlank => LucideIcons.textCursorInput,
  EditorKind.match => LucideIcons.gitCompareArrows,
  EditorKind.ordering => LucideIcons.listOrdered,
  EditorKind.group => LucideIcons.layers,
  EditorKind.trueFalse => LucideIcons.toggleLeft,
  EditorKind.assertionReason => LucideIcons.scale,
  EditorKind.essay => LucideIcons.scrollText,
};

/// The form for each kind.
TypeDraft draftFor(EditorKind k) => switch (k) {
  EditorKind.mcq => ChoiceDraft(multi: false),
  EditorKind.msq => ChoiceDraft(multi: true),
  EditorKind.nat => NatDraft(),
  EditorKind.subjective => WrittenDraft(essay: false),
  EditorKind.fillBlank => FillBlankDraft(),
  EditorKind.match => MatchDraft(),
  EditorKind.ordering => OrderingDraft(),
  EditorKind.trueFalse => TrueFalseDraft(),
  EditorKind.assertionReason => AssertionDraft(),
  EditorKind.essay => WrittenDraft(essay: true),
  EditorKind.group => throw ArgumentError('A group has its own editor'),
};

/// What the editor drawer hands back after a save.
class EditorResult {
  const EditorResult({required this.summary, required this.created, this.convertToMcq = false});

  final QuestionSummary summary;
  final bool created;

  /// An ordering question asked to be made into an MCQ as well.
  final bool convertToMcq;
}

/// The editor drawer for one kind of question: the type's own fields, then marks, difficulty and
/// tags, then Student working. Editing loads the whole question first and keeps its variables.
/// With [groupId] a new question is saved as a part of that group.
class QuestionEditor extends StatefulWidget {
  const QuestionEditor({super.key, required this.kind, required this.bankId, required this.bankName, required this.api, this.existing, this.groupId, this.groupTitle});

  final EditorKind kind;
  final int bankId;
  final String bankName;
  final QuestionsApi api;

  /// The question being edited; null for a new one.
  final QuestionSummary? existing;

  /// The group a new part goes into.
  final int? groupId;
  final String? groupTitle;

  @override
  State<QuestionEditor> createState() => _QuestionEditorState();
}

class _QuestionEditorState extends State<QuestionEditor> {
  late final TypeDraft _draft = draftFor(widget.kind);

  BankQuestion? _loaded;
  bool _loading = false;
  bool _loadFailed = false;

  late int _marks = widget.kind.defaultPoints;
  Difficulty _difficulty = Difficulty.medium;
  List<String> _tags = [];
  WorkingPolicy _working = WorkingPolicy.none;

  Map<String, String> _errors = {};
  int _shake = 0;
  String? _serverError;
  bool _saving = false;

  bool get _editing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    if (_editing) _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _loadFailed = false;
    });
    try {
      final q = await widget.api.get(widget.existing!.ref);
      if (!mounted) return;
      _draft.fill(q);
      setState(() {
        _loaded = q;
        _marks = q.points < 1 ? 1 : q.points;
        _difficulty = q.difficulty == Difficulty.none ? Difficulty.medium : q.difficulty;
        _tags = [...q.tags];
        _working = q.working;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadFailed = true;
      });
    }
  }

  @override
  void dispose() {
    _draft.dispose();
    super.dispose();
  }

  FormScope get _scope => FormScope(
    errors: _errors,
    shake: _shake,
    editing: _editing,
    points: _marks,
    changed: () {
      if (mounted) setState(() {});
    },
    clear: (key) {
      if (_errors.containsKey(key)) setState(() => _errors = {..._errors}..remove(key));
    },
  );

  Future<void> _save() async {
    if (_saving) return;
    final errors = _draft.validate();
    if (errors.isNotEmpty) {
      setState(() {
        _errors = errors;
        _shake++;
      });
      return;
    }
    setState(() {
      _saving = true;
      _serverError = null;
    });
    final input = _draft.input(
      CommonFields(
        points: _marks,
        difficulty: _difficulty,
        tags: _tags,
        working: _working.asksForWorking ? _working.copyWith(methodMarks: _working.methodMarks.clamp(0, _marks)) : WorkingPolicy.none,
        groupId: _editing ? null : widget.groupId,
      ),
    );
    try {
      final saved = _editing ? await widget.api.update(widget.existing!.id, input) : await widget.api.create(widget.bankId, input);
      if (!mounted) return;
      final draft = _draft;
      Navigator.of(context).pop(
        EditorResult(
          summary: summaryOf(saved, bankName: widget.bankName),
          created: !_editing,
          convertToMcq: draft is OrderingDraft && draft.convert,
        ),
      );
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
        _serverError = t.banks.errors.saveQuestion;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.editor.shell;
    final title = _editing ? l.edit(kind: widget.kind.title) : l.create(kind: widget.kind.title);
    final where = widget.groupTitle == null
        ? widget.bankName
        : l.partOf(group: widget.groupTitle!.isEmpty ? context.t.banks.types.long.group : widget.groupTitle!, bank: widget.bankName);
    final subtitle = '$where · ${_editing ? marksLabel(widget.existing!.points) : context.t.banks.common.notSavedYet}';
    final Widget body;
    if (_loading) {
      body = TkLoading(label: l.loading);
    } else if (_loadFailed) {
      body = TkErrorState(message: context.t.banks.errors.loadQuestion, onRetry: _load);
    } else {
      body = _form(context);
    }
    return TkDrawerScaffold(
      leading: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(color: tk.cobaltSoft, shape: BoxShape.circle),
        child: Icon(editorIcon(widget.kind), size: 22, color: tk.cobalt),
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
              TkButton(label: context.t.banks.common.cancel, variant: TkButtonVariant.outline, onPressed: _saving ? null : () => Navigator.of(context).maybePop()),
              const SizedBox(width: 10),
              Expanded(
                child: TkButton(label: l.save, busy: _saving, busyLabel: context.t.banks.common.saving, expand: true, onPressed: _loading || _loadFailed ? null : _save),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _form(BuildContext context) {
    final tk = context.tk;
    final l = context.t.banks.editor.shell;
    final loaded = _loaded;
    final variables = loaded == null ? const <QuestionVariable>[] : variablesOf(loaded);
    const gap = SizedBox(height: 18);
    final label = TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ..._draft.fields(context, _scope),
        if (variables.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(l.variables, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
              for (final v in variables) VariableChip(v.value.isEmpty ? v.name : '${v.name} = ${v.value}', fontSize: 13),
            ],
          ),
          const SizedBox(height: 4),
          Text(l.variablesNote, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
        ],
        gap,
        Wrap(
          spacing: 28,
          runSpacing: 16,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.marks, style: label),
                const SizedBox(height: 6),
                IntStepper(
                  value: _marks,
                  min: 1,
                  max: 100,
                  label: context.t.banks.tags.marksNoun,
                  onChanged: (v) => setState(() {
                    _marks = v;
                    if (_working.methodMarks > v) _working = _working.copyWith(methodMarks: v);
                  }),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.difficulty, style: label),
                const SizedBox(height: 6),
                TkTabs<Difficulty>(
                  dense: true,
                  selected: _difficulty,
                  onChanged: (d) => setState(() => _difficulty = d),
                  tabs: [
                    for (final d in const [Difficulty.easy, Difficulty.medium, Difficulty.hard]) TkTab(value: d, label: difficultyLabel(d)),
                  ],
                ),
              ],
            ),
          ],
        ),
        gap,
        TagInput(tags: _tags, max: 8, help: context.t.banks.tags.editorHelp, onChanged: (t) => setState(() => _tags = t)),
        const SizedBox(height: 20),
        WorkingSection(value: _working, points: _marks, onChanged: (w) => setState(() => _working = w)),
      ],
    );
  }
}
