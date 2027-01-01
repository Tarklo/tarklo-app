import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/doodle_home_cubit.dart';
import '../state/doodle_home_logic.dart';
import '../state/doodle_home_state.dart';
import 'doodle_bits.dart';

String get doodleSetsNotConnected => t.student.doodle.connection.sets;

/// The right column: practice sets, today's Doodle time and how Doodle works.
class DoodleSidePane extends StatelessWidget {
  const DoodleSidePane({super.key});

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final f = context.t.student.doodle.side;
    return BlocBuilder<DoodleHomeCubit, DoodleHomeState>(
      buildWhen: (a, b) => a.assignments != b.assignments || a.contextStatus != b.contextStatus,
      builder: (context, state) {
        final sets = state.practice;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DoodleHeading(f.setsTitle, sub: f.setsSub),
            const SizedBox(height: 10),
            if (state.contextStatus == DoodleLoad.loading)
              const TkLoading(padding: EdgeInsets.all(12))
            else if (state.contextStatus == DoodleLoad.error)
              TkErrorState(message: doodleContextError, onRetry: context.read<DoodleHomeCubit>().loadContext, padding: const EdgeInsets.symmetric(vertical: 8))
            else if (sets.isEmpty)
              Text(f.setsEmpty, style: TkType.sans(fontSize: 13, color: tk.inkMuted))
            else
              for (final a in sets.take(4))
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _PracticeSet(assignment: a),
                ),
            const SizedBox(height: 4),
            DoodleNotConnected(message: doodleSetsNotConnected, compact: true),
            const _Rule(),
            DoodleHeading(f.today),
            const SizedBox(height: 6),
            Text(
              f.notTracked,
              style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
            ),
            const SizedBox(height: 2),
            Text(f.todayHelp, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
            const _Rule(),
            DoodleHeading(f.how),
            const SizedBox(height: 8),
            for (final rule in f.rules) _RuleLine(rule),
          ],
        );
      },
    );
  }
}

class _PracticeSet extends StatelessWidget {
  const _PracticeSet({required this.assignment});

  final StudentAssignment assignment;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final a = assignment;
    final f = context.t.student.doodle.side;
    final from = a.teacherName.trim().isEmpty ? f.fromYours : f.from(teacher: a.teacherName.trim());
    final started = a.status == StudentAssignmentStatus.inProgress;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  a.title,
                  style: TkType.sans(fontSize: 14.5, fontWeight: FontWeight.w600, color: tk.ink),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: TkPill(label: from, tone: TkTone.cobalt),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(practiceSetLine(a), style: TkType.sans(fontSize: 12.5, color: tk.inkMuted)),
          const SizedBox(height: 8),
          TkButton(
            label: started ? f.resume : f.start,
            icon: LucideIcons.arrowRight,
            variant: TkButtonVariant.outline,
            size: TkButtonSize.sm,
            onPressed: () => GoRouter.maybeOf(context)?.go('/student/assignments/${a.id}'),
          ),
        ],
      ),
    );
  }
}

class _RuleLine extends StatelessWidget {
  const _RuleLine(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(LucideIcons.check, size: 15, color: tk.mintInk),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TkType.sans(fontSize: 13, color: tk.ink).copyWith(height: 18 / 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _Rule extends StatelessWidget {
  const _Rule();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 14),
    child: Divider(height: 1, thickness: 1, color: context.tk.rule),
  );
}
