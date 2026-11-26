import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../ui/ui.dart';
import '../state/home_copy.dart';
import 'home_parts.dart';

/// Students who need the teacher, on coral-soft: the weakest chapter in one class, the faces
/// of the students lowest on it, the class average as a meter, and a recap only Zuro can plan.
class NeedsYouBlock extends StatefulWidget {
  const NeedsYouBlock({super.key, required this.needs});

  final NeedsYou? needs;

  @override
  State<NeedsYouBlock> createState() => _NeedsYouBlockState();
}

class _NeedsYouBlockState extends State<NeedsYouBlock> {
  bool _askedZuro = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final n = widget.needs;
    if (n == null) {
      return TkBlock(
        color: tk.coralSoft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlockTitle(overline: 'Needs you', title: 'Nobody is stuck right now', pen: tk.coralInk),
            Text(
              'When a class finds a chapter hard, the students who need a hand show up here.',
              style: TkType.sans(fontSize: 14, color: tk.inkMuted).copyWith(height: 20 / 14),
            ),
          ],
        ),
      );
    }
    final avg = n.average;
    final names = needsYouNames(n);
    return TkBlock(
      color: tk.coralSoft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlockTitle(overline: 'Needs you', title: needsYouHeadline(n), pen: tk.coralInk),
          if (n.students.isNotEmpty) ...[
            Row(
              children: [
                _Faces(students: n.students.take(4).toList(), classId: n.classId),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    names,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TkType.sans(fontSize: 13, color: tk.inkMuted).copyWith(height: 18 / 13),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
          ],
          if (avg != null) ...[
            Semantics(
              label: '${needsYouMeterLabel(n)}: ${tkPct(avg)} on ${n.chapter}',
              child: ExcludeSemantics(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            needsYouMeterLabel(n),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TkType.sans(fontSize: 13, color: tk.inkMuted).copyWith(height: 18 / 13),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          tkPct(avg),
                          style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.coralInk),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    // The meter fills once, 900ms from 700ms in, as the wireframe's does.
                    ClipRRect(
                      borderRadius: BorderRadius.circular(TkSize.radiusPill),
                      child: ColoredBox(
                        color: tk.paperRaised,
                        child: HomeDraw(
                          delay: const Duration(milliseconds: 700),
                          duration: const Duration(milliseconds: 900),
                          builder: (context, t, _) => FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: (avg / 100 * t).clamp(0.0, 1.0),
                            child: Container(
                              height: 8,
                              decoration: BoxDecoration(color: tk.coralInk, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
          TkButton(label: 'Plan a 10-minute recap', variant: TkButtonVariant.outline, onPressed: () => setState(() => _askedZuro = true)),
          HomeAnimatedSize(
            child: _askedZuro ? const Padding(padding: EdgeInsets.only(top: 12), child: ZuroNotConnected(compact: true)) : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

/// Overlapping faces that spread apart on hover; the face under the pointer lifts. Each opens
/// that student's report.
class _Faces extends StatefulWidget {
  const _Faces({required this.students, required this.classId});

  final List<UserRef> students;
  final int classId;

  @override
  State<_Faces> createState() => _FacesState();
}

class _FacesState extends State<_Faces> {
  bool _hover = false;

  static const _size = 40.0;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final step = _size - (_hover ? 2 : 8);
    final count = widget.students.length;
    final duration = TkMotion.of(context, const Duration(milliseconds: 200));
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: duration,
        curve: TkMotion.easeOut,
        width: _size + step * (count - 1),
        height: _size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            for (var i = 0; i < count; i++)
              AnimatedPositioned(
                duration: duration,
                curve: TkMotion.easeOut,
                left: step * i,
                top: 0,
                child: TkPressable(
                  onTap: () => context.go('/reports?class=${widget.classId}&student=${widget.students[i].id}'),
                  semanticLabel: "Open ${widget.students[i].name}'s report",
                  pressScale: .94,
                  builder: (context, s) => AnimatedContainer(
                    duration: duration,
                    curve: TkMotion.spring,
                    transform: Matrix4.translationValues(0, s.hovered ? -3 : 0, 0),
                    width: _size,
                    height: _size,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(color: tk.coralSoft, shape: BoxShape.circle),
                    child: TkAvatar(initials: widget.students[i].initials, seed: widget.students[i].id, size: _size - 6),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
