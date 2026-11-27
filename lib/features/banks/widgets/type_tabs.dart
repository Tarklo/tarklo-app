import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../ui/ui.dart';
import '../state/bank_logic.dart';

/// The type tabs (All, MCQ, MSQ, Numerical, Written, Blanks, Match, Ordering, Groups), each with
/// its count in mono. Same sliding
/// pill as [TkTabs] (sunk style); TkTabs only shows coral counts, which are for things waiting on
/// the teacher, so these plain counts live here.
class TypeTabs extends StatefulWidget {
  const TypeTabs({super.key, required this.selected, required this.counts, required this.total, required this.onChanged});

  /// Null is All.
  final ItemType? selected;
  final Map<ItemType, int> counts;
  final int total;
  final ValueChanged<ItemType?> onChanged;

  @override
  State<TypeTabs> createState() => _TypeTabsState();
}

class _TypeTabsState extends State<TypeTabs> {
  final _stackKey = GlobalKey();
  final List<GlobalKey> _keys = List.generate(ItemType.values.length + 1, (_) => GlobalKey());
  Rect? _indicator;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  @override
  void didUpdateWidget(covariant TypeTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  int get _index => widget.selected == null ? 0 : widget.selected!.order + 1;

  void _measure() {
    if (!mounted) return;
    final stack = _stackKey.currentContext?.findRenderObject() as RenderBox?;
    final tab = _keys[_index].currentContext?.findRenderObject() as RenderBox?;
    if (stack == null || tab == null || !stack.hasSize || !tab.hasSize) return;
    final rect = tab.localToGlobal(Offset.zero, ancestor: stack) & tab.size;
    if (rect != _indicator) setState(() => _indicator = rect);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final tabs = <(ItemType?, String, int)>[(null, 'All', widget.total), for (final t in ItemType.values) (t, t.isGroup ? 'Groups' : typeShortLabel(t), widget.counts[t] ?? 0)];
    return NotificationListener<SizeChangedLayoutNotification>(
      onNotification: (_) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
        return false;
      },
      child: SizeChangedLayoutNotifier(
        child: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: tk.paperSunk,
            borderRadius: BorderRadius.circular(TkSize.radiusPill),
            border: Border.all(color: tk.rule),
          ),
          child: Stack(
            key: _stackKey,
            children: [
              if (_indicator != null)
                AnimatedPositioned(
                  duration: TkMotion.of(context, const Duration(milliseconds: 320)),
                  curve: TkMotion.spring,
                  left: _indicator!.left,
                  top: _indicator!.top,
                  width: _indicator!.width,
                  height: _indicator!.height,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: tk.paperRaised,
                      borderRadius: BorderRadius.circular(TkSize.radiusPill),
                      boxShadow: [BoxShadow(color: tk.ink.withValues(alpha: .14), blurRadius: 3, offset: const Offset(0, 1))],
                    ),
                  ),
                ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < tabs.length; i++)
                    Padding(
                      padding: EdgeInsets.only(left: i == 0 ? 0 : 2),
                      child: _TypeTab(key: _keys[i], label: tabs[i].$2, count: tabs[i].$3, selected: i == _index, onTap: () => widget.onChanged(tabs[i].$1)),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypeTab extends StatelessWidget {
  const _TypeTab({super.key, required this.label, required this.count, required this.selected, required this.onTap});

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      selected: selected,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: '$label, $count',
        builder: (context, s) => Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedDefaultTextStyle(
                duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                style: TkType.sans(fontSize: 13.5, fontWeight: selected ? FontWeight.w600 : FontWeight.w500, color: selected || s.hovered ? tk.ink : tk.inkMuted),
                child: Text(label),
              ),
              const SizedBox(width: 6),
              Text('$count', style: TkType.mono(fontSize: 12, color: tk.inkMuted)),
            ],
          ),
        ),
      ),
    );
  }
}
