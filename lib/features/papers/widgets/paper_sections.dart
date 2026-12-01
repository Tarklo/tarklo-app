import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import '../state/paper_logic.dart';
import '../state/paper_text.dart';
import '../state/print_logic.dart';
import 'paper_bits.dart';

/// Sections A–C with their numbered questions. Numbers run on across sections.
class PaperSections extends StatelessWidget {
  const PaperSections({super.key, required this.paper, required this.flash, required this.onMove, required this.onRemove, required this.onAdd, required this.onRename});

  final PaperDetail paper;
  final Set<QuestionRef> flash;
  final void Function(int section, int index, int delta) onMove;
  final void Function(int section, int index) onRemove;
  final ValueChanged<int> onAdd;
  final void Function(int section, String name, String note) onRename;

  @override
  Widget build(BuildContext context) {
    var n = 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (si, s) in paper.sections.indexed)
          Padding(
            key: ValueKey('section-$si'),
            padding: const EdgeInsets.only(bottom: 12),
            child: _SectionBox(
              section: s,
              onAdd: () => onAdd(si),
              onRename: (name, note) => onRename(si, name, note),
              rows: [
                for (final (qi, q) in s.items.indexed)
                  _QuestionRow(
                    key: ValueKey(q.ref),
                    number: ++n,
                    index: qi,
                    question: q,
                    canUp: qi > 0,
                    canDown: qi < s.items.length - 1,
                    flash: flash.contains(q.ref),
                    onMove: (delta) => onMove(si, qi, delta),
                    onRemove: () => onRemove(si, qi),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _SectionBox extends StatelessWidget {
  const _SectionBox({required this.section, required this.rows, required this.onAdd, required this.onRename});

  final PaperSection section;
  final List<Widget> rows;
  final VoidCallback onAdd;
  final void Function(String name, String note) onRename;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionHeader(section: section, onRename: onRename),
          ...rows,
          if (rows.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
              child: Text(context.t.papers.sections.empty, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
            ),
          DashedAddButton(label: context.t.papers.sections.add, onPressed: onAdd),
        ],
      ),
    );
  }
}

/// Name, note and marks; Rename turns the name and note into fields in place.
class _SectionHeader extends StatefulWidget {
  const _SectionHeader({required this.section, required this.onRename});

  final PaperSection section;
  final void Function(String name, String note) onRename;

  @override
  State<_SectionHeader> createState() => _SectionHeaderState();
}

class _SectionHeaderState extends State<_SectionHeader> {
  bool _editing = false;
  late final _name = TextEditingController(text: widget.section.name);
  late final _note = TextEditingController(text: widget.section.note);
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _note.dispose();
    super.dispose();
  }

  void _start() => setState(() {
    _name.text = widget.section.name;
    _note.text = widget.section.note;
    _error = null;
    _editing = true;
  });

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _error = context.t.papers.sections.nameMissing);
      return;
    }
    setState(() => _editing = false);
    if (name != widget.section.name || _note.text.trim() != widget.section.note) widget.onRename(name, _note.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.papers.sections;
    final view = Padding(
      key: const ValueKey('view'),
      padding: const EdgeInsets.fromLTRB(4, 0, 0, 8),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: widget.section.name,
                          style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
                        ),
                        if (widget.section.note.isNotEmpty)
                          TextSpan(
                            text: '  ${widget.section.note}',
                            style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                          ),
                      ],
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                TkIconButton(
                  icon: LucideIcons.penLine,
                  label: l.rename(name: widget.section.name),
                  size: 28,
                  onPressed: _start,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(marksText(sectionMarks(widget.section)), style: TkType.mono(fontSize: 13, color: tk.inkMuted)),
        ],
      ),
    );
    final edit = CallbackShortcuts(
      key: const ValueKey('edit'),
      bindings: {const SingleActivator(LogicalKeyboardKey.escape): () => setState(() => _editing = false)},
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: TkTextField(controller: _name, hint: l.nameHint, dense: true, autofocus: true, error: _error, onSubmitted: (_) => _save()),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 3,
                  child: TkTextField(controller: _note, hint: l.noteHint, dense: true, onSubmitted: (_) => _save()),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TkButton(label: context.t.papers.common.cancel, variant: TkButtonVariant.ghost, size: TkButtonSize.sm, onPressed: () => setState(() => _editing = false)),
                const SizedBox(width: 6),
                TkButton(label: l.save, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: _save),
              ],
            ),
          ],
        ),
      ),
    );
    return SizeEase(
      child: AnimatedSwitcher(duration: TkMotion.of(context, const Duration(milliseconds: 180)), child: _editing ? edit : view),
    );
  }
}

/// One numbered question. Move and remove show on hover or focus (always without a mouse).
/// It flashes mint once when just added, slides to its new place when moved (FLIP) and slides
/// out before it is removed.
class _QuestionRow extends StatefulWidget {
  const _QuestionRow({
    super.key,
    required this.number,
    required this.index,
    required this.question,
    required this.canUp,
    required this.canDown,
    required this.flash,
    required this.onMove,
    required this.onRemove,
  });

  final int number;
  final int index;
  final QuestionSummary question;
  final bool canUp, canDown, flash;
  final ValueChanged<int> onMove;
  final VoidCallback onRemove;

  @override
  State<_QuestionRow> createState() => _QuestionRowState();
}

class _QuestionRowState extends State<_QuestionRow> with TickerProviderStateMixin {
  late final _flash = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));
  late final _flip = AnimationController(vsync: this, duration: const Duration(milliseconds: 380));
  late final _leave = AnimationController(vsync: this, duration: const Duration(milliseconds: 240));
  bool _hover = false, _focus = false;
  Offset? _lastPos;
  Offset _flipFrom = Offset.zero;

  @override
  void initState() {
    super.initState();
    _flash.value = 1;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _lastPos = _position();
      if (widget.flash && mounted && !TkMotion.reduced(context)) _flash.forward(from: 0);
    });
  }

  @override
  void didUpdateWidget(covariant _QuestionRow old) {
    super.didUpdateWidget(old);
    final moved = old.index != widget.index || old.number != widget.number;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final pos = _position();
      if (moved && _lastPos != null && pos != null && pos != _lastPos && !TkMotion.reduced(context)) {
        _flipFrom = _lastPos! - pos;
        _flip.forward(from: 0);
      }
      _lastPos = pos;
    });
  }

  /// Position inside the section, so page scrolling never counts as a move.
  Offset? _position() {
    final box = context.findRenderObject();
    final parent = box?.parent;
    if (box is! RenderBox || parent is! RenderBox || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero, ancestor: parent);
  }

  @override
  void dispose() {
    _flash.dispose();
    _flip.dispose();
    _leave.dispose();
    super.dispose();
  }

  Future<void> _remove() async {
    if (_leave.isAnimating) return;
    if (TkMotion.reduced(context)) {
      widget.onRemove();
      return;
    }
    await _leave.forward();
    if (mounted) widget.onRemove();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.papers.sections;
    final q = widget.question;
    final mouse = RendererBinding.instance.mouseTracker.mouseIsConnected;
    final showActs = !mouse || _hover || _focus;
    final flashCurve = CurvedAnimation(
      parent: _flash,
      curve: const Interval(.3, 1, curve: TkMotion.easeOut),
    );

    Widget act(IconData icon, String label, bool enabled, VoidCallback onTap) => AnimatedOpacity(
      duration: TkMotion.of(context, TkMotion.hover),
      opacity: enabled ? 1 : .35,
      child: TkIconButton(icon: icon, label: label, size: 28, onPressed: enabled && !_leave.isAnimating ? onTap : null),
    );

    final row = AnimatedBuilder(
      animation: Listenable.merge([flashCurve, _flip, _leave]),
      builder: (context, child) {
        final flip = Curves.easeOutBack.transform(_flip.value);
        final leave = TkMotion.easeOut.transform(_leave.value);
        return Opacity(
          opacity: 1 - leave,
          child: Transform.translate(
            offset: _flipFrom * (1 - flip) + Offset(-12 * leave, 0),
            child: DecoratedBox(
              decoration: BoxDecoration(color: Color.lerp(tk.mintSoft, tk.paperSunk, flashCurve.value), borderRadius: BorderRadius.circular(12)),
              child: child,
            ),
          ),
        );
      },
      child: LayoutBuilder(
        builder: (context, c) {
          // On a narrow column the actions sit under the text instead of beside it.
          final stacked = c.maxWidth < 400;
          final acts = AnimatedOpacity(
            duration: TkMotion.of(context, TkMotion.hover),
            opacity: showActs ? 1 : 0,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                act(LucideIcons.arrowUp, l.up, widget.canUp, () => widget.onMove(-1)),
                act(LucideIcons.arrowDown, l.down, widget.canDown, () => widget.onMove(1)),
                act(LucideIcons.x, l.remove, true, _remove),
              ],
            ),
          );
          return Padding(
            padding: EdgeInsets.fromLTRB(10, 10, 6, stacked ? 4 : 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 26,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 1),
                    child: Text(
                      '${widget.number}',
                      style: TkType.mono(fontSize: 13, fontWeight: FontWeight.w600, color: tk.inkMuted),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        listText(q),
                        style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Icon(TkQuestionTypes.icon(q.type.wire), size: 13, color: tk.inkMuted),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(questionMeta(q), style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                          ),
                        ],
                      ),
                      GroupParts(group: q),
                      if (stacked) Align(alignment: Alignment.centerRight, child: acts),
                    ],
                  ),
                ),
                if (!stacked) ...[const SizedBox(width: 6), acts],
              ],
            ),
          );
        },
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: MouseRegion(
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: Focus(canRequestFocus: false, skipTraversal: true, onFocusChange: (v) => setState(() => _focus = v), child: row),
      ),
    );
  }
}
