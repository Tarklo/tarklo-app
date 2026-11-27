import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/pilo_home_cubit.dart';
import '../state/pilo_home_logic.dart';
import '../state/pilo_home_state.dart';
import 'pilo_bits.dart';

const piloSetsNotConnected = 'Pilo can make practice sets from the marks you lost once it is connected.';

/// The right column: practice sets, today's Pilo time and how Pilo works.
class PiloSidePane extends StatelessWidget {
  const PiloSidePane({super.key});

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return BlocBuilder<PiloHomeCubit, PiloHomeState>(
      buildWhen: (a, b) => a.assignments != b.assignments || a.contextStatus != b.contextStatus,
      builder: (context, state) {
        final sets = state.practice;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const PiloHeading('Practice sets', sub: 'From your teachers, sent for you.'),
            const SizedBox(height: 10),
            if (state.contextStatus == PiloLoad.loading)
              const TkLoading(padding: EdgeInsets.all(12))
            else if (state.contextStatus == PiloLoad.error)
              TkErrorState(message: piloContextError, onRetry: context.read<PiloHomeCubit>().loadContext, padding: const EdgeInsets.symmetric(vertical: 8))
            else if (sets.isEmpty)
              Text('No practice sets from your teachers right now.', style: TkType.sans(fontSize: 13, color: tk.inkMuted))
            else
              for (final a in sets.take(4))
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _PracticeSet(assignment: a),
                ),
            const SizedBox(height: 4),
            const PiloNotConnected(message: piloSetsNotConnected, compact: true),
            const _Rule(),
            const PiloHeading('Today'),
            const SizedBox(height: 6),
            Text(
              'Not tracked yet',
              style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
            ),
            const SizedBox(height: 2),
            Text("Your minutes with Pilo, against your school's daily limit, show here once Pilo is connected.", style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
            const _Rule(),
            const PiloHeading('How Pilo works'),
            const SizedBox(height: 8),
            for (final rule in _rules) _RuleLine(rule),
          ],
        );
      },
    );
  }
}

const _rules = [
  "On homework, Pilo gives hints and asks questions. It doesn't give answers.",
  'In a test, Pilo is off if your teacher says so.',
  "When hints aren't enough, Pilo offers to pass your doubt to your teacher. Nothing goes without your OK.",
  'Your chats are private. A teacher only sees one if you share it with a doubt.',
];

class _PracticeSet extends StatelessWidget {
  const _PracticeSet({required this.assignment});

  final StudentAssignment assignment;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final a = assignment;
    final from = a.teacherName.trim().isEmpty ? 'From your teacher' : 'From ${a.teacherName.trim()}';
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
            label: started ? 'Continue' : 'Start',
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
