import 'dart:ui' show PathMetric;

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../i18n/app_locale.dart';
import '../theme/tarklo_theme.dart';
import 'tk_motion.dart';
import 'tk_overlays.dart';

/// Pen tones for pills, avatars and soft blocks.
enum TkTone { neutral, cobalt, coral, marigold, mint, danger }

extension TkToneColors on TkTone {
  /// Soft ground (for pills and soft blocks).
  Color soft(TarkloColors tk) => switch (this) {
    TkTone.neutral => tk.paperSunk,
    TkTone.cobalt => tk.actionSoft,
    TkTone.coral => tk.coralSoft,
    TkTone.marigold => tk.marigoldSoft,
    TkTone.mint => tk.mintSoft,
    TkTone.danger => tk.dangerSoft,
  };

  /// Text on the soft ground.
  Color ink(TarkloColors tk) => switch (this) {
    TkTone.neutral => tk.ink,
    TkTone.cobalt => tk.actionInk,
    TkTone.coral => tk.coralInk,
    TkTone.marigold => tk.marigoldInk,
    TkTone.mint => tk.mintInk,
    TkTone.danger => tk.danger,
  };

  /// Solid fill and the text that sits on it.
  (Color, Color) fill(TarkloColors tk) => switch (this) {
    TkTone.neutral => (tk.paperSunk, tk.ink),
    TkTone.cobalt => (tk.action, tk.onAction),
    TkTone.coral => (tk.coral, tk.onCoral),
    TkTone.marigold => (tk.marigold, tk.onMarigold),
    TkTone.mint => (tk.mint, tk.onMint),
    TkTone.danger => (tk.danger, tk.onCobalt),
  };
}

/// A small status pill: icon plus word ("To mark", "Ready", "Draft").
class TkPill extends StatelessWidget {
  const TkPill({super.key, required this.label, this.icon, this.tone = TkTone.neutral, this.mono = false});

  final String label;
  final IconData? icon;
  final TkTone tone;
  final bool mono;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final fg = tone.ink(tk);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(color: tone.soft(tk), borderRadius: BorderRadius.circular(TkSize.radiusPill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 13, color: fg), const SizedBox(width: 5)],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: mono ? TkType.mono(fontSize: 12, fontWeight: FontWeight.w700, color: fg) : TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

/// The "Soon" tag for something that is planned but not built: a paper-sunk pill with a dashed
/// outline, so it reads as unfinished rather than broken.
class TkSoonPill extends StatelessWidget {
  const TkSoonPill({super.key, this.label});

  /// Defaults to "Soon" in the language showing.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return CustomPaint(
      painter: _DashedPillPainter(color: tk.ruleStrong, fill: tk.paperSunk),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
        child: Text(
          label ?? context.t.common.ui.soon,
          style: TkType.sans(fontSize: 11, fontWeight: FontWeight.w600, color: tk.ink),
        ),
      ),
    );
  }
}

class _DashedPillPainter extends CustomPainter {
  _DashedPillPainter({required this.color, required this.fill});

  final Color color, fill;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(size.height / 2));
    canvas.drawRRect(rect, Paint()..color = fill);
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = color;
    final path = Path()..addRRect(rect.deflate(.5));
    for (final PathMetric metric in path.computeMetrics()) {
      for (double d = 0; d < metric.length; d += 5) {
        canvas.drawPath(metric.extractPath(d, (d + 3).clamp(0, metric.length)), line);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedPillPainter old) => old.color != color || old.fill != fill;
}

/// A muted tag ("board exam", "numericals").
class TkTag extends StatelessWidget {
  const TkTag(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
      child: Text(label, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
    );
  }
}

/// A cobalt-soft chip with a remove button (tags being typed, context chips). Pops in.
class TkRemovableChip extends StatelessWidget {
  const TkRemovableChip({super.key, required this.label, this.onRemove, this.icon});

  final String label;
  final VoidCallback? onRemove;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: TkMotion.reduced(context) ? 1 : .6, end: 1),
      duration: TkMotion.of(context, const Duration(milliseconds: 260)),
      curve: TkMotion.spring,
      builder: (context, v, child) => Transform.scale(scale: v, child: child),
      child: Container(
        padding: EdgeInsets.fromLTRB(icon == null ? 10 : 8, 4, onRemove == null ? 10 : 6, 4),
        decoration: BoxDecoration(color: tk.actionSoft, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[Icon(icon, size: 13, color: tk.actionInk), const SizedBox(width: 4)],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: tk.actionInk),
              ),
            ),
            if (onRemove != null) ...[
              const SizedBox(width: 4),
              TkPressable(
                onTap: onRemove,
                semanticLabel: context.t.common.ui.remove(label: label),
                pressScale: .9,
                builder: (context, s) => Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(color: s.hovered ? tk.action.withValues(alpha: .15) : Colors.transparent, shape: BoxShape.circle),
                  child: Icon(LucideIcons.x, size: 12, color: tk.actionInk),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A selectable chip (due date presets, filters). Selected = cobalt-soft with cobalt text.
/// Hover lifts 2px.
class TkChoiceChip extends StatelessWidget {
  const TkChoiceChip({super.key, required this.label, required this.selected, required this.onTap, this.icon, this.trailing});

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: label,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        curve: TkMotion.easeOut,
        transform: Matrix4.translationValues(0, s.hovered && !selected ? -2 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? tk.actionSoft : tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: selected ? tk.actionInk : (s.hovered ? tk.ruleStrong : tk.rule), width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[Icon(icon, size: 16, color: selected ? tk.actionInk : tk.inkMuted), const SizedBox(width: 6)],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 14, fontWeight: selected ? FontWeight.w600 : FontWeight.w500, color: selected ? tk.actionInk : tk.ink),
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 6), trailing!],
          ],
        ),
      ),
    );
  }
}

/// Initials in a pen-coloured disc. The colour is stable per [seed] (a user id or name), so a
/// class reads as a bright, mixed room.
class TkAvatar extends StatelessWidget {
  const TkAvatar({super.key, required this.initials, this.seed, this.size = 34, this.tone, this.ring = false});

  final String initials;
  final String? seed;
  final double size;
  final TkTone? tone;

  /// A paper ring, for overlapping face stacks.
  final bool ring;

  static const _tones = [TkTone.cobalt, TkTone.marigold, TkTone.mint, TkTone.coral];

  static TkTone toneFor(String seed) {
    var h = 0;
    for (final c in seed.codeUnits) {
      h = (h * 31 + c) & 0x7fffffff;
    }
    return _tones[h % _tones.length];
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final (bg, fg) = (tone ?? toneFor(seed ?? initials)).fill(tk);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
        border: ring ? Border.all(color: tk.paperRaised, width: 2) : null,
      ),
      child: Text(
        initials,
        style: TkType.sans(fontSize: size * .36, fontWeight: FontWeight.w700, color: fg),
        maxLines: 1,
      ),
    );
  }
}

/// One person in a face stack; [seed] picks the disc's colour.
typedef TkPerson = ({String initials, String seed, String name});

/// Overlapping avatars. Beyond [max], a "+N" chip opens the full list.
class TkFaceStack extends StatelessWidget {
  const TkFaceStack({super.key, required this.people, this.total, this.loadAll, this.max = 4, this.size = 28});

  final List<TkPerson> people;

  /// How many there are in all, when [people] is only a preview of them.
  final int? total;

  /// Fetches everyone for the "+N" list, when [people] is only a preview of them.
  final Future<List<TkPerson>> Function()? loadAll;
  final int max;
  final double size;

  /// How far apart the discs sit. Any closer and the next disc covers the initials.
  static const spacing = .8;

  @override
  Widget build(BuildContext context) {
    final shown = people.take(max).toList();
    final all = total ?? people.length;
    final extra = all - shown.length;
    final step = size * spacing;
    final count = shown.length + (extra > 0 ? 1 : 0);
    return SizedBox(
      height: size,
      width: count == 0 ? 0 : size + step * (count - 1),
      child: Stack(
        children: [
          for (var i = 0; i < shown.length; i++)
            Positioned(
              left: step * i,
              child: TkAvatar(initials: shown[i].initials, seed: shown[i].seed, size: size, ring: true),
            ),
          if (extra > 0)
            Positioned(
              left: step * shown.length,
              child: TkMoreChip(
                extra: extra,
                size: size,
                onTap: () => showTkPeople(context, load: loadAll ?? () async => people, total: all),
              ),
            ),
        ],
      ),
    );
  }
}

/// The "+N" disc at the end of a face stack.
class TkMoreChip extends StatelessWidget {
  const TkMoreChip({super.key, required this.extra, required this.size, required this.onTap});

  final int extra;
  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: context.t.common.ui.morePeople(n: extra),
      builder: (context, s) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: s.hovered ? tk.ink : tk.paperSunk,
          shape: BoxShape.circle,
          border: Border.all(color: tk.paperRaised, width: 2),
        ),
        child: Text(
          '+$extra',
          style: TkType.mono(fontSize: size * .34, fontWeight: FontWeight.w700, color: s.hovered ? tk.paper : tk.inkMuted),
        ),
      ),
    );
  }
}

/// Question type, from the brand book's icon map.
abstract final class TkQuestionTypes {
  static IconData icon(String wire) => switch (wire) {
    'mcq' => LucideIcons.circleDot,
    'msq' => LucideIcons.squareCheck,
    'nat' => LucideIcons.hash,
    'fill_blank' => LucideIcons.textCursorInput,
    'match' => LucideIcons.gitCompareArrows,
    'ordering' => LucideIcons.listOrdered,
    'group' => LucideIcons.layers,
    _ => LucideIcons.alignLeft,
  };

  /// The short name in the language showing now ("Numerical", "Blanks").
  static String label(String wire) {
    final l = t.common.enums.typeShort;
    return switch (wire) {
      'mcq' => l.mcq,
      'msq' => l.msq,
      'nat' => l.nat,
      'fill_blank' => l.fillBlank,
      'match' => l.match,
      'ordering' => l.ordering,
      'group' => l.group,
      _ => l.subjective,
    };
  }
}

/// A question type label with its icon ("MCQ", "Numerical").
class TkTypeBadge extends StatelessWidget {
  const TkTypeBadge(this.wire, {super.key});

  /// mcq, msq, nat or subjective.
  final String wire;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(TkQuestionTypes.icon(wire), size: 14, color: tk.inkMuted),
        const SizedBox(width: 5),
        Text(
          TkQuestionTypes.label(wire),
          style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: tk.inkMuted),
        ),
      ],
    );
  }
}

/// Difficulty as a word with a pen-coloured dot: easy = mint, medium = marigold, hard = coral.
class TkDifficulty extends StatelessWidget {
  const TkDifficulty(this.difficulty, {super.key});

  final String difficulty;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final d = difficulty.toLowerCase();
    if (d.isEmpty) return const SizedBox.shrink();
    final color = switch (d) {
      'easy' => tk.mint,
      'medium' => tk.marigold,
      _ => tk.coral,
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          _word(context, d),
          style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w500, color: tk.inkMuted),
        ),
      ],
    );
  }

  /// Easy, Medium and Hard in the language showing; any other word is shown as it came, capitalised.
  static String _word(BuildContext context, String d) {
    final l = context.t.common.enums.difficulty;
    return switch (d) {
      'easy' => l.easy,
      'medium' => l.medium,
      'hard' => l.hard,
      _ => '${d[0].toUpperCase()}${d.substring(1)}',
    };
  }
}
