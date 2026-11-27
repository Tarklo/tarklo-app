import 'package:flutter/foundation.dart' show mapEquals;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import 'state/doubts_cubit.dart';
import 'state/doubts_state.dart';
import 'widgets/group_card.dart';
import 'widgets/inbox.dart';
import 'widgets/zuro_summary.dart';

/// Doubts: what students passed on to the teacher. The server's groups (by class and assignment
/// question) on the left, the inbox on the right. The class filter and the opened doubt live in
/// the route (`/doubts?class=<id>&doubt=<id>`), so reload, back and notification links work.
class TeacherDoubtsPage extends StatefulWidget {
  const TeacherDoubtsPage({super.key, this.doubtId, this.classId});

  final int? doubtId;
  final int? classId;

  @override
  State<TeacherDoubtsPage> createState() => _TeacherDoubtsPageState();
}

class _TeacherDoubtsPageState extends State<TeacherDoubtsPage> {
  late final DoubtsCubit _cubit = DoubtsCubit()..start(classId: widget.classId, doubtId: widget.doubtId);

  @override
  void didUpdateWidget(covariant TeacherDoubtsPage old) {
    super.didUpdateWidget(old);
    if (old.classId != widget.classId || old.doubtId != widget.doubtId) {
      _cubit.applyRoute(classId: widget.classId, doubtId: widget.doubtId);
    }
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider.value(value: _cubit, child: const DoubtsView());
}

/// The screen, given a [DoubtsCubit] above it. Keeps the route in step with the cubit and shows
/// its confirmations as toasts.
class DoubtsView extends StatelessWidget {
  const DoubtsView({super.key});

  void _syncUrl(BuildContext context, DoubtsState s) {
    final router = GoRouter.maybeOf(context);
    if (router == null) return;
    final target = Uri.parse(s.route);
    try {
      final now = router.state.uri;
      if (now.path == target.path && mapEquals(now.queryParameters, target.queryParameters)) return;
    } catch (_) {
      // No route state yet; go anyway.
    }
    router.go(s.route);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<DoubtsCubit, DoubtsState>(listenWhen: (a, b) => a.route != b.route, listener: _syncUrl),
        BlocListener<DoubtsCubit, DoubtsState>(listenWhen: (a, b) => a.noticeTick != b.noticeTick && b.notice != null, listener: (context, s) => TkToast.show(context, s.notice!)),
      ],
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 8),
        child: const TkPageFrame(child: _Body()),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoubtsCubit, DoubtsState>(
      buildWhen: (a, b) => a.status != b.status || a.classes != b.classes || a.classId != b.classId,
      builder: (context, s) {
        final cubit = context.read<DoubtsCubit>();
        final Widget content;
        if (s.status == DoubtsLoad.failed) {
          content = TkErrorState(message: s.error ?? DoubtsCubit.loadErrorText, onRetry: cubit.retry);
        } else if (s.status == DoubtsLoad.loading) {
          content = const TkLoading(label: 'Loading doubts…');
        } else if (s.classes.isEmpty) {
          content = TkEmptyState(
            art: Icon(LucideIcons.usersRound, size: 32, color: context.tk.inkMuted),
            title: 'No classes yet',
            body: 'Doubts arrive here once students in your classes ask. Start with a class.',
            action: TkButton(label: 'Create a class', icon: LucideIcons.plus, onPressed: () => GoRouter.maybeOf(context)?.go('/classes')),
          );
        } else {
          content = const _Columns();
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TkEntrance(
              child: _Header(classes: s.classes, classId: s.classId, onClass: cubit.chooseClass),
            ),
            const SizedBox(height: 18),
            AnimatedSwitcher(
              duration: TkMotion.of(context, const Duration(milliseconds: 220)),
              child: KeyedSubtree(key: ValueKey('${s.status}-${s.classId}'), child: content),
            ),
          ],
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.classes, required this.classId, required this.onClass});

  final List<ClassRef> classes;
  final int? classId;
  final ValueChanged<int?> onClass;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final filter = classes.length < 2
        ? null
        : SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: TkTabs<int?>(
              selected: classId,
              onChanged: onClass,
              tabs: [
                const TkTab(value: null, label: 'All classes'),
                for (final c in classes) TkTab(value: c.id, label: c.name),
              ],
            ),
          );
    return LayoutBuilder(
      builder: (context, c) {
        final narrow = c.maxWidth < 860;
        final title = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Doubts',
              style: TkType.display(fontSize: narrow ? 32 : 40, color: tk.ink).copyWith(height: 1.05),
            ),
            const SizedBox(height: 6),
            Text('What students asked and passed on to you, grouped by where they got stuck.', style: TkType.sans(fontSize: 15, color: tk.inkMuted)),
          ],
        );
        if (filter == null) return Padding(padding: const EdgeInsets.only(top: 10), child: title);
        if (narrow) {
          return Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [title, const SizedBox(height: 14), filter]),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(child: title),
              const SizedBox(width: 16),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: c.maxWidth * .5),
                child: filter,
              ),
            ],
          ),
        );
      },
    );
  }
}

/// The groups and counts beside the inbox; stacked when narrow.
class _Columns extends StatelessWidget {
  const _Columns();

  @override
  Widget build(BuildContext context) {
    const main = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TkEntrance(index: 1, child: ZuroSummary()),
        SizedBox(height: 14),
        TkEntrance(index: 2, child: DoubtStatsRow()),
        SizedBox(height: 14),
        GroupList(),
      ],
    );
    const inbox = TkEntrance(index: 2, child: DoubtInbox());
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth < 1000) {
          return const Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [main, SizedBox(height: 20), inbox]);
        }
        return const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: main),
            SizedBox(width: 20),
            SizedBox(width: 440, child: inbox),
          ],
        );
      },
    );
  }
}
