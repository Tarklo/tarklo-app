import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../ui/ui.dart';
import 'state/assignment_draft.dart';
import 'state/new_assignment_cubit.dart';
import 'state/new_assignment_state.dart';
import 'widgets/assign_footer.dart';
import 'widgets/assigned_step.dart';
import 'widgets/class_step.dart';
import 'widgets/questions_step.dart';
import 'widgets/review_step.dart';
import 'widgets/settings_step.dart';
import 'widgets/step_header.dart';

/// Setting work as routed steps: /assignments/new/class → questions → settings → review → assigned.
///
/// The router gives this page one key across steps, so the [NewAssignmentCubit] held here
/// survives every step change; the URL only says which step to show. Browser back and
/// forward move between steps; landing on a later step with nothing chosen (a reload, a
/// shared link) is sent back to the first step that still needs something.
class NewAssignmentPage extends StatefulWidget {
  const NewAssignmentPage({super.key, required this.step, this.classId, this.paperId});

  /// class, questions, settings, review or assigned.
  final String step;

  /// Pre-ticks this class.
  final int? classId;

  /// Pre-loads this paper's questions and title.
  final int? paperId;

  /// Tests swap in a cubit with a fake API.
  @visibleForTesting
  static NewAssignmentCubit Function()? debugCreateCubit;

  @override
  State<NewAssignmentPage> createState() => _NewAssignmentPageState();
}

class _NewAssignmentPageState extends State<NewAssignmentPage> {
  late final NewAssignmentCubit _cubit = (NewAssignmentPage.debugCreateCubit ?? NewAssignmentCubit.new)();
  final _scroll = ScrollController();

  /// 1 forward, -1 back: the way the next step slides in.
  int _direction = 1;
  bool _guardQueued = false;

  /// After "Set another" the `?paper=` that started the flow no longer applies.
  bool _dropPaper = false;

  AssignStep? get _requested => AssignStep.fromRoute(widget.step);

  @override
  void initState() {
    super.initState();
    _cubit.start(classId: widget.classId, paperId: widget.paperId);
  }

  @override
  void didUpdateWidget(covariant NewAssignmentPage old) {
    super.didUpdateWidget(old);
    if (old.step != widget.step) {
      final a = AssignStep.fromRoute(old.step)?.index ?? 0, b = _requested?.index ?? 0;
      if (a != b) _direction = b > a ? 1 : -1;
      if (_scroll.hasClients && _scroll.offset > 0) {
        TkMotion.reduced(context) ? _scroll.jumpTo(0) : _scroll.animateTo(0, duration: const Duration(milliseconds: 240), curve: TkMotion.easeOut);
      }
      _queueGuard();
    }
    if (widget.classId != null && widget.classId != old.classId) _cubit.tickClass(widget.classId!);
    if (widget.paperId != null && widget.paperId != old.paperId) {
      _dropPaper = false;
      _cubit.usePaperFromRoute(widget.paperId!);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _cubit.close();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Navigation
  // ---------------------------------------------------------------------------

  Map<String, String> get _query => {if (widget.classId != null) 'class': '${widget.classId}', if (widget.paperId != null && !_dropPaper) 'paper': '${widget.paperId}'};

  /// Moves to [step], keeping the query. [replace] swaps the current history entry (redirects).
  void _go(AssignStep step, {bool replace = false}) {
    final q = _query;
    final location = Uri(path: '/assignments/new/${step.route}', queryParameters: q.isEmpty ? null : q).toString();
    if (replace) {
      Router.neglect(context, () => context.go(location));
    } else {
      context.go(location);
    }
  }

  void _queueGuard() {
    if (_guardQueued) return;
    _guardQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _guardQueued = false;
      if (mounted) _guard();
    });
  }

  /// Sends someone who landed past what's been chosen back to the first incomplete step.
  void _guard() {
    final s = _cubit.state;
    if (s.booting) return;
    final requested = _requested;
    final first = s.firstIncomplete(_cubit.now());
    if (requested == AssignStep.assigned) {
      if (s.assignStatus != SubmitStatus.success) _go(first, replace: true);
      return;
    }
    if (s.assignStatus == SubmitStatus.success) {
      // Back from the Assigned step: that one is sent, so start a fresh one for the same
      // class. The paper isn't loaded again, so the same work can't go out twice by accident.
      _dropPaper = true;
      _cubit.restart(classId: widget.classId);
      return;
    }
    if (requested == null || requested.index > first.index) _go(first, replace: true);
  }

  /// The step to draw: the requested one, or the first step while the route is being fixed.
  AssignStep _shown(NewAssignmentState s) {
    final r = _requested ?? AssignStep.classes;
    if (r == AssignStep.assigned && s.assignStatus != SubmitStatus.success) return AssignStep.classes;
    return r;
  }

  void _onStepTap(AssignStep current, AssignStep target) {
    if (target.index <= current.index) {
      _go(target);
      return;
    }
    _go(_cubit.validateBefore(target) ?? target);
  }

  void _next(AssignStep current) {
    if (current == AssignStep.review) {
      _assign();
      return;
    }
    if (_cubit.validate(current)) _go(current.next);
  }

  Future<void> _assign() async {
    final failing = await _cubit.assign();
    if (!mounted) return;
    if (failing != null) {
      _go(failing);
      return;
    }
    if (_cubit.state.assignStatus != SubmitStatus.success) return;
    await Future<void>.delayed(TkMotion.of(context, const Duration(milliseconds: 900)));
    if (mounted) _go(AssignStep.assigned);
  }

  Future<void> _saveDraft(AssignStep current) async {
    final failing = await _cubit.saveDraft();
    if (!mounted) return;
    if (failing != null) {
      if (failing != current) _go(failing);
      return;
    }
    final saved = _cubit.state.result;
    if (_cubit.state.draftStatus != SubmitStatus.success || saved == null || saved.isEmpty) return;
    TkToast.show(context, context.t.assignments.page.draftSaved);
    await Future<void>.delayed(TkMotion.of(context, const Duration(milliseconds: 900)));
    if (mounted) _openInClasses(saved.first);
  }

  void _openInClasses(AssignmentSummary a) => context.go('/classes?class=${a.classId}&tab=assignments&assignment=${a.id}');

  void _leave() {
    final s = _cubit.state;
    if (!s.draft.isEmpty && s.assignStatus != SubmitStatus.success) TkToast.show(context, context.t.assignments.page.draftKept);
    context.go(widget.classId == null ? '/classes' : '/classes?class=${widget.classId}');
  }

  void _setAnother() {
    _cubit.startAnother();
    _dropPaper = true;
    _go(AssignStep.classes);
  }

  // ---------------------------------------------------------------------------
  // Layout
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final phone = MediaQuery.sizeOf(context).width < 720;
    return BlocProvider.value(
      value: _cubit,
      child: BlocConsumer<NewAssignmentCubit, NewAssignmentState>(
        listenWhen: (a, b) => a.booting && !b.booting,
        listener: (context, s) {
          _queueGuard();
          if (s.restoredDraft) TkToast.show(context, context.t.assignments.page.draftRestored);
        },
        builder: (context, s) {
          final step = _shown(s);
          final assigned = step == AssignStep.assigned;
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  controller: _scroll,
                  child: TkPageFrame(
                    bottom: 24,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TkEntrance(
                          child: _Head(title: assigned ? context.t.assignments.page.titleSent : context.t.assignments.page.title, phone: phone, onBack: _leave),
                        ),
                        TkEntrance(
                          index: 1,
                          child: StepHeader(current: step, onTap: assigned ? null : (target) => _onStepTap(step, target)),
                        ),
                        TkEntrance(
                          index: 2,
                          child: Container(
                            constraints: BoxConstraints(minHeight: phone ? 0 : 560),
                            padding: EdgeInsets.symmetric(horizontal: phone ? 16 : 28, vertical: phone ? 20 : 26),
                            decoration: BoxDecoration(
                              color: tk.paperRaised,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: tk.rule),
                            ),
                            child: _StepSwitcher(direction: _direction, stepKey: s.booting ? 'boot' : step.route, child: _stage(s, step)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (!assigned)
                TkEntrance(
                  index: 3,
                  child: AssignFooter(step: step, state: s, onBack: () => _go(step.previous), onDraft: () => _saveDraft(step), onNext: () => _next(step)),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _stage(NewAssignmentState s, AssignStep step) {
    if (s.booting) return TkLoading(label: context.t.assignments.page.gettingReady);
    return switch (step) {
      AssignStep.classes => const ClassStep(),
      AssignStep.questions => const QuestionsStep(),
      AssignStep.settings => const SettingsStep(),
      AssignStep.review => ReviewStep(onEdit: _go),
      AssignStep.assigned => AssignedStep(onOpen: _openInClasses, onSetAnother: _setAnother),
    };
  }
}

/// "← Classes" and the page title.
class _Head extends StatelessWidget {
  const _Head({required this.title, required this.phone, required this.onBack});

  final String title;
  final bool phone;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TkPressable(
            onTap: onBack,
            semanticLabel: context.t.assignments.page.backToClasses,
            focusRadius: TkSize.radiusXs,
            builder: (context, s) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(LucideIcons.arrowLeft, size: 16, color: s.hovered ? tk.ink : tk.inkMuted),
                const SizedBox(width: 6),
                Text(context.t.assignments.page.classes, style: TkType.sans(fontSize: 14, color: s.hovered ? tk.ink : tk.inkMuted)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: TkMotion.of(context, const Duration(milliseconds: 200)),
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(
                position: Tween(begin: const Offset(0, .08), end: Offset.zero).animate(a),
                child: child,
              ),
            ),
            child: Semantics(
              key: ValueKey(title),
              header: true,
              child: Text(
                title,
                style: TkType.display(fontSize: phone ? 32 : 44, color: tk.ink).copyWith(height: 1.05),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One step to the next slides 16px in the direction of travel (240 ms) while the old one fades (140 ms).
class _StepSwitcher extends StatelessWidget {
  const _StepSwitcher({required this.direction, required this.stepKey, required this.child});

  final int direction;
  final String stepKey;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final key = ValueKey(stepKey);
    return AnimatedSwitcher(
      duration: TkMotion.of(context, const Duration(milliseconds: 240)),
      reverseDuration: TkMotion.of(context, const Duration(milliseconds: 140)),
      switchInCurve: TkMotion.easeOut,
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (current, previous) => Stack(alignment: Alignment.topLeft, children: [...previous, ?current]),
      transitionBuilder: (c, a) {
        if (c.key != key) return FadeTransition(opacity: a, child: c);
        return AnimatedBuilder(
          animation: a,
          builder: (context, inner) => Opacity(
            opacity: a.value,
            child: Transform.translate(offset: Offset(16.0 * direction * (1 - a.value), 0), child: inner),
          ),
          child: c,
        );
      },
      child: KeyedSubtree(key: key, child: child),
    );
  }
}
