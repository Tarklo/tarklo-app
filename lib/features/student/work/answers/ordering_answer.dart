import 'dart:async';

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'answer_logic.dart';

/// Put in order: up and down arrows move a step. The order counts as answered once the student
/// moves something or says the order is right.
class OrderingAnswer extends StatefulWidget {
  const OrderingAnswer({super.key, required this.question, required this.response, required this.onChanged, this.readOnly = false});

  final StudentQuestion question;
  final Json? response;
  final ValueChanged<Json> onChanged;
  final bool readOnly;

  @override
  State<OrderingAnswer> createState() => _OrderingAnswerState();
}

class _OrderingAnswerState extends State<OrderingAnswer> {
  int? _moved;
  Timer? _clear;

  @override
  void dispose() {
    _clear?.cancel();
    super.dispose();
  }

  void _move(List<int> order, int from, int by) {
    final item = order[from];
    widget.onChanged({'order': moveItem(order, from, by)});
    setState(() => _moved = item);
    _clear?.cancel();
    _clear = Timer(const Duration(milliseconds: 700), () {
      if (mounted) setState(() => _moved = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.work.answers.ordering;
    final q = widget.question;
    final order = initialOrder(q, widget.response);
    final confirmed = AnswerResponse(widget.response ?? const {}).order.length == q.items.length;
    String text(int index) => q.items.firstWhere((i) => i.index == index, orElse: () => const StudentOption(index: -1, text: '')).text;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var p = 0; p < order.length; p++) ...[
          if (p > 0) const SizedBox(height: 8),
          AnimatedContainer(
            key: ValueKey(order[p]),
            duration: TkMotion.of(context, const Duration(milliseconds: 280)),
            curve: TkMotion.easeOut,
            padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
            decoration: BoxDecoration(
              color: _moved == order[p] ? tk.actionSoft : tk.paperRaised,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _moved == order[p] ? tk.actionInk : tk.ruleStrong, width: 1.5),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 30,
                  child: Text(
                    '${p + 1}',
                    style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.inkMuted),
                  ),
                ),
                Expanded(
                  child: Text(text(order[p]), style: TkType.sans(fontSize: 15, color: tk.ink)),
                ),
                if (!widget.readOnly) ...[
                  TkIconButton(
                    icon: LucideIcons.arrowUp,
                    label: l.up(item: text(order[p])),
                    size: 30,
                    onPressed: p == 0 ? null : () => _move(order, p, -1),
                  ),
                  TkIconButton(
                    icon: LucideIcons.arrowDown,
                    label: l.down(item: text(order[p])),
                    size: 30,
                    onPressed: p == order.length - 1 ? null : () => _move(order, p, 1),
                  ),
                ],
              ],
            ),
          ),
        ],
        if (!widget.readOnly) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 12,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(l.help, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
              if (!confirmed) TkLink(label: l.right, fontSize: 14, onPressed: () => widget.onChanged({'order': order})),
            ],
          ),
        ],
      ],
    );
  }
}
