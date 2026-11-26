import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../../ui/ui.dart';
import '../../state/bank_logic.dart';
import '../../state/editor_kind.dart';
import '../../state/question_inputs.dart';
import '../form_bits.dart';
import 'question_editor.dart';
import 'type_draft.dart';

/// What the group editor tells the page as it goes: parts are saved the moment they are made,
/// so the bank's list follows along.
class GroupCallbacks {
  const GroupCallbacks({required this.changed, required this.partReleased, required this.convertToMcq});

  /// The group as it now stands; [created] the first time it exists.
  final void Function(QuestionSummary group, {required bool created}) changed;

  /// A part taken out of the group, now a question on its own.
  final ValueChanged<QuestionSummary> partReleased;

  /// An ordering part asked to be made into an MCQ.
  final ValueChanged<QuestionSummary> convertToMcq;
}

/// A question group: title, the passage (data, circuit) printed once, difficulty, and its parts
/// (a), (b), (c). A part is added through its own type's editor with this group set; parts move
/// up and down or leave the group straight away. Save group keeps the title and passage.
class GroupEditor extends StatefulWidget {
  const GroupEditor({super.key, required this.bankId, required this.bankName, required this.api, required this.callbacks, this.existing});

  final int bankId;
  final String bankName;
  final TarkloApi api;
  final GroupCallbacks callbacks;

  /// The group being edited; null for a new one.
  final QuestionSummary? existing;

  @override
  State<GroupEditor> createState() => _GroupEditorState();
}

class _GroupEditorState extends State<GroupEditor> {
  late final _title = TextEditingController(text: widget.existing?.title ?? '');
  late final _stimulus = TextEditingController(text: widget.existing?.stimulus ?? '');
  late Difficulty _difficulty = switch (widget.existing?.difficulty) {
    null || Difficulty.none => Difficulty.medium,
    final d => d,
  };
  late int? _groupId = widget.existing?.id;
  late List<QuestionSummary> _parts = [...?widget.existing?.children]..sort((a, b) => a.position.compareTo(b.position));
  late DateTime _updatedAt = widget.existing?.updatedAt ?? DateTime.now();

  String? _titleError;
  String? _error;
  bool _busy = false;
  bool _saving = false;

  int get _points => _parts.fold<int>(0, (n, p) => n + p.points);

  @override
  void dispose() {
    _title.dispose();
    _stimulus.dispose();
    super.dispose();
  }

  QuestionSummary _summary() => QuestionSummary(
    type: ItemType.group,
    id: _groupId ?? 0,
    bankId: widget.bankId,
    bankName: widget.bankName,
    text: '',
    title: _title.text.trim(),
    stimulus: _stimulus.text.trim(),
    points: _points,
    difficulty: _difficulty,
    tags: widget.existing?.tags ?? const [],
    children: [for (var i = 0; i < _parts.length; i++) _parts[i].copyWith(position: i + 1, groupId: _groupId)],
    updatedAt: _updatedAt,
  );

  bool _check() {
    if (_title.text.trim().isEmpty && _stimulus.text.trim().isEmpty) {
      setState(() => _titleError = 'Give the group a title or a passage.');
      return false;
    }
    return true;
  }

  void _took(QuestionGroup g) {
    _groupId = g.id;
    _parts = groupSummary(g, bankName: widget.bankName).children;
    _updatedAt = g.updatedAt;
  }

  /// Saves the group first when it's new, so parts have somewhere to go.
  Future<bool> _ensureGroup() async {
    if (_groupId != null) return true;
    if (!_check()) return false;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final g = await widget.api.banks.createGroup(widget.bankId, NewGroupInput(title: _title.text.trim(), stimulus: _stimulus.text.trim(), difficulty: _difficulty));
      if (!mounted) return false;
      setState(() {
        _took(g);
        _busy = false;
      });
      widget.callbacks.changed(_summary(), created: true);
      return true;
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e.message;
        });
      }
      return false;
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = "Couldn't save the group. Check your connection and try again.";
        });
      }
      return false;
    }
  }

  /// Fetches the group after a part was saved; keeps the saved part even if that fails.
  Future<void> _refresh(EditorResult r) async {
    try {
      final g = await widget.api.banks.getGroup(_groupId!);
      if (!mounted) return;
      setState(() => _took(g));
    } catch (_) {
      if (!mounted) return;
      setState(() {
        final at = _parts.indexWhere((p) => p.ref == r.summary.ref);
        if (at < 0) {
          _parts = [..._parts, r.summary];
        } else {
          _parts = [..._parts]..[at] = r.summary;
        }
      });
    }
    widget.callbacks.changed(_summary(), created: false);
    if (r.convertToMcq) widget.callbacks.convertToMcq(r.summary);
  }

  Future<void> _openPart(EditorKind kind, {QuestionSummary? part}) async {
    if (!await _ensureGroup() || !mounted) return;
    final r = await showTkDrawer<EditorResult>(
      context,
      width: 560,
      builder: (_) => QuestionEditor(
        kind: kind,
        bankId: widget.bankId,
        bankName: widget.bankName,
        api: widget.api.questions,
        existing: part,
        groupId: _groupId,
        groupTitle: _title.text.trim(),
      ),
    );
    if (r != null && mounted) await _refresh(r);
  }

  /// Applies a new order (or a part leaving) on the server; puts it back if refused.
  Future<void> _setParts(List<QuestionSummary> next, {QuestionSummary? released}) async {
    final before = _parts;
    setState(() {
      _parts = next;
      _busy = true;
      _error = null;
    });
    try {
      final g = await widget.api.banks.setGroupChildren(_groupId!, [for (final p in next) p.ref]);
      if (!mounted) return;
      setState(() {
        if (g != null) _took(g);
        _busy = false;
      });
      widget.callbacks.changed(_summary(), created: false);
      if (released != null) widget.callbacks.partReleased(released);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _parts = before;
        _busy = false;
        _error = released == null ? "Couldn't reorder the parts. Check your connection and try again." : "Couldn't take the part out. Check your connection and try again.";
      });
    }
  }

  void _move(int i, int to) {
    if (to < 0 || to >= _parts.length) return;
    final next = [..._parts];
    next.insert(to, next.removeAt(i));
    _setParts(next);
  }

  Future<void> _save() async {
    if (_saving || !_check()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final created = _groupId == null;
      if (created) {
        final g = await widget.api.banks.createGroup(widget.bankId, NewGroupInput(title: _title.text.trim(), stimulus: _stimulus.text.trim(), difficulty: _difficulty));
        _took(g);
      } else {
        final g = await widget.api.banks.updateGroup(_groupId!, GroupPatch(title: _title.text.trim(), stimulus: _stimulus.text.trim(), difficulty: _difficulty));
        _took(g);
      }
      if (!mounted) return;
      widget.callbacks.changed(_summary(), created: created);
      Navigator.of(context).pop(true);
    } on ApiException catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = e.message;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = "Couldn't save the group. Check your connection and try again.";
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final editing = widget.existing != null;
    return TkDrawerScaffold(
      leading: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(color: tk.cobaltSoft, shape: BoxShape.circle),
        child: Icon(LucideIcons.layers, size: 22, color: tk.cobalt),
      ),
      title: '${editing ? 'Edit' : 'New'} · Question group',
      subtitle: '${widget.bankName} · ${_groupId == null ? 'not saved yet' : tkMarksLabel(_points)}',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TkTextField(
            label: 'Title',
            controller: _title,
            autofocus: !editing,
            hint: 'Reading a circuit',
            error: _titleError,
            onChanged: (_) {
              if (_titleError != null) setState(() => _titleError = null);
            },
          ),
          const SizedBox(height: 16),
          TkTextField(
            label: 'Passage, data or diagram',
            controller: _stimulus,
            minLines: 3,
            maxLines: 10,
            hint: 'A student connects a 6 V battery and two resistors in series with an ammeter…',
            help: 'Printed once, above the parts.',
            onChanged: (_) {
              if (_titleError != null) setState(() => _titleError = null);
            },
          ),
          const SizedBox(height: 16),
          const FieldLabel('Difficulty'),
          Align(
            alignment: Alignment.centerLeft,
            child: TkTabs<Difficulty>(
              dense: true,
              selected: _difficulty,
              onChanged: (d) => setState(() => _difficulty = d),
              tabs: [
                for (final d in const [Difficulty.easy, Difficulty.medium, Difficulty.hard]) TkTab(value: d, label: d.label),
              ],
            ),
          ),
          const SizedBox(height: 18),
          FieldLabel(
            'Parts',
            trailing: Text(tkMarksLabel(_points), style: TkType.mono(fontSize: 13, color: tk.inkMuted)),
          ),
          if (_parts.isEmpty) Text('No parts yet. Add the first one by its type.', style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
          AnimatedSize(
            duration: TkMotion.of(context, TkMotion.field),
            curve: TkMotion.easeOut,
            alignment: Alignment.topCenter,
            child: Column(
              children: [for (var i = 0; i < _parts.length; i++) TkEntrance(key: ValueKey(_parts[i].ref), offset: 8, child: _partRow(context, i))],
            ),
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerLeft,
            child: TkMenu(
              width: 230,
              alignRight: false,
              items: [for (final k in EditorKind.types) TkMenuItem(label: typeShortLabel(k.questionType!), icon: editorIcon(k), onTap: () => _openPart(k))],
              builder: (context, open, isOpen) => TkButton(
                label: 'Add a part',
                icon: LucideIcons.plus,
                trailingIcon: isOpen ? LucideIcons.chevronUp : LucideIcons.chevronDown,
                variant: TkButtonVariant.outline,
                size: TkButtonSize.sm,
                busy: _busy,
                onPressed: _busy ? null : open,
              ),
            ),
          ),
          const HelpLine('Parts print as (a), (b), (c) under one number. Marks add up from the parts. A part you take out stays in the bank as its own question.'),
        ],
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InlineError(_error),
          if (_error != null) const SizedBox(height: 10),
          Row(
            children: [
              TkButton(label: 'Cancel', variant: TkButtonVariant.outline, onPressed: _saving ? null : () => Navigator.of(context).maybePop()),
              const SizedBox(width: 10),
              Expanded(
                child: TkButton(label: 'Save group', busy: _saving, busyLabel: 'Saving…', expand: true, onPressed: _busy ? null : _save),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _partRow(BuildContext context, int i) {
    final tk = context.tk;
    final p = _parts[i];
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.fromLTRB(10, 6, 4, 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: tk.rule),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Text(
              partLabel(i),
              style: TkType.mono(fontSize: 13, fontWeight: FontWeight.w600, color: tk.inkMuted),
            ),
          ),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: TkType.sans(fontSize: 14, color: tk.ink),
                children: [
                  TextSpan(text: p.text.isEmpty ? 'Untitled part' : p.text),
                  TextSpan(
                    text: ' · ${typeShortLabel(p.type)}',
                    style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                  ),
                ],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Text(tkMarksLabel(p.points), style: TkType.mono(fontSize: 13, color: tk.inkMuted)),
          TkIconButton(
            icon: LucideIcons.penLine,
            label: 'Edit part ${partLabel(i)}',
            size: 32,
            onPressed: _busy ? null : () => _openPart(EditorKind.of(p), part: p),
          ),
          TkIconButton(icon: LucideIcons.arrowUp, label: 'Move part ${partLabel(i)} up', size: 32, onPressed: _busy || i == 0 ? null : () => _move(i, i - 1)),
          TkIconButton(icon: LucideIcons.arrowDown, label: 'Move part ${partLabel(i)} down', size: 32, onPressed: _busy || i == _parts.length - 1 ? null : () => _move(i, i + 1)),
          TkIconButton(
            icon: LucideIcons.x,
            label: 'Take part ${partLabel(i)} out of the group',
            size: 32,
            onPressed: _busy ? null : () => _setParts([..._parts]..removeAt(i), released: p),
          ),
        ],
      ),
    );
  }
}
