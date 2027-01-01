/// Plays a mascot rig from `assets/brand/mascots/rigs.json` (written by tarklo-design's
/// `scripts/export_rigs.py`): each moving part is its own picture, posed every frame.
library;

import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'tk_rig_motion.dart';

const rigAsset = 'assets/brand/mascots/rigs.json';

/// A picture, or a group of nodes that moves as one.
class RigNode {
  RigNode._({this.svg, this.classes = const {}, this.centre = (100, 100), this.reach = (0, 200), this.transform, this.children = const []});

  factory RigNode.fromJson(Map<String, dynamic> j) {
    final s = j['s'] as String?;
    if (s != null) return RigNode._(svg: '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 200 200">$s</svg>');
    final o = j['o'] as List?, b = j['b'] as List?;
    return RigNode._(
      classes: {...((j['k'] as String?) ?? '').split(' ').where((c) => c.isNotEmpty)},
      centre: o == null ? (100, 100) : ((o[0] as num).toDouble(), (o[1] as num).toDouble()),
      reach: b == null ? (0, 200) : ((b[0] as num).toDouble(), (b[1] as num).toDouble()),
      transform: _rotation(j['t'] as String?),
      children: [for (final c in j['c'] as List) RigNode.fromJson(c as Map<String, dynamic>)],
    );
  }

  final String? svg;
  final Set<String> classes;
  final (double, double) centre;

  /// Leftmost and rightmost point, for lines that draw themselves.
  final (double, double) reach;

  /// A fixed `rotate(a cx cy)` the part is drawn with.
  final ({double turn, double x, double y})? transform;
  final List<RigNode> children;

  /// The `p-<name>` of a part that only some states show.
  late final String? part = classes.contains('p') ? classes.firstWhere((c) => c.startsWith('p-'), orElse: () => 'p-').substring(2) : null;

  /// Built once, so posing a part never re-reads its picture.
  late final Widget picture = SvgPicture.string(svg!, excludeFromSemantics: true);

  static ({double turn, double x, double y})? _rotation(String? t) {
    if (t == null) return null;
    final m = RegExp(r'^rotate\(\s*(-?[\d.]+)[ ,]+(-?[\d.]+)[ ,]+(-?[\d.]+)\s*\)$').firstMatch(t);
    assert(m != null, 'rigs only use rotate(a cx cy), not $t');
    if (m == null) return null;
    return (turn: double.parse(m[1]!), x: double.parse(m[2]!), y: double.parse(m[3]!));
  }
}

/// The rigs, read once. [peek] is null until [load] finishes.
class TkRigs {
  static Map<String, List<RigNode>>? _rigs;
  static Future<void>? _loading;

  static List<RigNode>? peek(String who, {required bool evening}) => _rigs?['${evening ? 'evening' : 'day'}/$who'];

  static Future<void> load([AssetBundle? bundle]) => _loading ??= () async {
    try {
      // Not loadString: for a file this size it decodes on another isolate, which tests never pump.
      final data = await (bundle ?? rootBundle).load(rigAsset);
      final json = jsonDecode(utf8.decode(Uint8List.sublistView(data))) as Map<String, dynamic>;
      _rigs = {
        for (final theme in json.entries)
          for (final who in (theme.value as Map<String, dynamic>).entries) '${theme.key}/${who.key}': [for (final n in who.value as List) RigNode.fromJson(n as Map<String, dynamic>)],
      };
    } catch (e, s) {
      _loading = null;
      FlutterError.reportError(FlutterErrorDetails(exception: e, stack: s, library: 'tk_rig'));
    }
  }();
}

/// [who] (`folio` or `doodle`) acting out [state]. Until the rig has loaded it shows [still].
class TkRig extends StatefulWidget {
  const TkRig({super.key, required this.who, required this.state, required this.size, required this.evening, required this.still, this.workingLimit});

  final String who;
  final String state;
  final double size;
  final bool evening;
  final Widget still;

  /// After this long in `working`, the loops run at half speed.
  final Duration? workingLimit;

  @override
  State<TkRig> createState() => _TkRigState();
}

class _TkRigState extends State<TkRig> with SingleTickerProviderStateMixin {
  static const _fadeMs = 200.0, _handMs = 220.0, _stanceMs = 460.0, _doneMs = 1600.0;

  late final Ticker _ticker = createTicker(_tick);

  /// Milliseconds since the state began.
  final ValueNotifier<double> _elapsed = ValueNotifier(0);
  late String _from = widget.state;
  bool _changed = false;
  bool _still = false;

  @override
  void initState() {
    super.initState();
    if (TkRigs.peek(widget.who, evening: widget.evening) == null) {
      TkRigs.load().then((_) {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (still != _still || !_ticker.isActive) {
      _still = still;
      _restart();
    }
  }

  @override
  void didUpdateWidget(TkRig old) {
    super.didUpdateWidget(old);
    if (old.state != widget.state) {
      _from = old.state;
      _changed = true;
      _restart();
    }
  }

  void _restart() {
    _ticker.stop();
    _elapsed.value = 0;
    // With reduced motion only the cross-fade runs, and only after a change.
    if (!_still || _changed) _ticker.start();
  }

  void _tick(Duration d) {
    final ms = d.inMicroseconds / 1000;
    _elapsed.value = ms;
    if ((_still && ms >= _fadeMs) || (widget.state == 'done' && ms >= _doneMs)) _ticker.stop();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _elapsed.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nodes = TkRigs.peek(widget.who, evening: widget.evening);
    if (nodes == null) return widget.still;
    return SizedBox.square(
      dimension: widget.size,
      child: ValueListenableBuilder(valueListenable: _elapsed, builder: (context, ms, _) => _layers(nodes, ms)),
    );
  }

  Widget _layers(List<RigNode> nodes, double ms) => Stack(fit: StackFit.expand, clipBehavior: Clip.none, children: [for (final n in nodes) ?_node(n, ms)]);

  Widget? _node(RigNode node, double ms) {
    if (node.svg != null) return node.picture;

    var opacity = 1.0;
    final part = node.part;
    if (part != null) {
      bool shown(String state) => rigParts[widget.who]![state]!.split(' ').contains(part);
      final now = shown(widget.state) ? 1.0 : 0.0;
      final before = _changed ? (shown(_from) ? 1.0 : 0.0) : now;
      opacity = before + (now - before) * (ms / _fadeMs).clamp(0, 1);
      if (opacity == 0) return null;
    }

    Widget child = _layers(node.children, ms);
    final fixed = node.transform;
    if (fixed != null) child = _posed(child, RigPose(turn: fixed.turn), (fixed.x, fixed.y));

    var draw = 1.0;
    if (!_still) {
      final pace = widget.state == 'working' && widget.workingLimit != null ? widget.workingLimit!.inMilliseconds : null;
      final t = pace != null && ms > pace ? pace + (ms - pace) / 2 : ms;
      for (final a in rigAnims(widget.who, widget.state, node.classes)) {
        final pose = a.at(t);
        opacity *= pose.opacity;
        draw *= pose.draw;
        child = _posed(child, pose, a.origin ?? node.centre);
      }
    }

    if (node.classes.contains('char')) child = _character(child, ms);
    if (node.classes.contains('eyes') && _changed && !_still && ms < _handMs) {
      child = _posed(child, RigPose(sy: 1 - .9 * math.sin(ms / _handMs * math.pi)), node.centre);
    }
    if (draw < 1) {
      final (left, right) = node.reach;
      child = ClipRect(clipper: _Reveal((left + (right - left) * draw) / 200), child: child);
    }
    return opacity >= 1 ? child : Opacity(opacity: opacity.clamp(0, 1), child: child);
  }

  /// The stance travels on a spring, and every change squashes from the base.
  Widget _character(Widget child, double ms) {
    final to = rigStance(widget.who, widget.state);
    final from = _changed ? rigStance(widget.who, _from) : to;
    var pose = _still ? to : RigPose.lerp(from, to, spring.transform((ms / _stanceMs).clamp(0, 1)));
    if (_changed && !_still && ms < _handMs) {
      final h = math.sin(ms / _handMs * math.pi);
      pose = pose + RigPose(sx: 1 + .06 * h, sy: 1 - .08 * h);
    }
    return _posed(child, pose, rigStanceOrigin(widget.who));
  }

  Widget _posed(Widget child, RigPose p, (double, double) origin) {
    final k = widget.size / 200;
    final m = Matrix4.translationValues((origin.$1 + p.dx) * k, (origin.$2 + p.dy) * k, 0)
      ..rotateZ(p.turn * math.pi / 180)
      ..multiply(Matrix4.skewY(p.skew * math.pi / 180))
      ..multiply(Matrix4.diagonal3Values(p.sx, p.sy, 1))
      ..multiply(Matrix4.translationValues(-origin.$1 * k, -origin.$2 * k, 0));
    return Transform(transform: m, child: child);
  }
}

class _Reveal extends CustomClipper<Rect> {
  const _Reveal(this.fraction);
  final double fraction;

  @override
  Rect getClip(Size size) => Rect.fromLTRB(-size.width, -size.height, size.width * fraction, size.height * 2);

  @override
  bool shouldReclip(_Reveal old) => old.fraction != fraction;
}
