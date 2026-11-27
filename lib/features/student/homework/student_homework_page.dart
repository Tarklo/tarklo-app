import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../ui/ui.dart';
import 'state/homework_cubit.dart';
import 'state/homework_logic.dart';
import 'widgets/homework_detail.dart';
import 'widgets/homework_list.dart';
import 'widgets/homework_parts.dart';
import 'widgets/week_strip.dart';

/// All homework across classes: the week ahead with a dot per thing due, To do (grouped Today,
/// This week, Later), Done and Missed, a class filter, and the chosen piece's details beside the
/// list. Everything chosen lives in the URL: `/student/homework?assignment=12&tab=missed&class=4`.
class StudentHomeworkPage extends StatelessWidget {
  const StudentHomeworkPage({super.key, this.assignmentId, this.tab, this.classId});

  final int? assignmentId;

  /// todo, done or missed.
  final String? tab;
  final int? classId;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => HomeworkCubit()..load(),
    child: StudentHomeworkView(assignmentId: assignmentId, tab: tab, classId: classId),
  );
}

/// The page body for whichever [HomeworkCubit] is above it (tests provide one on a fake API, and a fixed [now]).
class StudentHomeworkView extends StatelessWidget {
  const StudentHomeworkView({super.key, this.assignmentId, this.tab, this.classId, this.now});

  final int? assignmentId;
  final String? tab;
  final int? classId;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeworkCubit, HomeworkState>(
      buildWhen: (a, b) => a.load != b.load || a.items != b.items || a.classes != b.classes || a.error != b.error,
      builder: (context, state) => switch (state.load) {
        HomeworkLoad.loading => const TkLoading(label: 'Loading your homework…'),
        HomeworkLoad.error => TkErrorState(message: state.error, onRetry: () => context.read<HomeworkCubit>().load()),
        HomeworkLoad.loaded => _Homework(state: state, assignmentId: assignmentId, tab: tab, classId: classId, now: now ?? DateTime.now()),
      },
    );
  }
}

class _Homework extends StatelessWidget {
  const _Homework({required this.state, required this.assignmentId, required this.tab, required this.classId, required this.now});

  final HomeworkState state;
  final int? assignmentId;
  final String? tab;
  final int? classId;
  final DateTime now;

  static const _wideAt = 980.0;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final classId = effectiveClass(state.classes, this.classId);
    final tab = effectiveTab(state.items, tab: this.tab, assignmentId: assignmentId);
    final visible = itemsIn(state.items, tab, classId: classId);
    final counts = tabCounts(state.items, classId: classId);
    final days = weekStrip(state.items, now, classId: classId);

    void go({int? assignment, required HomeworkTab tab, int? klass}) => context.go(homeworkLocation(assignmentId: assignment, tab: tab, classId: klass));

    return RefreshIndicator(
      color: tk.cobalt,
      onRefresh: () => context.read<HomeworkCubit>().load(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(top: 10),
        child: TkPageFrame(
          child: LayoutBuilder(
            builder: (context, c) {
              final wide = c.maxWidth >= _wideAt;
              final selected = selectedIn(visible, assignmentId, fallbackToFirst: wide);
              final filter = state.classes.length < 2
                  ? null
                  : ClassFilter(
                      classes: state.classes,
                      selected: classId,
                      onChanged: (id) => go(tab: tab, klass: id),
                    );

              void select(StudentAssignment a) {
                // On a phone the open piece folds away when tapped again.
                final collapse = !wide && a.id == selected?.id;
                go(assignment: collapse ? null : a.id, tab: tab, klass: classId);
              }

              final list = HomeworkList(
                tab: tab,
                items: visible,
                selectedId: selected?.id,
                onSelect: select,
                now: now,
                inlineDetail: wide ? null : (a) => HomeworkDetail(item: a, now: now),
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TkEntrance(
                    offset: -8,
                    child: TkPageTitle(
                      title: 'Homework',
                      size: c.maxWidth < 600 ? 32 : 40,
                      subtitle: const Text('Everything your teachers set, by when it’s due.'),
                      trailing: wide ? filter : null,
                    ),
                  ),
                  if (!wide && filter != null) ...[const SizedBox(height: 14), Align(alignment: Alignment.centerLeft, child: filter)],
                  const SizedBox(height: 20),
                  TkEntrance(index: 1, child: WeekStrip(days: days)),
                  const SizedBox(height: 18),
                  TkEntrance(
                    index: 2,
                    child: HomeworkTabs(
                      selected: tab,
                      counts: counts,
                      onChanged: (t) => go(tab: t, klass: classId),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TkEntrance(
                    index: 3,
                    child: wide
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: list),
                              const SizedBox(width: 20),
                              SizedBox(
                                width: 400,
                                child: selected == null ? const SizedBox.shrink() : HomeworkDetail(item: selected, now: now),
                              ),
                            ],
                          )
                        : list,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
