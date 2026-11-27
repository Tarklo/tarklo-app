import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignment_draft.dart';
import '../state/new_assignment_cubit.dart';
import '../state/new_assignment_state.dart';
import 'parts.dart';

/// Step 1: pick one class or several.
class ClassStep extends StatelessWidget {
  const ClassStep({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewAssignmentCubit, NewAssignmentState>(
      builder: (context, s) {
        final cubit = context.read<NewAssignmentCubit>();
        final classes = s.classes;
        final list = classes.data;
        Widget body;
        if (list == null && classes.hasError) {
          body = TkErrorState(message: classes.error!, onRetry: cubit.loadClasses);
        } else if (list == null) {
          body = const TkLoading(label: 'Loading your classes…');
        } else if (list.isEmpty) {
          body = TkEmptyState(
            title: 'No classes yet.',
            body: 'Make a class first, then set work for it.',
            action: TkButton(label: 'Go to Classes', icon: LucideIcons.usersRound, variant: TkButtonVariant.outline, onPressed: () => context.go('/classes')),
          );
        } else {
          body = TkShake(
            trigger: s.errors.classes ? s.errors.shake : null,
            child: _ClassGrid(classes: list, picked: s.draft.classIds, onToggle: cubit.toggleClass),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const StepHeading(title: 'Who is it for?', lead: 'Pick one class or several. Each class gets its own copy, so marks stay separate.'),
            body,
            InlineError(message: s.errors.classes ? classesError : null),
            const SizedBox(height: 18),
            const TipLine('Started from a class page? That class is already ticked.'),
          ],
        );
      },
    );
  }
}

class _ClassGrid extends StatelessWidget {
  const _ClassGrid({required this.classes, required this.picked, required this.onToggle});

  final List<ClassSummary> classes;
  final List<int> picked;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final cols = c.maxWidth >= 960
            ? 4
            : c.maxWidth >= 680
            ? 3
            : c.maxWidth >= 420
            ? 2
            : 1;
        const gap = 12.0;
        final w = (c.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (var i = 0; i < classes.length; i++)
              SizedBox(
                width: w,
                child: Rise(
                  delay: Duration(milliseconds: 40 * i.clamp(0, 10)),
                  child: _ClassCard(klass: classes[i], selected: picked.contains(classes[i].id), onTap: () => onToggle(classes[i].id)),
                ),
              ),
          ],
        );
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
    final c = klass;
    final students = tkCount(c.studentCount, 'student', 'students');
    return Semantics(
      checked: selected,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: '${c.name}, ${c.subject.isEmpty ? '' : '${c.subject}, '}$students',
        pressScale: .98,
        focusRadius: 20,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, const Duration(milliseconds: 160)),
          curve: TkMotion.easeOut,
          transform: Matrix4.translationValues(0, s.hovered ? -2 : 0, 0),
          padding: const EdgeInsets.fromLTRB(18, 16, 14, 16),
          decoration: BoxDecoration(
            color: tk.paperRaised,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: selected ? tk.cobalt : (s.hovered ? tk.ruleStrong.withValues(alpha: .5) : tk.rule), width: 1.5),
            boxShadow: selected ? [BoxShadow(color: tk.cobaltSoft, spreadRadius: 3)] : (s.hovered ? TkShadow.raise(context) : null),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.display(fontSize: 30, color: tk.ink).copyWith(height: 1.1),
                    ),
                    const SizedBox(height: 2),
                    Text.rich(
                      TextSpan(
                        style: TkType.sans(fontSize: 14, color: tk.inkMuted),
                        children: [
                          if (c.subject.isNotEmpty) TextSpan(text: '${c.subject} · '),
                          TextSpan(
                            text: '${c.studentCount}',
                            style: TkType.mono(fontSize: 14, color: tk.inkMuted),
                          ),
                          TextSpan(text: c.studentCount == 1 ? ' student' : ' students'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      c.nextDue == null ? 'Nothing due yet' : 'Next due: ${c.nextDue!.title}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              TickBox(checked: selected, round: true, size: 24),
            ],
          ),
        ),
      ),
    );
  }
}
