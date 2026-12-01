import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measure();
      _reveal(animate: false);
    });
  }

  @override
  void didUpdateWidget(covariant TypeTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measure();
      if (oldWidget.selected != widget.selected) _reveal();
    });
  }

  /// When the strip scrolls, bring the chosen tab into view.
  void _reveal({bool animate = true}) {
    final ctx = _keys[_index].currentContext;
    if (!mounted || ctx == null || Scrollable.maybeOf(ctx) == null) return;
    Scrollable.ensureVisible(ctx, alignment: .5, duration: animate ? TkMotion.of(context, const Duration(milliseconds: 280)) : Duration.zero, curve: Curves.easeOutCubic);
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
    final l = context.t.banks.types;
    final tabs = <(ItemType?, String, int)>[(null, l.all, widget.total), for (final t in ItemType.values) (t, t.isGroup ? l.groups : typeShortLabel(t), widget.counts[t] ?? 0)];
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

/// Scrolls the type tabs sideways when they are wider than the space they get. Without this
/// the pill is clipped mid-tab with nothing to say it goes on, so: the edges fade where there
/// is more to scroll to, the mouse wheel and a mouse drag scroll it sideways, and the chosen
/// tab is brought into view by [TypeTabs].
class TypeTabsStrip extends StatefulWidget {
  const TypeTabsStrip({super.key, required this.child});

  final Widget child;

  @override
  State<TypeTabsStrip> createState() => _TypeTabsStripState();
}

class _TypeTabsStripState extends State<TypeTabsStrip> {
  static const _fade = 36.0;

  final _controller = ScrollController();
  bool _more = false;
  bool _before = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _update() {
    if (!_controller.hasClients) return;
    final p = _controller.position;
    final more = p.pixels < p.maxScrollExtent - 1;
    final before = p.pixels > 1;
    if (more == _more && before == _before) return;
    setState(() {
      _more = more;
      _before = before;
    });
  }

  /// A mouse wheel only scrolls vertically; send it sideways while over the tabs.
  void _wheel(PointerSignalEvent event) {
    if (event is! PointerScrollEvent || !_controller.hasClients) return;
    final p = _controller.position;
    if (p.maxScrollExtent <= 0 || event.scrollDelta.dx != 0) return;
    GestureBinding.instance.pointerSignalResolver.register(event, (e) {
      final dy = (e as PointerScrollEvent).scrollDelta.dy;
      _controller.jumpTo(math.min(p.maxScrollExtent, math.max(0.0, p.pixels + dy)));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerSignal: _wheel,
      child: NotificationListener<Notification>(
        onNotification: (n) {
          if (n is ScrollMetricsNotification || n is ScrollNotification) WidgetsBinding.instance.addPostFrameCallback((_) => _update());
          return false;
        },
        child: LayoutBuilder(
          builder: (context, box) {
            final w = box.maxWidth.isFinite && box.maxWidth > 0 ? box.maxWidth : 1.0;
            final f = math.min(_fade / w, .45);
            return ShaderMask(
              blendMode: BlendMode.dstIn,
              shaderCallback: (rect) => LinearGradient(
                colors: [
                  _before ? const Color(0x00000000) : const Color(0xFF000000),
                  const Color(0xFF000000),
                  const Color(0xFF000000),
                  _more ? const Color(0x00000000) : const Color(0xFF000000),
                ],
                stops: [0, f, 1 - f, 1],
              ).createShader(rect),
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(
                  context,
                ).copyWith(scrollbars: false, dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse, PointerDeviceKind.trackpad, PointerDeviceKind.stylus}),
                child: SingleChildScrollView(controller: _controller, scrollDirection: Axis.horizontal, child: widget.child),
              ),
            );
          },
        ),
      ),
    );
  }
}
