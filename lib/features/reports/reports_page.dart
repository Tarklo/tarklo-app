import 'package:flutter/foundation.dart' show mapEquals;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../ui/ui.dart';
import 'state/export_cubit.dart';
import 'state/reports_cubit.dart';
import 'widgets/class_view.dart';
import 'widgets/report_header.dart';
import 'widgets/student_view.dart';

/// Reports: how the teacher's classes are doing, or one student. The class tab, the student
/// and the period live in the route (`/reports?class=<id>&student=<uuid>&weeks=<n>`), so
/// reload and back work. Classes → Students → Report links straight to one student.
class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key, this.classId, this.studentId});

  final int? classId;
  final String? studentId;

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  final _reports = ReportsCubit();
  final _export = ExportCubit();
  final _scroll = ScrollController();
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    int? weeks;
    try {
      weeks = int.tryParse(GoRouter.maybeOf(context)?.state.uri.queryParameters['weeks'] ?? '');
    } catch (_) {
      weeks = null;
    }
    _reports.start(classId: widget.classId, studentId: widget.studentId, weeks: weeks);
  }

  @override
  void didUpdateWidget(covariant ReportsPage old) {
    super.didUpdateWidget(old);
    if (old.classId != widget.classId || old.studentId != widget.studentId) {
      _reports.applyRoute(classId: widget.classId, studentId: widget.studentId);
    }
  }

  @override
  void dispose() {
    _reports.close();
    _export.close();
    _scroll.dispose();
    super.dispose();
  }

  void _syncUrl(BuildContext context, ReportsState s) {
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

  void _toTop() {
    if (!_scroll.hasClients || _scroll.offset < 40) return;
    if (TkMotion.reduced(context)) {
      _scroll.jumpTo(0);
    } else {
      _scroll.animateTo(0, duration: const Duration(milliseconds: 380), curve: TkMotion.easeOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ReportsCubit>.value(value: _reports),
        BlocProvider<ExportCubit>.value(value: _export),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<ReportsCubit, ReportsState>(listenWhen: (a, b) => b.classesLoad == Load.ready && a.route != b.route, listener: _syncUrl),
          BlocListener<ReportsCubit, ReportsState>(
            listenWhen: (a, b) => a.view != b.view || (b.view == ReportsView.student && a.studentId != b.studentId),
            listener: (context, s) => _toTop(),
          ),
          BlocListener<ExportCubit, ExportState>(
            listenWhen: (a, b) => a.savedTick != b.savedTick,
            listener: (context, e) => TkToast.show(context, e.savedMessage, icon: LucideIcons.download),
          ),
        ],
        child: SingleChildScrollView(
          controller: _scroll,
          padding: const EdgeInsets.only(top: 8),
          child: const TkPageFrame(child: _Body()),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportsCubit, ReportsState>(
      buildWhen: (a, b) => a.classesLoad != b.classesLoad || a.view != b.view || a.classes != b.classes,
      builder: (context, s) {
        final cubit = context.read<ReportsCubit>();
        final Widget content;
        if (s.classesLoad == Load.failed) {
          content = TkErrorState(message: s.classesError ?? ReportsCubit.classesErrorText, onRetry: cubit.retry);
        } else if (s.classesLoad != Load.ready) {
          content = const TkLoading(label: 'Loading your reports…');
        } else if (s.classes.isEmpty) {
          content = TkEmptyState(
            art: const Icon(LucideIcons.usersRound, size: 32),
            title: 'No classes yet',
            body: 'Reports fill in once you have a class and its marked work. Start with a class.',
            action: TkButton(label: 'Create a class', icon: LucideIcons.plus, onPressed: () => GoRouter.maybeOf(context)?.go('/classes')),
          );
        } else {
          content = s.view == ReportsView.student ? const StudentView() : const ClassView();
        }
        final ready = s.classesLoad == Load.ready && s.classes.isNotEmpty;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const TkEntrance(offset: -8, child: ReportHeader()),
            const SizedBox(height: 20),
            if (ready) ...[const ExportPanel(), const TkEntrance(index: 1, child: ReportFilters()), const SizedBox(height: 18)],
            AnimatedSwitcher(
              duration: TkMotion.of(context, const Duration(milliseconds: 220)),
              switchInCurve: TkMotion.easeOut,
              layoutBuilder: (current, previous) => Stack(alignment: Alignment.topCenter, children: [...previous, ?current]),
              child: KeyedSubtree(key: ValueKey('${s.classesLoad}|${s.view}|${s.classes.isEmpty}'), child: content),
            ),
          ],
        );
      },
    );
  }
}
