import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assign_text.dart';
import '../state/assignment_draft.dart';
import '../state/new_assignment_cubit.dart';
import 'parts.dart';

/// The running "In this assignment" list: drag (or the arrows) to reorder, change each
/// question's marks, remove; the total adds up in the header.
class QuestionBasket extends StatefulWidget {
  const QuestionBasket({super.key, required this.questions, required this.totalMarks});

  final List<PickedQuestion> questions;
  final int totalMarks;

  @override
  State<QuestionBasket> createState() => _QuestionBasketState();
}

class _QuestionBasketState extends State<QuestionBasket> {
  /// Rows already shown; only new ones rise in.
  late final Set<QuestionRef> _seen = {for (final q in widget.questions) q.ref};

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cubit = context.read<NewAssignmentCubit>();
    final l = context.t.assignments.basket;
    final qs = widget.questions;
    final fresh = {
      for (final q in qs)
        if (!_seen.contains(q.ref)) q.ref,
    };
    _seen.addAll(fresh);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.title,
                  style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
                ),
              ),
              Text('${qs.fold(0, (n, q) => n + q.questionCount)} · ${marksText(widget.totalMarks)}', style: TkType.mono(fontSize: 14, color: tk.inkMuted)),
            ],
          ),
          if (qs.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 10),
              child: Column(
                children: [
                  Icon(LucideIcons.inbox, size: 28, color: tk.inkMuted),
                  const SizedBox(height: 8),
                  Text(
                    l.empty,
                    textAlign: TextAlign.center,
                    style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                  ),
                ],
              ),
            )
          else
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 400),
              child: ReorderableListView.builder(
                shrinkWrap: true,
                buildDefaultDragHandles: false,
                padding: const EdgeInsets.only(top: 4),
                itemCount: qs.length,
                onReorderItem: cubit.moveQuestion,
                proxyDecorator: (child, index, animation) => AnimatedBuilder(
                  animation: animation,
                  builder: (context, c) => Transform.scale(
                    scale: 1 + .02 * Curves.easeOut.transform(animation.value),
                    child: Material(color: Colors.transparent, child: c),
                  ),
                  child: child,
                ),
                itemBuilder: (context, i) {
                  final q = qs[i];
                  return _BasketRow(
                    key: ValueKey(q.ref),
                    index: i,
                    count: qs.length,
                    question: q,
                    animateIn: fresh.contains(q.ref),
                    onRemove: () => cubit.removeQuestion(q.ref),
                    onMove: (to) => cubit.moveQuestion(i, to),
                    onPoints: (p) => cubit.setPoints(q.ref, p),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _BasketRow extends StatefulWidget {
  const _BasketRow({
    super.key,
    required this.index,
    required this.count,
    required this.question,
    required this.animateIn,
    required this.onRemove,
    required this.onMove,
    required this.onPoints,
  });

  final int index;
  final int count;
  final PickedQuestion question;
  final bool animateIn;
  final VoidCallback onRemove;
  final ValueChanged<int> onMove;
  final ValueChanged<int> onPoints;

  @override
  State<_BasketRow> createState() => _BasketRowState();
}

class _BasketRowState extends State<_BasketRow> {
  bool _leaving = false;

  void _remove() {
    if (_leaving) return;
    if (TkMotion.reduced(context)) {
      widget.onRemove();
      return;
    }
    setState(() => _leaving = true);
    Future.delayed(const Duration(milliseconds: 180), () {
      if (mounted) widget.onRemove();
    });
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.assignments.basket;
    final q = widget.question;
    final i = widget.index;
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Rise(
        animate: widget.animateIn,
        offset: 10,
        duration: const Duration(milliseconds: 260),
        child: AnimatedSlide(
          offset: _leaving ? const Offset(.035, 0) : Offset.zero,
          duration: TkMotion.of(context, const Duration(milliseconds: 200)),
          curve: TkMotion.easeOut,
          child: AnimatedOpacity(
            opacity: _leaving ? 0 : 1,
            duration: TkMotion.of(context, const Duration(milliseconds: 200)),
            child: Container(
              padding: const EdgeInsets.fromLTRB(6, 9, 4, 9),
              decoration: BoxDecoration(color: tk.paperRaised, borderRadius: BorderRadius.circular(12)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ReorderableDragStartListener(
                    index: i,
                    child: Tooltip(
                      message: l.drag,
                      waitDuration: const Duration(milliseconds: 600),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.grab,
                        child: SizedBox(
                          width: 24,
                          child: Column(
                            children: [
                              Text(
                                '${i + 1}',
                                style: TkType.mono(fontSize: 12, fontWeight: FontWeight.w600, color: tk.inkMuted),
                              ),
                              const SizedBox(height: 4),
                              Icon(LucideIcons.gripVertical, size: 14, color: tk.inkMuted),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          q.text,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TkType.sans(fontSize: 13, color: tk.ink).copyWith(height: 19 / 13),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text.rich(
                              TextSpan(
                                style: TkType.sans(fontSize: 11.5, color: tk.inkMuted),
                                children: [
                                  WidgetSpan(
                                    alignment: PlaceholderAlignment.middle,
                                    child: Padding(
                                      padding: const EdgeInsets.only(right: 4),
                                      child: Icon(TkQuestionTypes.icon(q.type.wire), size: 12, color: tk.inkMuted),
                                    ),
                                  ),
                                  TextSpan(text: q.isGroup ? groupLine(q) : typeLabel(q.type)),
                                ],
                              ),
                            ),
                            // A group's marks are its parts' marks; change them in the bank.
                            if (!q.isGroup) _PointsStepper(value: q.points, index: i, onChanged: widget.onPoints),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 2),
                  Column(
                    children: [
                      TkIconButton(
                        icon: LucideIcons.x,
                        label: l.remove(n: i + 1),
                        size: 26,
                        onPressed: _remove,
                      ),
                      TkIconButton(
                        icon: LucideIcons.arrowUp,
                        label: l.up(n: i + 1),
                        size: 26,
                        onPressed: i > 0 ? () => widget.onMove(i - 1) : null,
                      ),
                      TkIconButton(
                        icon: LucideIcons.arrowDown,
                        label: l.down(n: i + 1),
                        size: 26,
                        onPressed: i < widget.count - 1 ? () => widget.onMove(i + 1) : null,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// − 2 + marks, in mono.
class _PointsStepper extends StatelessWidget {
  const _PointsStepper({required this.value, required this.index, required this.onChanged});

  final int value;
  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.assignments.basket;
    Widget btn(IconData icon, String label, int? next) => TkPressable(
      onTap: next == null ? null : () => onChanged(next),
      semanticLabel: label,
      pressScale: .9,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        width: 24,
        height: 24,
        decoration: BoxDecoration(color: s.hovered ? tk.paperSunk : Colors.transparent, shape: BoxShape.circle),
        child: Icon(icon, size: 13, color: next == null ? tk.ruleStrong : tk.ink),
      ),
    );
    return Semantics(
      label: l.marksFor(n: index + 1),
      value: '$value',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(1),
            decoration: BoxDecoration(
              color: tk.paperRaised,
              borderRadius: BorderRadius.circular(TkSize.radiusPill),
              border: Border.all(color: tk.rule),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                btn(LucideIcons.minus, l.less(n: index + 1), value > 1 ? value - 1 : null),
                SizedBox(
                  width: 24,
                  child: Text(
                    '$value',
                    textAlign: TextAlign.center,
                    style: TkType.mono(fontSize: 13, fontWeight: FontWeight.w700, color: tk.ink),
                  ),
                ),
                btn(LucideIcons.plus, l.more(n: index + 1), value < 99 ? value + 1 : null),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              context.t.assignments.counts.markUnit(n: value),
              overflow: TextOverflow.ellipsis,
              style: TkType.sans(fontSize: 11.5, color: tk.inkMuted),
            ),
          ),
        ],
      ),
    );
  }
}
