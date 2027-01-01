import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import '../state/home_copy.dart';
import 'home_parts.dart';

/// Doubts students passed on from Doodle, on coral-soft: how many are open, the question most of them
/// are about, the faces of who asked, a meter for that question's share, and Open Doubts.
class DoubtsBlock extends StatelessWidget {
  const DoubtsBlock({super.key, required this.doubts});

  final HomeDoubts doubts;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.home.doubts;
    final d = doubts;
    if (d.open <= 0) {
      return TkBlock(
        color: tk.coralSoft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlockTitle(overline: l.overline, title: doubtsHeadline(d), pen: tk.coralInk),
            Text(
              l.empty,
              style: TkType.sans(fontSize: 14, color: tk.inkMuted).copyWith(height: 20 / 14),
            ),
          ],
        ),
      );
    }
    final names = doubtsNames(d);
    final label = doubtsMeterLabel(d);
    final share = doubtsShare(d);
    return TkBlock(
      color: tk.coralSoft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlockTitle(overline: l.overline, title: doubtsHeadline(d), pen: tk.coralInk),
          if (d.students.isNotEmpty) ...[
            Row(
              children: [
                _Faces(students: d.students),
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
          Semantics(
            label: label,
            child: ExcludeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          label,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TkType.sans(fontSize: 13, color: tk.inkMuted).copyWith(height: 18 / 13),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${d.open}',
                        style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: tk.coralInk),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  // Fills once, 900ms from 700ms in, as the wireframe's meter does.
                  ClipRRect(
                    borderRadius: BorderRadius.circular(TkSize.radiusPill),
                    child: ColoredBox(
                      color: tk.paperRaised,
                      child: HomeDraw(
                        delay: const Duration(milliseconds: 700),
                        duration: const Duration(milliseconds: 900),
                        builder: (context, t, _) => FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: (share * t).clamp(0.0, 1.0),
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
          TkButton(label: l.open, variant: TkButtonVariant.outline, onPressed: () => context.go('/doubts')),
        ],
      ),
    );
  }
}

/// Overlapping faces that spread apart on hover; the face under the pointer lifts. Each opens Doubts.
class _Faces extends StatefulWidget {
  const _Faces({required this.students});

  final List<UserRef> students;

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
    final shown = widget.students.take(4).toList();
    final extra = widget.students.length - shown.length;
    final count = shown.length + (extra > 0 ? 1 : 0);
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
            for (var i = 0; i < shown.length; i++)
              AnimatedPositioned(
                duration: duration,
                curve: TkMotion.easeOut,
                left: step * i,
                top: 0,
                child: TkPressable(
                  onTap: () => context.go('/doubts'),
                  semanticLabel: context.t.home.doubts.faceLabel(name: shown[i].name),
                  pressScale: .94,
                  builder: (context, s) => AnimatedContainer(
                    duration: duration,
                    curve: TkMotion.spring,
                    transform: Matrix4.translationValues(0, s.hovered ? -3 : 0, 0),
                    width: _size,
                    height: _size,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(color: tk.coralSoft, shape: BoxShape.circle),
                    child: TkAvatar(initials: shown[i].initials, seed: shown[i].id, size: _size - 6),
                  ),
                ),
              ),
            if (extra > 0)
              AnimatedPositioned(
                duration: duration,
                curve: TkMotion.easeOut,
                left: step * shown.length,
                top: 3,
                child: TkMoreChip(
                  extra: extra,
                  size: _size - 6,
                  onTap: () =>
                      showTkPeople(context, total: widget.students.length, load: () async => [for (final u in widget.students) (initials: u.initials, seed: u.id, name: u.name)]),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
