import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/rendering.dart';

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../landing_content.dart';
import 'landing_kit.dart';

/// What it does: a bento of five blocks on the 12-column grid (7 + 5, then 4 + 4 + 4).
/// Question banks with hover tags, Variants whose values keep changing, Marking with a stack
/// of sheets that fans out on hover, Reports with bars that grow in, and Attendance and
/// plans with a grid that fills in when it comes into view. Columns collapse on narrow screens.
class FeaturesBento extends StatelessWidget {
  const FeaturesBento({super.key, required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final b1 = _Block(index: 0, color: tk.paperRaised, border: tk.rule, builder: (h, inView) => const _Banks());
    final b2 = _Block(index: 1, color: tk.cobalt, builder: (h, inView) => const _Variants());
    final b3 = _Block(
      index: 0,
      color: tk.coralSoft,
      builder: (h, inView) => _Marking(hovered: h),
    );
    final b4 = _Block(
      index: 1,
      color: tk.mintSoft,
      builder: (h, inView) => _Reports(inView: inView),
    );
    final b5 = _Block(index: 2, color: tk.paperRaised, border: tk.rule, builder: (h, inView) => const _Plans());

    Widget row(List<(int, Widget)> cells) => _EqualHeightRow(
      gap: 20,
      flexes: [for (final (flex, _) in cells) flex],
      children: [for (final (_, cell) in cells) cell],
    );

    final List<Widget> grid;
    if (width >= 1000) {
      grid = [
        row([(7, b1), (5, b2)]),
        const SizedBox(height: 20),
        row([(4, b3), (4, b4), (4, b5)]),
      ];
    } else if (width >= 640) {
      grid = [
        row([(1, b1), (1, b2)]),
        const SizedBox(height: 20),
        row([(1, b3), (1, b4)]),
        const SizedBox(height: 20),
        b5,
      ];
    } else {
      grid = [
        for (final (i, b) in [b1, b2, b3, b4, b5].indexed) ...[if (i > 0) const SizedBox(height: 16), b],
      ];
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LandingReveal(
          child: Align(
            alignment: Alignment.centerLeft,
            child: LandingSectionHead(overline: context.t.landing.features.overline, title: context.t.landing.features.title, width: width),
          ),
        ),
        const SizedBox(height: 48),
        ...grid,
      ],
    );
  }
}

/// A row whose children share the tallest one's height. Unlike IntrinsicHeight + Row it
/// measures children by really laying them out, so a title that wraps to two lines can't
/// leave a block shorter than its content.
class _EqualHeightRow extends MultiChildRenderObjectWidget {
  const _EqualHeightRow({required this.gap, required this.flexes, required super.children});

  final double gap;
  final List<int> flexes;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderEqualHeightRow(gap, flexes);

  @override
  void updateRenderObject(BuildContext context, _RenderEqualHeightRow renderObject) {
    renderObject
      ..gap = gap
      ..flexes = flexes;
  }
}

class _RenderEqualHeightRow extends RenderBox with ContainerRenderObjectMixin<RenderBox, ContainerBoxParentData<RenderBox>>, RenderBoxContainerDefaultsMixin<RenderBox, ContainerBoxParentData<RenderBox>> {
  _RenderEqualHeightRow(this._gap, this._flexes);

  double _gap;
  List<int> _flexes;

  set gap(double v) {
    if (v == _gap) return;
    _gap = v;
    markNeedsLayout();
  }

  set flexes(List<int> v) {
    if (listEquals(v, _flexes)) return;
    _flexes = v;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! MultiChildLayoutParentData) child.parentData = MultiChildLayoutParentData();
  }

  List<double> _widths(double maxWidth) {
    final total = _flexes.fold<int>(0, (a, b) => a + b);
    final free = maxWidth - _gap * (_flexes.length - 1);
    return [for (final f in _flexes) free * f / total];
  }

  @override
  void performLayout() {
    final widths = _widths(constraints.maxWidth);
    var height = 0.0;
    var i = 0;
    for (var c = firstChild; c != null; c = childAfter(c), i++) {
      c.layout(BoxConstraints.tightFor(width: widths[i]), parentUsesSize: true);
      height = math.max(height, c.size.height);
    }
    var x = 0.0;
    i = 0;
    for (var c = firstChild; c != null; c = childAfter(c), i++) {
      if (c.size.height != height) c.layout(BoxConstraints.tight(Size(widths[i], height)), parentUsesSize: true);
      (c.parentData! as ContainerBoxParentData<RenderBox>).offset = Offset(x, 0);
      x += widths[i] + _gap;
    }
    size = constraints.constrain(Size(constraints.maxWidth, height));
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) => defaultHitTestChildren(result, position: position);

  @override
  void paint(PaintingContext context, Offset offset) => defaultPaint(context, offset);
}

/// A bento block: `radius` 24, 28px padding, at least 280px tall, lifting 4px on hover. It
/// rises in when it scrolls into view and tells its content (bars grow then).
class _Block extends StatefulWidget {
  const _Block({required this.index, required this.color, required this.builder, this.border});

  final int index;
  final Color color;
  final Color? border;
  final Widget Function(bool hovered, bool inView) builder;

  @override
  State<_Block> createState() => _BlockState();
}

class _BlockState extends State<_Block> {
  bool _inView = false;

  @override
  Widget build(BuildContext context) {
    return LandingReveal(
      index: widget.index,
      onReveal: () => setState(() => _inView = true),
      child: LandingLift(
        builder: (context, hovered) => Container(
          constraints: const BoxConstraints(minHeight: 280),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(24),
            border: widget.border == null ? null : Border.all(color: widget.border!),
          ),
          child: widget.builder(hovered, _inView),
        ),
      ),
    );
  }
}

/// Overline, Bricolage headline and the line under it, in a block's colours.
class _BlockHead extends StatelessWidget {
  const _BlockHead({required this.icon, required this.overline, required this.title, this.body, required this.accent, this.ink, this.muted});

  final IconData icon;
  final String overline;
  final String title;
  final String? body;
  final Color accent;
  final Color? ink;
  final Color? muted;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TkOverline(
          overline,
          color: accent,
          leading: Icon(icon, size: 16, color: accent),
        ),
        const SizedBox(height: 12),
        Text(title, style: TkType.display(fontSize: 28, color: ink ?? tk.ink).copyWith(height: 1.1, letterSpacing: -.56)),
        if (body != null) ...[
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Text(
              body!,
              style: TkType.sans(fontSize: 15, color: muted ?? tk.inkMuted).copyWith(height: 23 / 15),
            ),
          ),
        ],
      ],
    );
  }
}

class _Banks extends StatelessWidget {
  const _Banks();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BlockHead(
            icon: LucideIcons.library,
            overline: 'Question banks',
            title: "Every question you've ever set, ready to reuse",
            body: 'Sorted by class, chapter and difficulty. Search it, filter it, or let Zuro pick a balanced set.',
            accent: tk.cobalt,
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (name, count) in bankTags)
                LandingHover(
                  builder: (context, hovered) => AnimatedContainer(
                    duration: TkMotion.of(context, TkMotion.hover),
                    curve: TkMotion.easeOut,
                    transform: Matrix4.translationValues(0, hovered ? -2 : 0, 0),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: hovered ? tk.cobaltSoft : tk.paperSunk,
                      borderRadius: BorderRadius.circular(TkSize.radiusPill),
                      border: Border.all(color: tk.rule),
                    ),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: name,
                            style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
                          ),
                          TextSpan(
                            text: '  $count',
                            style: TkType.mono(fontSize: 14, color: tk.inkMuted),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Variants extends StatelessWidget {
  const _Variants();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    Widget variantRow(String label, List<String> values, Duration period) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: tk.onCobalt.withValues(alpha: .12), borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: TkType.sans(fontSize: 15, color: tk.onCobalt)),
          ),
          _CyclingVar(values: values, period: period),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BlockHead(
            icon: LucideIcons.copy,
            overline: 'Variants',
            title: 'Same method, fresh numbers',
            body: "Only the values change, and they're always shown, so marking stays fair.",
            accent: tk.onCobalt,
            ink: tk.onCobalt,
            muted: tk.onCobalt.withValues(alpha: .9),
          ),
          const SizedBox(height: 22),
          variantRow('Resistance', variantResistances, const Duration(milliseconds: 2400)),
          const SizedBox(height: 10),
          variantRow('Current', variantCurrents, const Duration(milliseconds: 2700)),
        ],
      ),
    );
  }
}

/// A variable that steps through [values] every [period], flipping as it changes.
class _CyclingVar extends StatefulWidget {
  const _CyclingVar({required this.values, required this.period});

  final List<String> values;
  final Duration period;

  @override
  State<_CyclingVar> createState() => _CyclingVarState();
}

class _CyclingVarState extends State<_CyclingVar> {
  Timer? _timer;
  int _k = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(widget.period, (_) {
      if (mounted) setState(() => _k = (_k + 1) % widget.values.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return VarChip(widget.values[_k], background: tk.paperRaised, foreground: tk.cobalt, minWidth: 64, padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2));
  }
}

class _Marking extends StatelessWidget {
  const _Marking({required this.hovered});

  final bool hovered;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    Matrix4 at(double deg, double dx, [double dy = 0]) => Matrix4.identity()
      ..rotateZ(deg * math.pi / 180)
      ..translateByDouble(dx, dy, 0, 1);
    final fan = [hovered ? at(-18, -34) : at(-10, -14), hovered ? at(12, 28) : at(6, 10), hovered ? at(0, 0, -10) : at(-1, 0)];
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 28, 28, 120),
          child: _BlockHead(
            icon: LucideIcons.penLine,
            overline: 'Marking',
            title: 'Zuro drafts. You decide.',
            body: 'Feedback that starts with what went right.',
            accent: tk.coralInk,
          ),
        ),
        Positioned(
          right: 24,
          bottom: -30,
          width: 150,
          height: 150,
          child: ExcludeSemantics(
            child: Stack(
              children: [
                for (final (i, m) in fan.indexed)
                  Positioned.fill(
                    child: AnimatedContainer(
                      duration: TkMotion.of(context, const Duration(milliseconds: 360)),
                      curve: TkMotion.spring,
                      transform: m,
                      transformAlignment: Alignment.center,
                      decoration: BoxDecoration(color: tk.paperRaised, borderRadius: BorderRadius.circular(12), boxShadow: TkShadow.float(context)),
                      child: CustomPaint(
                        painter: LandingRulePainter(line: tk.cobaltSoft, gap: 18, start: 17),
                        child: i < 2
                            ? null
                            : Align(
                                alignment: Alignment.topRight,
                                child: Padding(
                                  padding: const EdgeInsets.only(top: 14, right: 12),
                                  child: Transform.rotate(
                                    angle: -12 * math.pi / 180,
                                    child: Container(
                                      width: 44,
                                      height: 44,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(color: tk.coralInk, width: 2.5),
                                      ),
                                      child: Text(sheetMark, style: TkType.display(fontSize: 14, color: tk.coralInk).copyWith(height: 1)),
                                    ),
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Reports extends StatelessWidget {
  const _Reports({required this.inView});

  final bool inView;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BlockHead(icon: LucideIcons.chartColumn, overline: 'Reports', title: 'Report cards from real work', body: 'Every mark, every comment, one click.', accent: tk.mintInk),
          const SizedBox(height: 24),
          _Bars(grow: inView),
        ],
      ),
    );
  }
}

/// The report bars grow up from the floor once, 60ms apart, on the spring.
class _Bars extends StatefulWidget {
  const _Bars({required this.grow});

  final bool grow;

  @override
  State<_Bars> createState() => _BarsState();
}

class _BarsState extends State<_Bars> with SingleTickerProviderStateMixin {
  static const _stagger = 60, _each = 600;
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: _stagger * (reportBars.length - 1) + _each),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _Bars oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync() {
    if (!widget.grow || _c.isAnimating || _c.value == 1) return;
    if (TkMotion.reduced(context)) {
      _c.value = 1;
    } else {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final total = _c.duration!.inMilliseconds;
    return ExcludeSemantics(
      child: SizedBox(
        height: 90,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (final (i, h) in reportBars.indexed) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: FractionallySizedBox(
                  heightFactor: h,
                  alignment: Alignment.bottomCenter,
                  child: AnimatedBuilder(
                    animation: _c,
                    builder: (context, child) {
                      final from = i * _stagger / total, to = (i * _stagger + _each) / total;
                      final v = TkMotion.spring.transform(((_c.value - from) / (to - from)).clamp(0, 1));
                      return Transform(alignment: Alignment.bottomCenter, transform: Matrix4.diagonal3Values(1, v, 1), child: child);
                    },
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: i == reportBars.length - 1 ? tk.cobalt : tk.mintInk,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(6), bottom: Radius.circular(3)),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Plans extends StatelessWidget {
  const _Plans();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BlockHead(icon: LucideIcons.clipboardCheck, overline: 'Attendance and plans', title: 'Tomorrow, already sorted', accent: tk.cobalt),
          const SizedBox(height: 20),
          for (final (i, slot) in tomorrowPlan.indexed) ...[
            if (i > 0) const SizedBox(height: 10),
            Row(
              children: [
                SizedBox(
                  width: 54,
                  child: Text(slot.time, style: TkType.mono(fontSize: 14, color: tk.cobalt)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      style: TkType.sans(fontSize: 14, color: tk.ink),
                      children: [
                        TextSpan(
                          text: slot.className,
                          style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
                        ),
                        TextSpan(text: ' · ${slot.topic}'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 22),
          const _AttendanceGrid(),
        ],
      ),
    );
  }
}

/// A class's attendance filling in cell by cell (35ms apart) once it's 40% in view:
/// mint for present, coral-soft for late, left blank for absent.
class _AttendanceGrid extends StatefulWidget {
  const _AttendanceGrid();

  @override
  State<_AttendanceGrid> createState() => _AttendanceGridState();
}

class _AttendanceGridState extends State<_AttendanceGrid> {
  int _filled = 0;
  Timer? _timer;

  void _start() {
    if (TkMotion.reduced(context)) {
      setState(() => _filled = attendanceCells);
      return;
    }
    _timer = Timer.periodic(const Duration(milliseconds: 35), (t) {
      if (!mounted) return;
      setState(() => _filled++);
      if (_filled >= attendanceCells) t.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    Widget cell(int n) {
      final color = n >= _filled
          ? tk.paperSunk
          : switch (attendanceAt(n)) {
              AttendanceMark.present => tk.mint,
              AttendanceMark.late => tk.coralSoft,
              AttendanceMark.absent => tk.paperSunk,
            };
      // Fixed height, not AspectRatio: the bento row is an IntrinsicHeight, which can't measure
      // AspectRatio inside Expanded and left the block 31px short.
      return AnimatedContainer(
        height: 32,
        duration: TkMotion.of(context, const Duration(milliseconds: 300)),
        curve: TkMotion.easeOut,
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)),
      );
    }

    return LandingReveal(
      animate: false,
      threshold: .4,
      onReveal: _start,
      child: ExcludeSemantics(
        child: Column(
          children: [
            for (var r = 0; r < attendanceCells ~/ 10; r++) ...[
              if (r > 0) const SizedBox(height: 6),
              Row(
                children: [
                  for (var c = 0; c < 10; c++) ...[if (c > 0) const SizedBox(width: 6), Expanded(child: cell(r * 10 + c))],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
