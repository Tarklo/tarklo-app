import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../blocs/auth/auth_bloc.dart';
import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import 'state/today_copy.dart';
import 'state/today_cubit.dart';
import 'widgets/today_homework.dart';
import 'widgets/today_side.dart';

/// The student's Today: a greeting with the week's load and streak, the next three pieces of
/// homework (the first with the one cobalt button), just-marked work, posts from classes, Doodle,
/// today's timetable with attendance, doubts and this week's numbers. Calm side of the system.
class StudentTodayPage extends StatelessWidget {
  const StudentTodayPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(create: (_) => TodayCubit()..load(), child: const StudentTodayView());
}

/// The page body for whichever [TodayCubit] is above it (tests provide one on a fake API).
class StudentTodayView extends StatelessWidget {
  const StudentTodayView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TodayCubit, TodayState>(
      builder: (context, state) => switch (state) {
        TodayLoading() => TkLoading(label: context.t.student.today.page.loading),
        TodayError(:final message) => TkErrorState(message: message, onRetry: () => context.read<TodayCubit>().load()),
        TodayLoaded() => _Today(state: state),
      },
    );
  }
}

class _Today extends StatelessWidget {
  const _Today({required this.state});

  final TodayLoaded state;

  String _firstName(BuildContext context) {
    final fromServer = state.today.firstName.trim();
    if (fromServer.isNotEmpty) return fromServer;
    final auth = context.read<AuthBloc?>()?.state;
    if (auth is AuthSignedInAsStudent) {
      final name = auth.student.name.trim();
      if (name.isNotEmpty) return name.split(RegExp(r'\s+')).first;
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final name = _firstName(context);
    final today = state.today;
    return RefreshIndicator(
      color: tk.actionInk,
      onRefresh: () => context.read<TodayCubit>().load(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(top: 10),
        child: TkPageFrame(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TkEntrance(
                offset: -8,
                child: TkPageTitle(
                  title: name.isEmpty ? context.t.student.today.page.namaste : context.t.student.today.page.namasteName(name: name),
                  size: MediaQuery.sizeOf(context).width < 600 ? 32 : 40,
                  subtitle: Text(todayLine(today), style: TkType.sans(fontSize: 17, color: tk.inkMuted)),
                ),
              ),
              const SizedBox(height: 20),
              LayoutBuilder(
                builder: (context, c) => _Grid(width: c.maxWidth, state: state),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 7 + 5 columns with 20px gaps on desktop; one column, the homework first, below 900px.
class _Grid extends StatelessWidget {
  const _Grid({required this.width, required this.state});

  final double width;
  final TodayLoaded state;

  static const gap = 20.0;

  @override
  Widget build(BuildContext context) {
    final today = state.today;
    final homework = HomeworkSection(homework: today.homework, resume: state.resume);
    final marked = today.justMarked == null ? null : JustMarkedSection(item: today.justMarked!);
    final posts = PostsSection(posts: today.posts);
    const doodle = DoodleSection();
    final timetable = TimetableSection(entries: today.timetable);
    final doubts = DoubtsSection(doubts: today.doubts);
    final week = WeekSection(week: today.week);

    if (width < 900) {
      return _column([homework, ?marked, timetable, doodle, posts, doubts, week], start: 1);
    }
    final left = [homework, ?marked, posts];
    final right = [doodle, timetable, doubts, week];
    final unit = (width - gap) / 12;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: unit * 7, child: _column(left, start: 1)),
        const SizedBox(width: gap),
        Expanded(child: _column(right, start: 2)),
      ],
    );
  }

  /// Blocks rise into place one after another, 70ms apart.
  Widget _column(List<Widget> blocks, {required int start}) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (var i = 0; i < blocks.length; i++) ...[if (i > 0) const SizedBox(height: 16), TkEntrance(index: start + i, child: blocks[i])],
    ],
  );
}
