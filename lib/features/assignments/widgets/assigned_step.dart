import 'dart:ui' show PathMetric;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assign_text.dart';
import '../state/assignment_draft.dart';
import '../state/new_assignment_cubit.dart';
import '../state/new_assignment_state.dart';
import 'parts.dart';

/// The end of the flow: a mint tick draws itself, then what happened and where to go next.
class AssignedStep extends StatelessWidget {
  const AssignedStep({super.key, required this.onOpen, required this.onSetAnother});

  /// Opens one created assignment in its class.
  final ValueChanged<AssignmentSummary> onOpen;
  final VoidCallback onSetAnother;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewAssignmentCubit, NewAssignmentState>(
      builder: (context, s) {
        final tk = context.tk;
        final l = context.t.assignments.assigned;
        final cubit = context.read<NewAssignmentCubit>();
        final result = s.result ?? const <AssignmentSummary>[];
        final d = s.draft;
        final names = result.isNotEmpty ? [for (final r in result) r.className] : s.pickedClassNames;
        final students = result.isNotEmpty ? result.fold(0, (n, r) => n + r.studentCount) : s.studentCount;
        final due = result.isNotEmpty && result.first.dueAt != null ? result.first.dueAt : d.dueAt;
        final phone = MediaQuery.sizeOf(context).width < 720;
        return Padding(
          padding: EdgeInsets.symmetric(vertical: phone ? 32 : 60, horizontal: 8),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                children: [
                  const DrawnTick(),
                  const SizedBox(height: 18),
                  Semantics(
                    header: true,
                    liveRegion: true,
                    child: Text(
                      l.title(names: joinNames(names)),
                      textAlign: TextAlign.center,
                      style: TkType.display(fontSize: phone ? 26 : 32, color: tk.ink).copyWith(height: 1.1),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    due == null
                        ? l.body(students: studentsText(students), title: d.title.trim())
                        : l.bodyDue(students: studentsText(students), title: d.title.trim(), due: dueLine(due)),
                    textAlign: TextAlign.center,
                    style: TkType.sans(fontSize: 15, color: tk.inkMuted).copyWith(height: 22 / 15),
                  ),
                  const SizedBox(height: 22),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      if (result.isNotEmpty) TkButton(label: l.open, icon: LucideIcons.clipboardList, onPressed: () => onOpen(result.first)),
                      if (d.sourcePaperId == null)
                        TkButton(
                          label: l.alsoSave,
                          icon: LucideIcons.fileText,
                          variant: TkButtonVariant.outline,
                          busy: s.paperSave == SubmitStatus.busy,
                          busyLabel: l.saving,
                          success: s.paperSave == SubmitStatus.success,
                          successLabel: l.savedToPapers,
                          onPressed: () async {
                            await cubit.saveAsPaper();
                            if (context.mounted && cubit.state.paperSave == SubmitStatus.success) {
                              TkToast.show(context, l.savedToast);
                            }
                          },
                        ),
                      TkButton(label: l.setAnother, icon: LucideIcons.plus, variant: TkButtonVariant.outline, onPressed: onSetAnother),
                    ],
                  ),
                  if (result.length > 1) ...[
                    const SizedBox(height: 14),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 16,
                      runSpacing: 8,
                      children: [
                        for (final r in result.skip(1))
                          TkLink(
                            label: l.openClass(name: r.className),
                            icon: LucideIcons.arrowRight,
                            onPressed: () => onOpen(r),
                          ),
                      ],
                    ),
                  ],
                  InlineError(message: s.paperSaveError),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A mint-soft disc pops in, then the mint-ink tick draws itself (once).
class DrawnTick extends StatefulWidget {
  const DrawnTick({super.key, this.size = 96});

  final double size;

  @override
  State<DrawnTick> createState() => _DrawnTickState();
}

class _DrawnTickState extends State<DrawnTick> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
  bool _started = false;

  // Pop: 0–500 ms on the spring; the tick draws 240–660 ms.
  static const _pop = Interval(0, 500 / 700, curve: TkMotion.spring);
  static const _draw = Interval(240 / 700, 660 / 700, curve: TkMotion.easeOut);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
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
    return Semantics(
      label: context.t.assignments.assigned.done,
      image: true,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final pop = _pop.transform(_c.value);
          return Opacity(
            opacity: (_c.value * 4).clamp(0, 1),
            child: Transform.scale(
              scale: .5 + .5 * pop,
              child: Container(
                width: widget.size,
                height: widget.size,
                decoration: BoxDecoration(color: tk.mintSoft, shape: BoxShape.circle),
                alignment: Alignment.center,
                child: CustomPaint(size: Size.square(widget.size * .48), painter: _TickPainter(_draw.transform(_c.value), tk.mintInk)),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TickPainter extends CustomPainter {
  _TickPainter(this.t, this.color);

  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0) return;
    // M13 25 l7 7 15-16 on a 48 grid.
    final s = size.width / 48;
    final path = Path()
      ..moveTo(13 * s, 25 * s)
      ..lineTo(20 * s, 32 * s)
      ..lineTo(35 * s, 16 * s);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final drawn = Path();
    for (final PathMetric m in path.computeMetrics()) {
      drawn.addPath(m.extractPath(0, m.length * t.clamp(0, 1)), Offset.zero);
    }
    canvas.drawPath(drawn, paint);
  }

  @override
  bool shouldRepaint(covariant _TickPainter old) => old.t != t || old.color != color;
}
