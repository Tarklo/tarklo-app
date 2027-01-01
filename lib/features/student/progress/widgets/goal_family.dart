// My goal (an inline stepper, saved as it changes) and sharing a weekly summary with family
// (the switch, who gets it, and a link to Profile → Family).

import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../../profile/profile_fields.dart' show relationLabel;
import '../progress_logic.dart';
import '../state/progress_cubit.dart';
import 'progress_parts.dart';

class GoalPanel extends StatelessWidget {
  const GoalPanel({super.key, required this.state, required this.cubit, this.subject});

  final ProgressState state;
  final ProgressCubit cubit;
  final String? subject;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final goal = state.goal;
    final average = state.progress?.average;
    final f = context.t.student.progress.goal;
    if (state.settings == null && state.settingsFailed) {
      return ProgressBox(
        title: f.title,
        child: _InlineError(message: f.loadError, onRetry: cubit.retrySettings),
      );
    }
    return ProgressBox(
      title: f.title,
      trailing: goal == null || state.goalSave == SaveStatus.saving ? null : ProgressLink(label: f.remove, onTap: cubit.removeGoal),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (goal == null) ...[
            Text(f.pick, style: TkType.sans(fontSize: 14.5, color: tk.ink)),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: TkButton(label: f.set, icon: LucideIcons.plus, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: cubit.startGoal),
            ),
          ] else ...[
            Row(
              children: [
                Expanded(
                  child: Text(f.aiming, style: TkType.sans(fontSize: 14.5, color: tk.ink)),
                ),
                _GoalStepper(value: goal, onChanged: cubit.setGoal),
              ],
            ),
            const SizedBox(height: 12),
            _GoalBar(average: average, goal: goal),
            const SizedBox(height: 8),
            Text(
              goalNote(average, goal, subject: subject),
              style: TkType.sans(fontSize: 13, color: tk.inkMuted),
            ),
          ],
          SaveNote(status: state.goalSave, error: state.goalError),
        ],
      ),
    );
  }
}

/// − 80% + in mono; steps of 5 between 40 and 100.
class _GoalStepper extends StatelessWidget {
  const _GoalStepper({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final f = context.t.student.progress.goal;
    Widget step(IconData icon, String label, int? next) => TkPressable(
      onTap: next == null ? null : () => onChanged(next),
      semanticLabel: label,
      pressScale: .9,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        width: 32,
        height: 32,
        decoration: BoxDecoration(color: s.hovered ? tk.paperSunk : tk.paperSunk.clear, shape: BoxShape.circle),
        child: Icon(icon, size: 16, color: next == null ? tk.ruleStrong : tk.ink),
      ),
    );
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(TkSize.radiusPill),
        border: Border.all(color: tk.ruleStrong, width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          step(LucideIcons.minus, f.lower, value - goalStep < goalMin ? null : value - goalStep),
          Semantics(
            liveRegion: true,
            label: f.current(value: value),
            excludeSemantics: true,
            child: SizedBox(
              width: 58,
              child: Text(
                '$value%',
                textAlign: TextAlign.center,
                style: TkType.mono(fontSize: 17, fontWeight: FontWeight.w600, color: tk.ink),
              ),
            ),
          ),
          step(LucideIcons.plus, f.raise, value + goalStep > goalMax ? null : value + goalStep),
        ],
      ),
    );
  }
}

/// Where the student is (mint once there, marigold until then) against the goal (an ink tick on the track).
class _GoalBar extends StatelessWidget {
  const _GoalBar({required this.average, required this.goal});

  final double? average;
  final int goal;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final reached = average != null && average!.round() >= goal;
    return LayoutBuilder(
      builder: (context, c) {
        final x = c.maxWidth * goal / 100;
        return SizedBox(
          height: 18,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 4,
                child: TkMeter(value: (average ?? 0) / 100, height: 10, color: reached ? tk.mint : tk.marigold),
              ),
              AnimatedPositioned(
                duration: TkMotion.of(context, const Duration(milliseconds: 320)),
                curve: TkMotion.spring,
                left: (x - 1.5).clamp(0, c.maxWidth - 3),
                top: 0,
                child: Container(
                  width: 3,
                  height: 18,
                  decoration: BoxDecoration(color: tk.ink, borderRadius: BorderRadius.circular(2)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class FamilyPanel extends StatelessWidget {
  const FamilyPanel({super.key, required this.state, required this.cubit});

  final ProgressState state;
  final ProgressCubit cubit;

  String _who(BuildContext context, List<Guardian> guardians) {
    final f = context.t.student.progress.family;
    final linked = guardians.where((g) => g.linked).toList();
    String name(Guardian g) => g.relation.trim().isNotEmpty ? relationLabel(g.relation) : g.name.trim();
    if (guardians.isEmpty) return f.none;
    if (linked.isEmpty) return f.waiting(names: guardians.map(name).join(', '));
    return f.goesTo(names: linked.map(name).join(', '));
  }

  @override
  Widget build(BuildContext context) {
    final settings = state.settings;
    final f = context.t.student.progress.family;
    void toProfile() => GoRouter.maybeOf(context)?.go('/student/profile?section=family');
    return ProgressBox(
      title: f.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (settings == null && state.settingsFailed)
            _InlineError(message: f.loadError, onRetry: cubit.retrySettings)
          else ...[
            TkSwitchRow(
              label: f.weekly,
              help: state.guardians == null ? f.help : f.helpWho(who: _who(context, state.guardians!)),
              value: state.weeklySummary,
              onChanged: settings == null ? null : cubit.setWeeklySummary,
            ),
            SaveNote(status: state.familySave, error: state.familyError),
          ],
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerLeft,
            child: ProgressLink(label: f.link, trailingIcon: LucideIcons.arrowRight, onTap: toProfile),
          ),
        ],
      ),
    );
  }
}

class _InlineError extends StatelessWidget {
  const _InlineError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(LucideIcons.circleAlert, size: 16, color: tk.danger),
            const SizedBox(width: 6),
            Expanded(
              child: Text(message, style: TkType.sans(fontSize: 13.5, color: tk.ink)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        TkButton(label: context.t.student.progress.page.tryAgain, icon: LucideIcons.refreshCw, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: onRetry),
      ],
    );
  }
}
