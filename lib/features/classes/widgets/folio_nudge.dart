import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignments_cubit.dart';
import '../state/classes_logic.dart';
import '../state/classes_text.dart';
import 'common.dart';

enum _Phase { ready, working, waiting }

/// Folio's offer to nudge the students who haven't handed in the next assignment.
/// Writing nudges needs the Folio service, so after "Send nudge" Folio waits and says it isn't
/// connected, and offers a plain reminder instead. Folio's words are never made up.
class FolioNudge extends StatefulWidget {
  const FolioNudge({super.key});

  @override
  State<FolioNudge> createState() => _FolioNudgeState();
}

class _FolioNudgeState extends State<FolioNudge> {
  final Set<int> _dismissed = {};
  _Phase _phase = _Phase.ready;
  bool _reminding = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _send() {
    setState(() => _phase = _Phase.working);
    _timer?.cancel();
    _timer = Timer(TkMotion.reduced(context) ? Duration.zero : const Duration(milliseconds: 900), () {
      if (mounted) setState(() => _phase = _Phase.waiting);
    });
  }

  void _dismiss(int id) => setState(() {
    _dismissed.add(id);
    _phase = _Phase.ready;
  });

  Future<void> _remind(AssignmentSummary a) async {
    setState(() => _reminding = true);
    final count = await context.read<AssignmentsCubit>().remind(a.id);
    if (!mounted) return;
    setState(() => _reminding = false);
    if (count != null) {
      TkToast.show(context, context.t.classes.folio.reminded(n: count));
      _dismiss(a.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final target = context.select<AssignmentsCubit, AssignmentSummary?>((c) => nudgeTarget(c.state.items));
    final show = target != null && !_dismissed.contains(target.id);
    return SmoothSize(
      duration: TkMotion.of(context, const Duration(milliseconds: 300)),
      curve: TkMotion.easeOut,
      alignment: Alignment.topCenter,
      child: AnimatedSwitcher(
        duration: TkMotion.of(context, const Duration(milliseconds: 200)),
        child: show ? Padding(key: ValueKey(target.id), padding: const EdgeInsets.only(bottom: 14), child: _card(context, target)) : const SizedBox(width: double.infinity),
      ),
    );
  }

  Widget _card(BuildContext context, AssignmentSummary a) {
    final tk = context.tk;
    final n = notHandedIn(a);
    final l = context.t.classes.folio;
    final due = classesDue(a.dueAt);
    final dueLower = due.isEmpty ? due : '${due[0].toLowerCase()}${due.substring(1)}';
    final mascot = switch (_phase) {
      _Phase.ready => MascotState.ready,
      _Phase.working => MascotState.working,
      _Phase.waiting => MascotState.waiting,
    };
    final text = switch (_phase) {
      _Phase.ready => l.ready(n: n, title: a.title, due: dueLower),
      _Phase.working => l.working(n: n),
      _Phase.waiting => null,
    };
    final actions = switch (_phase) {
      _Phase.ready => [
        TkButton(label: l.sendNudge, variant: TkButtonVariant.onFolio, size: TkButtonSize.sm, onPressed: _send),
        BlockGhostButton(label: l.notNow, onPressed: () => _dismiss(a.id)),
      ],
      _Phase.working => <Widget>[],
      _Phase.waiting => [
        TkButton(label: l.sendReminder, variant: TkButtonVariant.onFolio, size: TkButtonSize.sm, busy: _reminding, busyLabel: l.sending, onPressed: () => _remind(a)),
        BlockGhostButton(label: l.notNow, onPressed: () => _dismiss(a.id)),
      ],
    };
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
      decoration: BoxDecoration(color: tk.folio, borderRadius: BorderRadius.circular(18)),
      child: LayoutBuilder(
        builder: (context, c) {
          final narrow = c.maxWidth < 560;
          final words = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              TkOverline('Folio', color: tk.onFolioMuted), // i18n-ignore
              const SizedBox(height: 2),
              AnimatedSwitcher(
                duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                layoutBuilder: (current, previous) => Stack(alignment: Alignment.topLeft, children: [...previous, ?current]),
                child: text != null
                    ? Text(
                        text,
                        key: ValueKey(_phase),
                        style: TkType.sans(fontSize: 14, color: tk.onFolio).copyWith(height: 20 / 14),
                      )
                    : const Padding(key: ValueKey('not-connected'), padding: EdgeInsets.only(top: 4), child: FolioNotConnected(compact: true)),
              ),
            ],
          );
          final buttons = Wrap(spacing: 4, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: actions);
          final disc = Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: tk.paperRaised, shape: BoxShape.circle),
            child: FolioMascot(state: mascot, size: 40, disc: true),
          );
          if (narrow) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    disc,
                    const SizedBox(width: 12),
                    Expanded(child: words),
                  ],
                ),
                if (actions.isNotEmpty) ...[const SizedBox(height: 10), buttons],
              ],
            );
          }
          return Row(
            children: [
              disc,
              const SizedBox(width: 14),
              Expanded(child: words),
              if (actions.isNotEmpty) ...[const SizedBox(width: 12), buttons],
            ],
          );
        },
      ),
    );
  }
}
