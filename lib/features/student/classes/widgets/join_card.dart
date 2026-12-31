import 'dart:ui' show PathMetric;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/classes_logic.dart';
import '../state/classes_text.dart';
import '../state/join_cubit.dart';
import 'code_boxes.dart';
import 'common.dart';

/// Join a class, as steps inside one card: the code → the class found (Join / Not mine) →
/// "You're in 10 B" with what's waiting.
class JoinCard extends StatelessWidget {
  const JoinCard({super.key, required this.onOpenAssignment});

  final ValueChanged<int> onOpenAssignment;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<JoinCubit>();
    return BlocBuilder<JoinCubit, JoinState>(
      builder: (context, s) {
        final stepKey = switch (s.step) {
          JoinStep.code || JoinStep.looking => 'code',
          JoinStep.found || JoinStep.joining => 'found',
          JoinStep.joined => 'joined',
        };
        final body = switch (stepKey) {
          'code' => _CodeStep(state: s, cubit: cubit),
          'found' => _FoundStep(state: s, cubit: cubit),
          _ => _JoinedStep(state: s, cubit: cubit, onOpenAssignment: onOpenAssignment),
        };
        return _Dashed(
          dashed: stepKey == 'code',
          child: SmoothSize(
            child: PanelSwitcher(
              rise: 10,
              child: KeyedSubtree(key: ValueKey(stepKey), child: body),
            ),
          ),
        );
      },
    );
  }
}

class _CodeStep extends StatelessWidget {
  const _CodeStep({required this.state, required this.cubit});

  final JoinState state;
  final JoinCubit cubit;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.classes.join;
    final error = state.error;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.title,
          style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
        ),
        const SizedBox(height: 2),
        Text(l.codeHint, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
        const SizedBox(height: 10),
        TkShake(
          trigger: error == null ? null : state.errorCount,
          child: CodeBoxes(value: state.code, onChanged: cubit.setCode, onSubmit: cubit.find, error: error != null, enabled: !state.busy),
        ),
        Reveal(
          child: error == null ? null : Padding(key: ValueKey(error), padding: const EdgeInsets.only(top: 8), child: ErrorLine(error)),
        ),
        const SizedBox(height: 10),
        TkButton(
          label: l.find,
          busy: state.step == JoinStep.looking,
          busyLabel: l.finding,
          variant: TkButtonVariant.outline,
          size: TkButtonSize.sm,
          expand: true,
          onPressed: cubit.find,
        ),
      ],
    );
  }
}

class _FoundStep extends StatelessWidget {
  const _FoundStep({required this.state, required this.cubit});

  final JoinState state;
  final JoinCubit cubit;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.classes.join;
    final p = state.preview ?? const ClassPreview(name: '');
    final teacher = p.teacherName.isEmpty ? context.t.student.classes.leave.yourTeacher : p.teacherName;
    final (beforeCount, afterCount) = around((v) => l.students(n: p.studentCount, value: v));
    final error = state.error;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TkOverline(l.found, color: tk.mintInk),
        const SizedBox(height: 10),
        Row(
          children: [
            SubjectIcon(subject: p.subject),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    classTitle(p.name, p.subject),
                    style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
                  ),
                  const SizedBox(height: 2),
                  Text.rich(
                    TextSpan(
                      children: [
                        if (p.teacherName.isNotEmpty) TextSpan(text: '${p.teacherName} · '),
                        if (beforeCount.isNotEmpty) TextSpan(text: beforeCount),
                        TextSpan(
                          text: '${p.studentCount}',
                          style: TkType.mono(fontSize: 13, color: tk.inkMuted),
                        ),
                        if (afterCount.isNotEmpty) TextSpan(text: afterCount),
                      ],
                    ),
                    style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          l.sees(name: p.name, teacher: teacher),
          style: TkType.sans(fontSize: 13, color: tk.inkMuted).copyWith(height: 19 / 13),
        ),
        Reveal(
          child: error == null
              ? null
              : Padding(
                  key: ValueKey(error),
                  padding: const EdgeInsets.only(top: 8),
                  child: TkShake(trigger: state.errorCount, child: ErrorLine(error)),
                ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            TkButton(label: l.join, busy: state.step == JoinStep.joining, busyLabel: l.joining, size: TkButtonSize.sm, onPressed: cubit.join),
            TkButton(label: l.notMine, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: state.busy ? null : cubit.reset),
          ],
        ),
      ],
    );
  }
}

class _JoinedStep extends StatelessWidget {
  const _JoinedStep({required this.state, required this.cubit, required this.onOpenAssignment});

  final JoinState state;
  final JoinCubit cubit;
  final ValueChanged<int> onOpenAssignment;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.classes.join;
    final k = state.joined!;
    final waiting = state.waiting;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _Tick(),
        const SizedBox(height: 10),
        Text(
          l.youAreIn(name: k.name),
          textAlign: TextAlign.center,
          style: TkType.display(fontSize: 22, color: tk.ink).copyWith(height: 1.2),
        ),
        const SizedBox(height: 4),
        Text(
          waitingLine(waiting, teacherOf(k)),
          textAlign: TextAlign.center,
          style: TkType.sans(fontSize: 14, color: tk.inkMuted),
        ),
        if (waiting.isNotEmpty) ...[
          const SizedBox(height: 12),
          TkCard(
            padding: const EdgeInsets.all(12),
            onTap: () => onOpenAssignment(waiting.first.id),
            semanticLabel: l.open(title: waiting.first.title),
            child: Row(
              children: [
                SubjectIcon(subject: k.subject, size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        waiting.first.title,
                        style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
                      ),
                      Text(
                        [if (waiting.first.questionCount > 0) questionsText(waiting.first.questionCount), lowerFirst(dueText(waiting.first.dueAt))].join(' · '),
                        style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TkButton(label: l.startHomework, icon: LucideIcons.arrowRight, size: TkButtonSize.sm, expand: true, onPressed: () => onOpenAssignment(waiting.first.id)),
        ],
        const SizedBox(height: 10),
        Center(
          child: TkLink(label: l.another, onPressed: cubit.reset, fontSize: 13),
        ),
      ],
    );
  }
}

/// The mint tick that pops in once.
class _Tick extends StatelessWidget {
  const _Tick();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Center(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: TkMotion.reduced(context) ? 1 : .4, end: 1),
        duration: TkMotion.of(context, const Duration(milliseconds: 420)),
        curve: TkMotion.spring,
        builder: (context, v, child) => Opacity(
          opacity: v.clamp(0, 1),
          child: Transform.scale(scale: v, child: child),
        ),
        child: Container(
          width: 52,
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: tk.mintSoft, shape: BoxShape.circle),
          child: Icon(LucideIcons.check, size: 26, color: tk.mintInk),
        ),
      ),
    );
  }
}

/// The join box: a dashed rule-strong outline while it asks for a code, a raised card after.
class _Dashed extends StatelessWidget {
  const _Dashed({required this.dashed, required this.child});

  final bool dashed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    const r = 18.0;
    return AnimatedContainer(
      duration: TkMotion.of(context, TkMotion.hover),
      decoration: BoxDecoration(
        color: dashed ? tk.paperRaised.clear : tk.paperRaised,
        borderRadius: BorderRadius.circular(r),
        border: dashed ? null : Border.all(color: tk.rule),
      ),
      child: CustomPaint(
        painter: dashed ? _DashPainter(color: tk.ruleStrong, radius: r) : null,
        child: Padding(padding: const EdgeInsets.all(14), child: child),
      ),
    );
  }
}

class _DashPainter extends CustomPainter {
  _DashPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final path = Path()..addRRect(RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)).deflate(.75));
    for (final PathMetric m in path.computeMetrics()) {
      var d = 0.0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, d + 6), paint);
        d += 10;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashPainter old) => old.color != color || old.radius != radius;
}
