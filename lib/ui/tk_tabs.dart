import 'package:material_ui/material_ui.dart';

import '../theme/tarklo_theme.dart';
import 'tk_motion.dart';

enum TkTabsStyle {
  /// Paper-sunk track, raised paper pill under the selected tab. Page tabs and segments.
  sunk,

  /// Raised track with a cobalt pill. The navigation dock.
  cobalt,
}

/// One tab. [count] shows a small mono badge (coral for things waiting on the teacher).
class TkTab<T> {
  const TkTab({required this.value, required this.label, this.icon, this.count, this.dot = false, this.dotColor, this.calmCount = false});

  final T value;
  final String label;
  final IconData? icon;
  final int? count;

  /// A dot after the label in the AI's colour: Folio's unless [dotColor] says otherwise.
  final bool dot;
  final Color? dotColor;

  /// Shows [count] in a neutral tone instead of coral. Use it for plain totals, and always on
  /// student screens (no coral counts there).
  final bool calmCount;
}

/// Pill tabs whose selected pill slides to the new tab on a spring (320–340ms).
class TkTabs<T> extends StatefulWidget {
  const TkTabs({super.key, required this.tabs, required this.selected, required this.onChanged, this.style = TkTabsStyle.sunk, this.dense = false});

  final List<TkTab<T>> tabs;
  final T selected;
  final ValueChanged<T> onChanged;
  final TkTabsStyle style;

  /// 30px high segments with 13px text (e.g. Percent / Marks).
  final bool dense;

  @override
  State<TkTabs<T>> createState() => _TkTabsState<T>();
}

class _TkTabsState<T> extends State<TkTabs<T>> {
  final _stackKey = GlobalKey();
  final Map<int, GlobalKey> _keys = {};
  Rect? _indicator;

  GlobalKey _keyFor(int i) => _keys.putIfAbsent(i, GlobalKey.new);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  @override
  void didUpdateWidget(covariant TkTabs<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  void _measure() {
    if (!mounted) return;
    final i = widget.tabs.indexWhere((t) => t.value == widget.selected);
    final stackBox = _stackKey.currentContext?.findRenderObject() as RenderBox?;
    final tabBox = i < 0 ? null : _keys[i]?.currentContext?.findRenderObject() as RenderBox?;
    if (stackBox == null || tabBox == null || !stackBox.hasSize || !tabBox.hasSize) {
      if (_indicator != null) setState(() => _indicator = null);
      return;
    }
    final offset = tabBox.localToGlobal(Offset.zero, ancestor: stackBox);
    final rect = offset & tabBox.size;
    if (rect != _indicator) setState(() => _indicator = rect);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cobalt = widget.style == TkTabsStyle.cobalt;
    final h = widget.dense ? 30.0 : (cobalt ? 36.0 : 36.0);
    final pad = widget.dense ? 3.0 : 4.0;

    return NotificationListener<SizeChangedLayoutNotification>(
      onNotification: (_) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
        return false;
      },
      child: SizeChangedLayoutNotifier(
        child: Container(
          padding: EdgeInsets.all(pad),
          decoration: BoxDecoration(
            color: cobalt ? tk.paperRaised : tk.paperSunk,
            borderRadius: BorderRadius.circular(TkSize.radiusPill),
            border: widget.dense ? null : Border.all(color: tk.rule),
          ),
          child: Stack(
            key: _stackKey,
            children: [
              if (_indicator != null)
                AnimatedPositioned(
                  duration: TkMotion.of(context, TkMotion.slide),
                  curve: TkMotion.spring,
                  left: _indicator!.left,
                  top: _indicator!.top,
                  width: _indicator!.width,
                  height: _indicator!.height,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: cobalt ? tk.cobalt : tk.paperRaised,
                      borderRadius: BorderRadius.circular(TkSize.radiusPill),
                      boxShadow: cobalt ? null : [BoxShadow(color: tk.ink.withValues(alpha: .14), blurRadius: 3, offset: const Offset(0, 1))],
                    ),
                  ),
                ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < widget.tabs.length; i++)
                    Padding(
                      padding: EdgeInsets.only(left: i == 0 ? 0 : 2),
                      child: _TabButton<T>(
                        key: _keyFor(i),
                        tab: widget.tabs[i],
                        selected: widget.tabs[i].value == widget.selected,
                        style: widget.style,
                        height: h,
                        dense: widget.dense,
                        onTap: () => widget.onChanged(widget.tabs[i].value),
                      ),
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

class _TabButton<T> extends StatelessWidget {
  const _TabButton({super.key, required this.tab, required this.selected, required this.style, required this.height, required this.dense, required this.onTap});

  final TkTab<T> tab;
  final bool selected;
  final TkTabsStyle style;
  final double height;
  final bool dense;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cobalt = style == TkTabsStyle.cobalt;
    return TkPressable(
      onTap: onTap,
      semanticLabel: tab.label,
      pressScale: .97,
      builder: (context, s) {
        final fg = selected ? (cobalt ? tk.onCobalt : tk.ink) : (s.hovered ? tk.ink : tk.inkMuted);
        return Semantics(
          selected: selected,
          child: Container(
            height: height,
            padding: EdgeInsets.symmetric(horizontal: dense ? 12 : 16),
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (tab.icon != null) ...[Icon(tab.icon, size: 16, color: fg), const SizedBox(width: 6)],
                AnimatedDefaultTextStyle(
                  duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                  style: TkType.sans(fontSize: dense ? 13 : 14, fontWeight: selected && !cobalt ? FontWeight.w600 : FontWeight.w500, color: fg),
                  child: Text(tab.label),
                ),
                if (tab.dot) ...[
                  const SizedBox(width: 6),
                  Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(color: tab.dotColor ?? (selected && cobalt ? tk.onCobalt : tk.folio), shape: BoxShape.circle),
                  ),
                ],
                if (tab.count != null && tab.count! > 0) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                    decoration: BoxDecoration(color: tab.calmCount ? tk.paperRaised : tk.coralSoft, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
                    child: Text(
                      '${tab.count}',
                      style: TkType.mono(fontSize: 11, fontWeight: FontWeight.w700, color: tab.calmCount ? tk.inkMuted : tk.coralInk),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
