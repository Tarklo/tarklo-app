// Small pieces shared by the Question banks screen: the type-mix and difficulty bars, the
// question text with variables and search highlights, the difficulty pill and the checkbox.

import 'package:flutter/foundation.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../ui/ui.dart';
import '../state/bank_logic.dart';

/// Spans for [valueRuns]: the text runs as they are, the values in [valueStyle].
List<InlineSpan> runSpans(List<(String, bool)> runs, TextStyle valueStyle) => [for (final (text, isValue) in runs) TextSpan(text: text, style: isValue ? valueStyle : null)];

/// The pen colour for each question type, shared by the mix bars and the legend.
Color typeColor(TarkloColors tk, ItemType type) => switch (type) {
  QuestionType.mcq => tk.cobalt,
  QuestionType.msq => tk.inkMuted,
  QuestionType.nat => tk.mintInk,
  QuestionType.subjective => tk.coral,
  QuestionType.fillBlank => Color.lerp(tk.cobalt, tk.paperRaised, .5)!,
  QuestionType.match => tk.ink,
  QuestionType.ordering => tk.ruleStrong,
  GroupItemType.group => Color.lerp(tk.paperRaised, tk.coral, .45)!,
};

/// A segmented bar whose parts grow to their share (500ms ease-out), with 2px gaps between them.
class SegmentBar extends StatefulWidget {
  const SegmentBar({super.key, required this.parts, this.height = 6});

  /// (count, colour) pairs.
  final List<(int, Color)> parts;
  final double height;

  @override
  State<SegmentBar> createState() => _SegmentBarState();
}

class _SegmentBarState extends State<SegmentBar> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
  List<double> _from = const [];
  List<double> _to = const [];

  List<double> _shares() {
    final total = widget.parts.fold<int>(0, (n, p) => n + p.$1);
    return [for (final p in widget.parts) total == 0 ? 0.0 : p.$1 / total];
  }

  List<double> _now() {
    final t = TkMotion.easeOut.transform(_c.value);
    return [for (var i = 0; i < _to.length; i++) (i < _from.length ? _from[i] : 0.0) * (1 - t) + _to[i] * t];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_to.isEmpty) {
      _to = _shares();
      _from = List.filled(_to.length, 0.0);
      _start();
    }
  }

  @override
  void didUpdateWidget(covariant SegmentBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    final next = _shares();
    if (!listEquals(next, _to)) {
      _from = _now();
      _to = next;
      _start();
    }
  }

  void _start() {
    if (TkMotion.reduced(context)) {
      _c.value = 1;
    } else {
      _c.forward(from: 0);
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
    return ClipRRect(
      borderRadius: BorderRadius.circular(TkSize.radiusPill),
      child: SizedBox(
        height: widget.height,
        width: double.infinity,
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => CustomPaint(painter: _SegmentPainter(_now(), [for (final p in widget.parts) p.$2], tk.paperSunk)),
        ),
      ),
    );
  }
}

class _SegmentPainter extends CustomPainter {
  _SegmentPainter(this.shares, this.colors, this.track);

  final List<double> shares;
  final List<Color> colors;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = track);
    var x = 0.0;
    final last = shares.lastIndexWhere((s) => s * size.width >= .5);
    for (var i = 0; i < shares.length; i++) {
      final w = shares[i] * size.width;
      if (w < .5) continue;
      final gap = i == last ? 0.0 : 2.0;
      if (w - gap > 0) canvas.drawRect(Rect.fromLTWH(x, 0, w - gap, size.height), Paint()..color = colors[i]);
      x += w;
    }
  }

  @override
  bool shouldRepaint(covariant _SegmentPainter old) => !listEquals(old.shares, shares) || !listEquals(old.colors, colors) || old.track != track;
}

/// Each type's share of a bank, groups included.
class MixBar extends StatelessWidget {
  const MixBar({super.key, required this.mix, this.height = 6});

  final TypeMix mix;
  final double height;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return SegmentBar(height: height, parts: [for (final t in ItemType.values) (mix.count(t), typeColor(tk, t))]);
  }
}

/// The question text: [query] hits on marigold-soft, variables as `value` chips in cobalt on
/// cobalt-soft, and with [blanks] each `{{n}}` as a "(n) ______" blank (or [blankAnswers]).
class QuestionText extends StatelessWidget {
  const QuestionText({
    super.key,
    required this.text,
    this.hasVariables = false,
    this.values,
    this.query = '',
    this.fontSize = 15.5,
    this.height = 24,
    this.blanks = false,
    this.blankAnswers,
  });

  final String text;
  final bool hasVariables;
  final bool blanks;

  /// Shown in the blanks instead of "(n) ______", by blank number.
  final Map<int, String>? blankAnswers;
  final Map<String, String>? values;
  final String query;
  final double fontSize;
  final double height;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final base = TkType.sans(fontSize: fontSize, color: tk.ink).copyWith(height: height / fontSize);
    final segments = questionSegments(text, hasVariables: hasVariables, values: values, query: query, blanks: blanks);
    return Text.rich(
      TextSpan(
        style: base,
        children: [
          for (final s in segments)
            switch (s.kind) {
              SegmentKind.plain => TextSpan(text: s.text),
              SegmentKind.match => TextSpan(
                text: s.text,
                style: TextStyle(backgroundColor: tk.marigoldSoft),
              ),
              SegmentKind.variable => WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: VariableChip(s.text, fontSize: fontSize * .9),
              ),
              SegmentKind.blank => WidgetSpan(alignment: PlaceholderAlignment.middle, child: BlankChip(blankAnswers?[int.tryParse(s.text)] ?? '(${s.text}) ______')),
            },
        ],
      ),
    );
  }
}

/// A template variable: mono, cobalt on cobalt-soft.
class VariableChip extends StatelessWidget {
  const VariableChip(this.text, {super.key, this.fontSize = 14});

  final String text;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 1),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(color: tk.cobaltSoft, borderRadius: BorderRadius.circular(6)),
      child: Text(
        text,
        style: TkType.mono(fontSize: fontSize, color: tk.cobalt),
      ),
    );
  }
}

/// A blank in a fill-in-the-blanks sentence: mono, cobalt on cobalt-soft.
class BlankChip extends StatelessWidget {
  const BlankChip(this.text, {super.key, this.fontSize = 12});

  final String text;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 1),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
      decoration: BoxDecoration(color: tk.cobaltSoft, borderRadius: BorderRadius.circular(6)),
      child: Text(
        text,
        style: TkType.mono(fontSize: fontSize, fontWeight: FontWeight.w600, color: tk.cobalt),
      ),
    );
  }
}

/// A small mono key in a 20px rounded square (option letters, List I/II keys, order numbers).
class KeySquare extends StatelessWidget {
  const KeySquare(this.text, {super.key, this.background, this.color});

  final String text;
  final Color? background;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      constraints: const BoxConstraints(minWidth: 20),
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 3),
      alignment: Alignment.center,
      decoration: BoxDecoration(color: background ?? tk.paperSunk, borderRadius: BorderRadius.circular(6)),
      child: Text(
        text,
        style: TkType.mono(fontSize: 12, fontWeight: FontWeight.w600, color: color ?? tk.ink),
      ),
    );
  }
}

/// Text with [query] hits on marigold-soft (bank names, options).
class HighlightText extends StatelessWidget {
  const HighlightText(this.text, {super.key, required this.query, required this.style, this.maxLines, this.overflow});

  final String text;
  final String query;
  final TextStyle style;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final segments = questionSegments(text, query: query);
    return Text.rich(
      TextSpan(
        style: style,
        children: [
          for (final s in segments)
            TextSpan(
              text: s.text,
              style: s.kind == SegmentKind.match ? TextStyle(backgroundColor: tk.marigoldSoft) : null,
            ),
        ],
      ),
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

/// Easy on mint-soft, Medium on paper-sunk, Hard on coral-soft.
class DifficultyPill extends StatelessWidget {
  const DifficultyPill(this.difficulty, {super.key});

  final Difficulty difficulty;

  @override
  Widget build(BuildContext context) {
    if (difficulty == Difficulty.none) return const SizedBox.shrink();
    final tone = switch (difficulty) {
      Difficulty.easy => TkTone.mint,
      Difficulty.hard => TkTone.coral,
      _ => TkTone.neutral,
    };
    return TkPill(label: difficultyLabel(difficulty), tone: tone);
  }
}

/// A question type's icon and short name ("MCQ", "Numerical", "Blanks").
class TypeBadge extends StatelessWidget {
  const TypeBadge(this.type, {super.key});

  final ItemType type;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(TkQuestionTypes.icon(type.wire), size: 14, color: tk.inkMuted),
        const SizedBox(width: 5),
        Text(
          typeShortLabel(type),
          style: TkType.sans(fontSize: 12, fontWeight: FontWeight.w600, color: tk.inkMuted),
        ),
      ],
    );
  }
}

/// A 22px checkbox: cobalt fill with a tick that pops in.
class BankCheckbox extends StatelessWidget {
  const BankCheckbox({super.key, required this.checked, required this.onChanged, required this.label});

  final bool checked;
  final VoidCallback onChanged;
  final String label;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      checked: checked,
      child: TkPressable(
        onTap: onChanged,
        semanticLabel: label,
        pressScale: .9,
        focusRadius: 7,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: checked ? tk.cobalt : tk.paperRaised,
            borderRadius: BorderRadius.circular(7),
            border: Border.all(color: checked ? tk.cobalt : (s.hovered ? tk.ink : tk.ruleStrong), width: 1.5),
          ),
          child: AnimatedScale(
            scale: checked ? 1 : .5,
            duration: TkMotion.of(context, const Duration(milliseconds: 200)),
            curve: TkMotion.spring,
            child: AnimatedOpacity(
              opacity: checked ? 1 : 0,
              duration: TkMotion.of(context, TkMotion.hover),
              child: Icon(LucideIcons.check, size: 14, color: tk.onCobalt),
            ),
          ),
        ),
      ),
    );
  }
}

/// A small heading inside a card: 11px capitals, muted.
class MiniHeading extends StatelessWidget {
  const MiniHeading(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 8), child: TkOverline(text));
}

/// A 1px dashed rule.
class DashedRule extends StatelessWidget {
  const DashedRule({super.key});

  @override
  Widget build(BuildContext context) => CustomPaint(size: const Size(double.infinity, 1), painter: _DashPainter(context.tk.rule));
}

class _DashPainter extends CustomPainter {
  _DashPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1;
    for (var x = 0.0; x < size.width; x += 7) {
      canvas.drawLine(Offset(x, .5), Offset((x + 4).clamp(0, size.width), .5), p);
    }
  }

  @override
  bool shouldRepaint(covariant _DashPainter old) => old.color != color;
}
