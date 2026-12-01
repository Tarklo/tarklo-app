import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import 'package:tarklo/ui/ui.dart';

import 'progress_logic.dart';
import 'state/progress_cubit.dart';
import 'widgets/goal_family.dart';
import 'widgets/marks_chart.dart';
import 'widgets/progress_numbers.dart';
import 'widgets/progress_panels.dart';
import 'widgets/progress_parts.dart';

/// My progress: how the student is doing against their own past, by subject. The subject
/// lives in the route (`/student/progress?class=<id>`). No ranks, no class comparisons.
class StudentProgressPage extends StatelessWidget {
  const StudentProgressPage({super.key, this.classId});

  final int? classId;

  @override
  Widget build(BuildContext context) => StudentProgressView(classId: classId);
}

/// The page body, with an injectable API for tests.
class StudentProgressView extends StatefulWidget {
  const StudentProgressView({super.key, this.classId, this.api, this.today});

  final int? classId;
  final TarkloApi? api;

  /// Fixes "today" for the activity grid in tests.
  final DateTime? today;

  @override
  State<StudentProgressView> createState() => _StudentProgressViewState();
}

class _StudentProgressViewState extends State<StudentProgressView> {
  late final ProgressCubit _cubit = ProgressCubit(api: widget.api);

  @override
  void initState() {
    super.initState();
    _cubit.start(classId: widget.classId);
  }

  @override
  void didUpdateWidget(covariant StudentProgressView old) {
    super.didUpdateWidget(old);
    if (old.classId != widget.classId) _cubit.selectClass(widget.classId);
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  void _select(int? classId) {
    final router = GoRouter.maybeOf(context);
    if (router == null) {
      _cubit.selectClass(classId);
      return;
    }
    router.go(classId == null ? '/student/progress' : '/student/progress?class=$classId');
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 10),
        child: TkPageFrame(
          child: BlocBuilder<ProgressCubit, ProgressState>(
            builder: (context, s) => _Body(state: s, cubit: _cubit, onSelect: _select, today: widget.today),
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.state, required this.cubit, required this.onSelect, this.today});

  final ProgressState state;
  final ProgressCubit cubit;
  final ValueChanged<int?> onSelect;
  final DateTime? today;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final Widget content;
    if (s.load == ProgressLoad.failed) {
      content = TkErrorState(message: s.error ?? ProgressCubit.loadErrorText, onRetry: cubit.retry);
    } else if (s.load == ProgressLoad.loading || s.progress == null) {
      content = TkLoading(label: context.t.student.progress.page.loading);
    } else if (s.classes.isEmpty) {
      content = TkEmptyState(
        art: Icon(LucideIcons.chartLine, size: 32, color: context.tk.inkMuted),
        title: context.t.student.progress.page.emptyTitle,
        body: context.t.student.progress.page.emptyBody,
        action: TkButton(label: context.t.student.progress.page.join, icon: LucideIcons.plus, onPressed: () => GoRouter.maybeOf(context)?.go('/student/classes')),
      );
    } else {
      content = _Loaded(state: s, cubit: cubit, today: today);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TkEntrance(
          child: _Header(state: s, onSelect: onSelect),
        ),
        const SizedBox(height: 20),
        if (s.switchError != null) ...[_SwitchError(message: s.switchError!, onRetry: cubit.retrySwitch), const SizedBox(height: 16)],
        AnimatedOpacity(
          opacity: s.switching ? .55 : 1,
          duration: TkMotion.of(context, const Duration(milliseconds: 180)),
          child: AnimatedSwitcher(
            duration: TkMotion.of(context, const Duration(milliseconds: 220)),
            child: KeyedSubtree(key: ValueKey(s.load), child: content),
          ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.state, required this.onSelect});

  final ProgressState state;
  final ValueChanged<int?> onSelect;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final classes = state.classes;
    final filter = classes.isEmpty
        ? null
        : SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: TkTabs<int?>(
              tabs: [
                TkTab(value: null, label: context.t.student.progress.page.allSubjects),
                for (final c in classes) TkTab(value: c.id, label: subjectLabel(c, classes)),
              ],
              selected: classes.any((c) => c.id == state.classId) ? state.classId : null,
              onChanged: onSelect,
            ),
          );
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.t.student.progress.page.title, style: TkType.display(fontSize: 40, color: tk.ink).copyWith(height: 1.05)),
        const SizedBox(height: 6),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(LucideIcons.shieldCheck, size: 16, color: tk.inkMuted),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(context.t.student.progress.page.sub, style: TkType.sans(fontSize: 15, color: tk.inkMuted)),
            ),
          ],
        ),
      ],
    );
    return LayoutBuilder(
      builder: (context, c) {
        if (filter == null) return title;
        if (c.maxWidth < 1000) {
          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [title, const SizedBox(height: 16), filter]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(child: title),
            const SizedBox(width: 16),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: c.maxWidth * .55),
              child: filter,
            ),
          ],
        );
      },
    );
  }
}

class _Loaded extends StatelessWidget {
  const _Loaded({required this.state, required this.cubit, this.today});

  final ProgressState state;
  final ProgressCubit cubit;
  final DateTime? today;

  @override
  Widget build(BuildContext context) {
    final p = state.progress!;
    final cls = state.classes.where((c) => c.id == state.classId).firstOrNull;
    final subject = cls == null ? null : subjectLabel(cls, state.classes);
    final marks = ProgressBox(
      title: context.t.student.progress.marks.title,
      trailing: p.marks.isEmpty ? null : Text(context.t.student.progress.marks.last(n: p.marks.length)),
      child: p.marks.isEmpty
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Text(
                context.t.student.progress.marks.empty,
                textAlign: TextAlign.center,
                style: TkType.sans(fontSize: 14, color: context.tk.inkMuted),
              ),
            )
          : MarksChart(marks: p.marks, ownAverage: p.ownAverage, drawKey: state.classId),
    );
    final chapters = ChaptersPanel(chapters: p.chapters, classes: state.classes, showSubject: state.classId == null);
    final lost = LostMarksPanel(lost: p.lostMarks, missed: p.missedPoints);
    final activity = ActivityPanel(activity: p.activity, today: today);
    final goal = GoalPanel(state: state, cubit: cubit, subject: subject);
    final family = FamilyPanel(state: state, cubit: cubit);

    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= 1000;
        final mid = c.maxWidth >= 680;
        Widget rise(int i, Widget w) => TkEntrance(index: i, child: w);
        final children = <Widget>[
          ProgressNumbers(progress: p, subject: subject),
          const SizedBox(height: 16),
          if (wide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: rise(4, marks)),
                const SizedBox(width: 16),
                SizedBox(width: 400, child: rise(5, chapters)),
              ],
            )
          else ...[
            rise(4, marks),
            const SizedBox(height: 16),
            rise(5, chapters),
          ],
          const SizedBox(height: 16),
          if (wide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: rise(6, lost)),
                const SizedBox(width: 16),
                Expanded(child: rise(7, activity)),
                const SizedBox(width: 16),
                Expanded(child: Column(children: [rise(8, goal), const SizedBox(height: 16), rise(9, family)])),
              ],
            )
          else if (mid) ...[
            ProgressColumns(children: [rise(6, lost), rise(7, activity)]),
            const SizedBox(height: 16),
            ProgressColumns(children: [rise(8, goal), rise(9, family)]),
          ] else ...[
            rise(6, lost),
            const SizedBox(height: 16),
            rise(7, activity),
            const SizedBox(height: 16),
            rise(8, goal),
            const SizedBox(height: 16),
            rise(9, family),
          ],
        ];
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
      },
    );
  }
}

class _SwitchError extends StatelessWidget {
  const _SwitchError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkShake(
      trigger: message,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusMd),
          border: Border.all(color: tk.rule),
        ),
        child: Row(
          children: [
            Icon(LucideIcons.circleAlert, size: 16, color: tk.danger),
            const SizedBox(width: 8),
            Expanded(
              child: Text(message, style: TkType.sans(fontSize: 14, color: tk.ink)),
            ),
            const SizedBox(width: 8),
            TkButton(label: context.t.student.progress.page.tryAgain, icon: LucideIcons.refreshCw, variant: TkButtonVariant.ghost, size: TkButtonSize.sm, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
