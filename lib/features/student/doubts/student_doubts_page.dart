import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'state/doubts_cubit.dart';
import 'state/doubts_logic.dart';
import 'widgets/doubt_list.dart';
import 'widgets/doubt_thread.dart';

/// My doubts: questions Doodle passed to the student's teachers, and their replies. The list has
/// Open and Solved tabs; the chosen doubt and tab live in the URL (`?doubt=&tab=`).
class StudentDoubtsPage extends StatelessWidget {
  const StudentDoubtsPage({super.key, this.doubtId, this.tab});

  final int? doubtId;

  /// open or solved.
  final String? tab;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DoubtsCubit()..load(doubtId: doubtId, tab: tab),
      child: StudentDoubtsView(doubtId: doubtId, tab: tab),
    );
  }
}

/// The screen under a [DoubtsCubit] (tests provide their own).
class StudentDoubtsView extends StatefulWidget {
  const StudentDoubtsView({super.key, this.doubtId, this.tab});

  final int? doubtId;
  final String? tab;

  @override
  State<StudentDoubtsView> createState() => _StudentDoubtsViewState();
}

class _StudentDoubtsViewState extends State<StudentDoubtsView> {
  final _threadKey = GlobalKey();

  DoubtsCubit get _cubit => context.read<DoubtsCubit>();

  @override
  void didUpdateWidget(covariant StudentDoubtsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Back, forward or a notification link changed the URL.
    if (widget.doubtId != oldWidget.doubtId || widget.tab != oldWidget.tab) {
      if (widget.doubtId != _cubit.state.selectedId || (widget.tab != null && widget.tab != _cubit.state.tab.wire)) {
        _cubit.sync(doubtId: widget.doubtId, tab: widget.tab);
      }
    }
  }

  void _go(int? doubtId, DoubtsTab tab) {
    final q = [if (doubtId != null) 'doubt=$doubtId', 'tab=${tab.wire}'].join('&');
    GoRouter.maybeOf(context)?.go('/student/doubts?$q');
  }

  Future<void> _tab(DoubtsTab tab) async {
    await _cubit.selectTab(tab);
    if (mounted) _go(_cubit.state.selectedId, tab);
  }

  void _select(int id, {required bool stacked}) {
    _cubit.select(id);
    _go(id, _cubit.state.tab);
    if (stacked) {
      // The thread sits under the list on narrow screens: bring it into view.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final c = _threadKey.currentContext;
        if (c != null && c.mounted) Scrollable.ensureVisible(c, duration: TkMotion.of(context, const Duration(milliseconds: 320)), curve: TkMotion.easeOut);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final stacked = c.maxWidth < 960;
        return SingleChildScrollView(
          child: TkPageFrame(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 10),
                TkEntrance(
                  child: TkPageTitle(
                    title: context.t.student.doubts.page.title,
                    size: c.maxWidth < 720 ? 32 : 40,
                    subtitle: Text(context.t.student.doubts.page.subtitle),
                    trailing: c.maxWidth < 560
                        ? null
                        : TkButton(
                            label: context.t.student.doubts.page.askDoodle,
                            icon: LucideIcons.messageCircle,
                            variant: TkButtonVariant.outline,
                            onPressed: () => GoRouter.maybeOf(context)?.go('/student/doodle'),
                          ),
                  ),
                ),
                if (c.maxWidth < 560) ...[
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TkButton(
                      label: context.t.student.doubts.page.askDoodle,
                      icon: LucideIcons.messageCircle,
                      variant: TkButtonVariant.outline,
                      onPressed: () => GoRouter.maybeOf(context)?.go('/student/doodle'),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                TkSplit(
                  listWidth: 400,
                  gap: 20,
                  list: TkEntrance(
                    index: 1,
                    child: DoubtList(
                      onTab: _tab,
                      onSelect: (id) => _select(id, stacked: stacked),
                    ),
                  ),
                  detail: TkEntrance(
                    index: 2,
                    child: KeyedSubtree(key: _threadKey, child: const DoubtThread()),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
