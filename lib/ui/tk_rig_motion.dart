/// The timings of tarklo-design's `mascots/motion.html`, on the rigs' 200×200 box. Keep the two
/// in step: that page is the reference.
library;

import 'package:flutter/animation.dart';

/// One frame of a part: moved, turned, scaled or faded. [draw] is how much of a line is drawn.
class RigPose {
  const RigPose({this.dx = 0, this.dy = 0, this.turn = 0, this.sx = 1, this.sy = 1, this.skew = 0, this.opacity = 1, this.draw = 1});

  final double dx, dy;

  /// Degrees.
  final double turn, sx, sy;

  /// Degrees of vertical skew.
  final double skew;
  final double opacity, draw;

  static const rest = RigPose();

  static RigPose lerp(RigPose a, RigPose b, double t) {
    double l(double x, double y) => x + (y - x) * t;
    return RigPose(
      dx: l(a.dx, b.dx),
      dy: l(a.dy, b.dy),
      turn: l(a.turn, b.turn),
      sx: l(a.sx, b.sx),
      sy: l(a.sy, b.sy),
      skew: l(a.skew, b.skew),
      opacity: l(a.opacity, b.opacity).clamp(0, 1),
      draw: l(a.draw, b.draw).clamp(0, 1),
    );
  }

  /// This pose with [other] on top.
  RigPose operator +(RigPose other) => RigPose(
    dx: dx + other.dx,
    dy: dy + other.dy,
    turn: turn + other.turn,
    sx: sx * other.sx,
    sy: sy * other.sy,
    skew: skew + other.skew,
    opacity: opacity * other.opacity,
    draw: draw * other.draw,
  );
}

const spring = Cubic(.34, 1.56, .64, 1);
const _ease = Cubic(.42, 0, .58, 1);

/// A CSS keyframe animation. [frames] run from 0 to 1; the curve applies between each pair.
class RigAnim {
  const RigAnim(this.ms, this.frames, {this.delay = 0, this.once = false, this.curve = _ease, this.origin});

  final int ms, delay;
  final List<(double, RigPose)> frames;

  /// Plays a single time; otherwise it loops.
  final bool once;
  final Curve curve;

  /// Where it turns and scales from. Null means the middle of the part.
  final (double, double)? origin;

  /// The pose [elapsed] milliseconds into the state. Before [delay] a one-shot holds its first
  /// frame (CSS `backwards`), and a loop has not started.
  RigPose at(double elapsed) {
    var t = (elapsed - delay) / ms;
    if (t < 0) return once ? frames.first.$2 : RigPose.rest;
    t = once ? t.clamp(0, 1).toDouble() : t % 1;
    for (var i = 1; i < frames.length; i++) {
      final (end, to) = frames[i];
      if (t <= end) {
        final (start, from) = frames[i - 1];
        return RigPose.lerp(from, to, curve.transform(((t - start) / (end - start)).clamp(0, 1)));
      }
    }
    return frames.last.$2;
  }
}

const _r = RigPose.rest;

/// A loop that goes to [peak] half way and back.
RigAnim _there(int ms, RigPose peak, {int delay = 0, (double, double)? origin}) => RigAnim(ms, [(0, _r), (.5, peak), (1, _r)], delay: delay, origin: origin);

/// A loop between two poses, there and back.
RigAnim _swing(int ms, RigPose from, RigPose to, {(double, double)? origin}) => RigAnim(ms, [(0, from), (.5, to), (1, from)], origin: origin);

RigAnim _pop(int delay, {(double, double)? origin}) => RigAnim(460, const [(0, RigPose(sx: 0, sy: 0, opacity: 0)), (1, _r)], delay: delay, once: true, curve: spring, origin: origin);

RigAnim _think(int delay) => RigAnim(1200, const [(0, RigPose(sx: .8, sy: .8, opacity: .3)), (.5, _r), (1, RigPose(sx: .8, sy: .8, opacity: .3))], delay: delay);

const _folioChar = (100.0, 176.0);
const _doodleChar = (100.0, 186.0);

/// Which parts a state shows (`p-<name>` groups in the rig).
const rigParts = <String, Map<String, String>>{
  'folio': {
    'ready': 'shadow back pencil arm-l arm-r-wave front specs eyes glint cheeks mouth spark',
    'waiting': 'shadow back pencil arm-l arm-r-page front specs eyes-side cheeks mouth-flat',
    'processing': 'shadow back pencil arm-l arm-r-down front specs eyes-up cheeks mouth-flat dots',
    'working': 'shadow fan back pencil arm-l-stylus arm-r-stamp front specs eyes-down cheeks mouth-flat',
    'done': 'shadow back pencil arm-l arm-r-stamp front specs eyes-happy cheeks mouth-happy tick spark',
  },
  'doodle': {
    'ready': 'shadow arm-l-hip cone body cap scarf eyes cheeks mouth arm-r-wave',
    'waiting': 'shadow notebook loops note arm-l-hip cone body cap scarf brows-up eyes-side cheeks mouth-soft arm-r-down',
    'processing': 'shadow qmark dots arm-l-cheek cone body cap scarf brows eyes-up cheeks mouth-o arm-r-glass',
    'working': 'shadow notebook trail arm-l-hip cone body cap scarf brows-focus eyes-down cheeks mouth-focus sweat arm-r-pump',
    'done': 'shadow stars arm-l-up cone body cap scarf eyes-happy cheeks mouth-grin arm-r-thumb',
  },
};

/// The pose a character settles into for a state, reached on a spring.
RigPose rigStance(String who, String state) => switch ((who, state)) {
  ('folio', 'waiting') => const RigPose(turn: 3),
  ('folio', 'processing') => const RigPose(dy: -3),
  _ => RigPose.rest,
};

(double, double) rigStanceOrigin(String who) => who == 'folio' ? _folioChar : _doodleChar;

/// The loops and one-shots that part [name] (one class of a rig group) plays in [state].
List<RigAnim> rigAnims(String who, String state, Set<String> classes) {
  bool has(String c) => classes.contains(c);
  // The number in `t2`, `f0`, `s4`; not the `st` or `fp` the part is also called.
  int nth(String prefix) {
    for (final c in classes) {
      final n = c.startsWith(prefix) ? int.tryParse(c.substring(prefix.length)) : null;
      if (n != null) return n;
    }
    return 0;
  }

  final out = <RigAnim>[];
  if (has('eyes')) out.add(const RigAnim(4600, [(0, _r), (.94, _r), (.97, RigPose(sy: .1)), (1, _r)]));

  if (who == 'folio') {
    if (has('char')) {
      if (state == 'ready') out.add(_there(3200, const RigPose(sx: 1.012, sy: 1.02), origin: _folioChar));
      if (state == 'waiting') out.add(_there(4000, const RigPose(dy: -2)));
      if (state == 'done') out.add(const RigAnim(520, [(0, _r), (.4, RigPose(dy: -8)), (1, _r)], once: true, curve: spring, origin: _folioChar));
    }
    if (has('arw') && state == 'ready') out.add(_swing(2800, const RigPose(turn: -6), const RigPose(turn: 10), origin: (150, 112)));
    if (has('spark') && (state == 'ready' || state == 'done')) out.add(_there(2400, const RigPose(sx: 1.25, sy: 1.25, turn: 20), origin: (20, 30)));
    if (has('glint')) {
      out.add(
        state == 'ready'
            ? const RigAnim(3600, [(0, RigPose(opacity: 0)), (.7, RigPose(opacity: 0)), (.8, _r), (1, RigPose(opacity: 0))])
            : const RigAnim(1000, [(0, RigPose(opacity: 0)), (1, RigPose(opacity: 0))]),
      );
    }
    if (has('held') && state == 'waiting') out.add(_there(2600, const RigPose(dx: 2, dy: -3, turn: -3), origin: (178, 78)));
    if (has('tab') && state == 'processing') {
      out.add(RigAnim(1200, const [(0, _r), (.3, RigPose(dx: 5)), (.6, _r), (1, _r)], delay: 120 * nth('t')));
    }
    if (has('fp') && state == 'working') {
      final i = nth('f');
      // The fan opens from closed (each page's own angle, undone), then flutters.
      out
        ..add(RigAnim(420, [(0, RigPose(turn: -_fanAngle(i), sx: .7, sy: .7, opacity: 0)), (1, _r)], delay: 40 * i, once: true, curve: spring, origin: (100, 118)))
        ..add(_there(1600, const RigPose(turn: 3), delay: 420 + 40 * i, origin: (100, 118)));
    }
    if (has('stylus') && state == 'working') {
      out.add(
        const RigAnim(2400, [
          (0, _r),
          (.2, RigPose(turn: 5, dx: 1, dy: 2)),
          (.45, RigPose(turn: 3, dx: -4, dy: 3)),
          (.6, RigPose(turn: 5, dx: 1, dy: 2)),
          (.8, _r),
          (1, _r),
        ], origin: (20, 90)),
      );
    }
    if (has('stamp') && state == 'working') out.add(const RigAnim(2400, [(0, _r), (.15, RigPose(dy: 8)), (.3, _r), (1, _r)], delay: 1200));
    if (has('stamp') && state == 'done') out.add(const RigAnim(520, [(0, _r), (.4, RigPose(dy: 12)), (1, _r)], once: true));
    if (has('tick') && state == 'done') out.add(_pop(260, origin: (176, 116)));
  } else {
    if (has('char')) {
      if (state == 'ready') out.add(_there(1600, const RigPose(dy: -5)));
      if (state == 'waiting') out.add(_swing(3200, const RigPose(dx: -3, turn: -2), const RigPose(dx: 4, turn: 2), origin: _doodleChar));
      if (state == 'working') out.add(_swing(1600, const RigPose(dx: -16, turn: -6), const RigPose(dx: 16, turn: 8), origin: _doodleChar));
      if (state == 'done') {
        out.add(const RigAnim(620, [(0, _r), (.3, RigPose(dy: -18, sx: .98, sy: 1.04)), (.6, RigPose(sx: 1.05, sy: .94)), (1, _r)], once: true, curve: spring, origin: _doodleChar));
      }
    }
    if (has('beanie') && (state == 'ready' || state == 'working')) {
      out.add(_swing(state == 'ready' ? 1600 : 500, const RigPose(turn: -4), const RigPose(turn: 5), origin: (100, 72)));
    }
    if (has('arw') && state == 'ready') out.add(_swing(1400, const RigPose(turn: -6), const RigPose(turn: 10), origin: (126, 116)));
    if (has('tail')) out.add(_there(state == 'working' ? 600 : 2200, const RigPose(skew: 6, turn: 4), origin: (75, 94)));
    if (has('loops') && state == 'waiting') out.add(const RigAnim(3200, [(0, RigPose(draw: 0)), (.75, _r), (1, _r)]));
    if (has('note') && state == 'waiting') {
      out.add(const RigAnim(2400, [(0, RigPose(dy: 6, turn: -8, opacity: 0)), (.25, RigPose(dx: 1.5, dy: 1)), (1, RigPose(dx: 6, dy: -14, turn: 10, opacity: 0))], curve: Curves.easeOut));
    }
    if (has('glass') && state == 'processing') out.add(_swing(1800, const RigPose(turn: -8), const RigPose(turn: 12, dx: -4, dy: 2), origin: (150, 94)));
    if (has('qmark') && state == 'processing') out.add(_there(1600, const RigPose(dy: -6, turn: -6), origin: (43, 46)));
    if (has('trail') && state == 'working') out.add(const RigAnim(1600, [(0, RigPose(draw: 0)), (.7, _r), (1, _r)]));
    if (has('tstar') && state == 'working') {
      out.add(
        RigAnim(1600, const [
          (0, RigPose(sx: 0, sy: 0)),
          (.4, RigPose(sx: 0, sy: 0)),
          (.6, RigPose(sx: 1.2, sy: 1.2)),
          (1, _r),
        ], delay: has('t2') ? 800 : 0),
      );
    }
    if (has('st') && state == 'done') out.add(_pop(80 * (nth('s') - 1)));
    if (has('sweat') && state == 'working') {
      out.add(
        const RigAnim(
          1600,
          [(0, RigPose(dy: -2, opacity: 0)), (.2, _r), (.8, RigPose(dx: 3, dy: 9)), (1, RigPose(dx: 4, dy: 12, opacity: 0))],
          curve: Curves.easeIn,
          origin: (134, 90),
        ),
      );
    }
    if (has('arp') && state == 'working') out.add(_swing(800, const RigPose(turn: -6), const RigPose(turn: 10), origin: (126, 120)));
    if (has('art') && state == 'done') {
      out.add(const RigAnim(900, [(0, _r), (.3, RigPose(turn: -12)), (.6, RigPose(turn: 4)), (1, _r)], once: true, curve: spring, origin: (126, 114)));
    }
  }
  if (has('dot') && state == 'processing') out.add(_think(200 * nth('d')));
  return out;
}

/// The angle of each page of Folio's fan, as the rig draws it.
double _fanAngle(int i) => const [-62.0, -38.0, -14.0, 12.0, 36.0, 60.0][i.clamp(0, 5)];
