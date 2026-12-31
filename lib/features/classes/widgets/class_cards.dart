import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_logic.dart';
import '../state/classes_text.dart';

/// One card per class, then a dashed "New class" card. The cards share the row when they fit
/// and scroll sideways when they don't.
class ClassCardsRow extends StatelessWidget {
  const ClassCardsRow({super.key, required this.classes, required this.selectedId, required this.onSelect, required this.onNewClass});

  final List<ClassSummary> classes;
  final int? selectedId;
  final ValueChanged<ClassSummary> onSelect;
  final VoidCallback onNewClass;

  static const _gap = 12.0;
  static const _addWidth = 120.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final n = classes.length;
        final fitWidth = n == 0 ? 0.0 : ((c.maxWidth - _addWidth - n * _gap) / n).clamp(0.0, 320.0);
        final fits = n > 0 && fitWidth >= 236;
        final cardWidth = fits ? fitWidth : 248.0;
        final row = IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < n; i++) ...[
                SizedBox(
                  width: cardWidth,
                  child: TkEntrance(
                    index: i + 1,
                    offset: 12,
                    child: _ClassCard(klass: classes[i], selected: classes[i].id == selectedId, onTap: () => onSelect(classes[i])),
                  ),
                ),
                const SizedBox(width: _gap),
              ],
              SizedBox(
                width: _addWidth,
                child: TkEntrance(
                  index: n + 1,
                  offset: 12,
                  child: _NewClassCard(onTap: onNewClass),
                ),
              ),
            ],
          ),
        );
        if (fits) return Align(alignment: Alignment.centerLeft, child: row);
        // Leave room for the hover lift and the selection halo inside the scroll view.
        return SingleChildScrollView(scrollDirection: Axis.horizontal, clipBehavior: Clip.none, padding: const EdgeInsets.symmetric(vertical: 4), child: row);
      },
    );
  }
}

class _ClassCard extends StatelessWidget {
  const _ClassCard({required this.klass, required this.selected, required this.onTap});

  final ClassSummary klass;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cs = context.t.classes.cards;
    final k = klass;
    final sub = [if (k.subject.isNotEmpty) k.subject, context.t.classes.counts.student(n: k.studentCount)].join(' · ');
    final next = k.nextDue == null ? '' : '${k.nextDue!.title} · ${classesRelDay(k.nextDue!.dueAt)}';
    final label = [k.name, sub, if (k.toMarkCount > 0) cs.toMark(n: k.toMarkCount), if (next.isNotEmpty) cs.nextDue(next: next)].join(', ');
    return Semantics(
      selected: selected,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: label,
        pressScale: .98,
        focusRadius: 20,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, const Duration(milliseconds: 180)),
          curve: TkMotion.easeOut,
          transform: Matrix4.translationValues(0, s.hovered && !selected ? -2 : 0, 0),
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
          decoration: BoxDecoration(
            color: tk.paperRaised,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: selected ? tk.cobalt : (s.hovered ? tk.ruleStrong.withValues(alpha: .5) : tk.rule), width: 1.5),
            boxShadow: [
              if (selected) BoxShadow(color: tk.cobaltSoft, spreadRadius: 3),
              if (s.hovered && !selected) BoxShadow(color: tk.ink.withValues(alpha: .08), blurRadius: 20, offset: const Offset(0, 8)),
            ],
          ),
          // The card's label says all of this; only the faces' "+N" chip is read on its own.
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Expanded(
                      child: Text(
                        k.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TkType.display(fontSize: 30, color: tk.ink).copyWith(height: 1.1),
                      ),
                    ),
                    if (k.joinCode.isNotEmpty) ...[const SizedBox(width: 8), Text(splitJoinCode(k.joinCode), style: TkType.mono(fontSize: 12, color: tk.inkMuted))],
                  ],
                ),
              ),
              const SizedBox(height: 2),
              ExcludeSemantics(
                child: Text(
                  sub,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.sans(fontSize: 14, color: tk.inkMuted),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 26,
                child: k.studentCount == 0
                    ? Align(
                        alignment: Alignment.centerLeft,
                        child: Text(cs.noStudents, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                      )
                    : Align(
                        alignment: Alignment.centerLeft,
                        child: TkFaceStack(
                          people: [for (final u in k.studentsPreview) (initials: u.initials, seed: u.id, name: u.name)],
                          total: k.studentCount,
                          loadAll: () async => [for (final s in await ClassesApi().listStudents(k.id)) (initials: s.student.initials, seed: s.student.id, name: s.student.name)],
                          size: 26,
                        ),
                      ),
              ),
              const Spacer(),
              const SizedBox(height: 12),
              ExcludeSemantics(
                child: Row(
                  children: [
                    if (k.toMarkCount > 0)
                      TkPill(
                        label: cs.toMark(n: k.toMarkCount),
                        icon: LucideIcons.penLine,
                        tone: TkTone.coral,
                      )
                    else if (k.studentCount > 0)
                      TkPill(label: cs.allMarked, icon: LucideIcons.check, tone: TkTone.mint),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        next,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NewClassCard extends StatelessWidget {
  const _NewClassCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: context.t.classes.cards.newClass,
      pressScale: .98,
      focusRadius: 20,
      builder: (context, s) {
        final color = s.hovered ? tk.cobalt : tk.inkMuted;
        return CustomPaint(
          painter: DashedBorderPainter(color: s.hovered ? tk.cobalt : tk.ruleStrong, radius: 20),
          child: Container(
            constraints: const BoxConstraints(minHeight: 120),
            alignment: Alignment.center,
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(LucideIcons.plus, size: 20, color: color),
                const SizedBox(height: 6),
                Text(
                  context.t.classes.cards.newClass,
                  textAlign: TextAlign.center,
                  style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: color),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// A 1.5px dashed rounded border (the "add" cards).
class DashedBorderPainter extends CustomPainter {
  DashedBorderPainter({required this.color, this.radius = 20, this.dash = 6, this.gap = 4, this.width = 1.5});

  final Color color;
  final double radius, dash, gap, width;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(width / 2);
    final path = Path()..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)));
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;
    for (final metric in path.computeMetrics()) {
      var d = 0.0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, d + dash), paint);
        d += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant DashedBorderPainter old) => old.color != color || old.radius != radius;
}
