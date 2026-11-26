import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../api/api.dart';
import '../../../../ui/ui.dart';
import '../state/homework_logic.dart';
import 'homework_parts.dart';

/// One tab's homework. To do is grouped Today / This week / Later. When [inlineDetail] is given
/// (narrow screens), the chosen piece opens right under its row.
class HomeworkList extends StatelessWidget {
  const HomeworkList({super.key, required this.tab, required this.items, required this.selectedId, required this.onSelect, required this.now, this.inlineDetail});

  final HomeworkTab tab;
  final List<StudentAssignment> items;
  final int? selectedId;
  final ValueChanged<StudentAssignment> onSelect;
  final DateTime now;
  final Widget Function(StudentAssignment item)? inlineDetail;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return _Empty(tab: tab);
    final groups = tab == HomeworkTab.todo ? groupTodo(items, now) : [(null, items)];
    var index = 0;
    final children = <Widget>[];
    for (final (group, rows) in groups) {
      if (group != null) {
        children.add(Padding(padding: EdgeInsets.fromLTRB(4, children.isEmpty ? 0 : 14, 4, 6), child: TkOverline(group.label)));
      }
      for (final a in rows) {
        final selected = a.id == selectedId;
        children.add(
          TkEntrance(
            key: ValueKey('${tab.wire}-${a.id}'),
            index: (index++).clamp(0, 6),
            offset: 10,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _Row(item: a, selected: selected, today: group == DueGroup.today, onTap: () => onSelect(a)),
            ),
          ),
        );
        final detail = inlineDetail;
        if (detail != null) {
          final open = selected ? Padding(padding: const EdgeInsets.only(bottom: 14), child: detail(a)) : const SizedBox(width: double.infinity);
          // AnimatedSize with a zero duration can assert mid-layout, so reduced motion skips it.
          children.add(TkMotion.reduced(context) ? open : AnimatedSize(duration: TkMotion.field, curve: TkMotion.easeOut, alignment: Alignment.topCenter, child: open));
        }
      }
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.item, required this.selected, required this.today, required this.onTap});

  final StudentAssignment item;
  final bool selected;
  final bool today;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final open = tabOf(item) == HomeworkTab.todo;
    final dueStyle = TkType.mono(fontSize: 13, color: today ? tk.ink : tk.inkMuted);
    return TkPressable(
      onTap: onTap,
      semanticLabel: '${item.title}, ${rowMeta(item)}',
      pressScale: .99,
      focusRadius: 18,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        curve: TkMotion.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: selected ? tk.ink : (s.hovered ? tk.ruleStrong : tk.rule), width: 1.5),
        ),
        child: LayoutBuilder(
          builder: (context, c) {
            final words = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
                ),
                const SizedBox(height: 2),
                Text(rowMeta(item), style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
              ],
            );
            final dueLabel = open ? 'Due' : 'Was due';
            if (c.maxWidth < 520) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SubjectBadge(item: item),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        words,
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 10,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            HomeworkStatusPill(item: item),
                            Text('$dueLabel ${dueWhen(item.dueAt)}', style: dueStyle),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }
            return Row(
              children: [
                SubjectBadge(item: item),
                const SizedBox(width: 14),
                Expanded(child: words),
                const SizedBox(width: 14),
                HomeworkStatusPill(item: item),
                const SizedBox(width: 14),
                SizedBox(
                  width: 112,
                  child: Text('$dueLabel\n${dueWhen(item.dueAt)}', textAlign: TextAlign.right, style: dueStyle),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.tab});

  final HomeworkTab tab;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final (title, body) = switch (tab) {
      HomeworkTab.todo => ('Nothing to do right now.', 'New homework from your teachers shows up here.'),
      HomeworkTab.done => ('Nothing handed in yet.', 'Work you hand in shows up here, with your marks once they’re out.'),
      HomeworkTab.missed => ('Nothing missed.', 'Everything that was due is handed in.'),
    };
    return Container(
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tk.rule),
      ),
      child: TkEmptyState(
        title: title,
        body: body,
        art: Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: tk.mintSoft, shape: BoxShape.circle),
          child: Icon(LucideIcons.check, size: 24, color: tk.mintInk),
        ),
      ),
    );
  }
}
