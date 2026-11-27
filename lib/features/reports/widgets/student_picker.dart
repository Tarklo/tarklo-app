// The student picker for the One student view: a pill anchor and a dropdown with search,
// students grouped by class. Opens like every Tarklo menu (fade, 6px rise, scale .97 on a
// spring, anchored to its corner); Escape and an outside click close it.

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/reports_cubit.dart';
import 'report_parts.dart';

class StudentPicker extends StatefulWidget {
  const StudentPicker({super.key});

  @override
  State<StudentPicker> createState() => _StudentPickerState();
}

class _StudentPickerState extends State<StudentPicker> with SingleTickerProviderStateMixin {
  final _link = LayerLink();
  final _portal = OverlayPortalController();
  final _search = TextEditingController();
  final _searchFocus = FocusNode();
  late final AnimationController _c = AnimationController(vsync: this, duration: TkMotion.menuOpen, reverseDuration: TkMotion.menuClose);
  String _query = '';

  bool get _open => _portal.isShowing;

  void _toggle() {
    if (_open) {
      _close();
      return;
    }
    context.read<ReportsCubit>().loadRosters();
    _search.clear();
    _query = '';
    _c.duration = TkMotion.of(context, TkMotion.menuOpen);
    _c.reverseDuration = TkMotion.of(context, TkMotion.menuClose);
    _portal.show();
    setState(() {});
    _c.forward(from: 0);
    WidgetsBinding.instance.addPostFrameCallback((_) => _searchFocus.requestFocus());
  }

  Future<void> _close() async {
    if (!_open) return;
    await _c.reverse();
    if (mounted) {
      _portal.hide();
      setState(() {});
    }
  }

  @override
  void dispose() {
    _c.dispose();
    _search.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportsCubit, ReportsState>(
      buildWhen: (a, b) => a.student != b.student || a.studentId != b.studentId || a.rosters != b.rosters || a.classes != b.classes,
      builder: (context, s) {
        final r = s.student?.student.id == s.studentId ? s.student : null;
        final entry = s.studentEntry;
        final name = r?.student.name ?? entry?.student.name ?? 'Pick a student';
        final initials = r?.student.initials ?? entry?.student.initials;
        final cls = r?.classInfo.name ?? s.classById(s.studentClassId)?.name;
        return CompositedTransformTarget(
          link: _link,
          child: OverlayPortal(
            controller: _portal,
            overlayChildBuilder: _overlay,
            child: PillAnchor(
              label: name,
              trailingNote: cls,
              open: _open,
              onTap: _toggle,
              semanticLabel: 'Choose a student. Now showing $name',
              leading: initials == null
                  ? Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(color: context.tk.paperSunk, shape: BoxShape.circle),
                      child: Icon(LucideIcons.userRound, size: 18, color: context.tk.inkMuted),
                    )
                  : TkAvatar(initials: initials, seed: s.studentId, size: 34),
            ),
          ),
        );
      },
    );
  }

  Widget _overlay(BuildContext context) {
    final tk = context.tk;
    final a = CurvedAnimation(parent: _c, curve: TkMotion.spring, reverseCurve: Curves.easeIn);
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(behavior: HitTestBehavior.translucent, onTap: _close),
        ),
        CompositedTransformFollower(
          link: _link,
          targetAnchor: Alignment.bottomLeft,
          followerAnchor: Alignment.topLeft,
          offset: const Offset(0, 8),
          child: CallbackShortcuts(
            bindings: {const SingleActivator(LogicalKeyboardKey.escape): _close},
            child: FocusScope(
              autofocus: true,
              child: AnimatedBuilder(
                animation: a,
                builder: (context, child) => Opacity(
                  opacity: _c.value.clamp(0, 1),
                  child: Transform.translate(
                    offset: Offset(0, 6 * (1 - a.value)),
                    child: Transform.scale(scale: .97 + .03 * a.value, alignment: Alignment.topLeft, child: child),
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: 300,
                    constraints: const BoxConstraints(maxHeight: 380),
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: tk.paperRaised,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: tk.rule),
                      boxShadow: TkShadow.float(context),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(2, 2, 2, 6),
                          child: TkSearchField(
                            controller: _search,
                            focusNode: _searchFocus,
                            hint: 'Find a student',
                            onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
                          ),
                        ),
                        Flexible(child: BlocBuilder<ReportsCubit, ReportsState>(builder: (context, s) => _list(context, s))),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _list(BuildContext context, ReportsState s) {
    final tk = context.tk;
    final cubit = context.read<ReportsCubit>();
    if (s.rostersLoad == Load.failed) {
      return TkErrorState(message: s.rostersError ?? ReportsCubit.rostersErrorText, onRetry: () => cubit.loadRosters(force: true), padding: const EdgeInsets.all(16));
    }
    if (s.rostersLoad != Load.ready) return const TkLoading(padding: EdgeInsets.all(24));
    final watched = {for (final w in (s.contextOverview ?? s.overview)?.watchlist ?? const <WatchlistStudent>[]) '${w.classId}|${w.student.id}'};
    final groups = <Widget>[];
    var i = 0;
    for (final c in s.classes) {
      final matches = (s.rosters[c.id] ?? const <ClassStudent>[]).where((st) => _query.isEmpty || st.student.name.toLowerCase().contains(_query)).toList();
      if (matches.isEmpty) continue;
      groups.add(Padding(padding: const EdgeInsets.fromLTRB(10, 8, 10, 4), child: TkOverline(c.name)));
      for (final st in matches) {
        final current = st.student.id == s.studentId && c.id == s.studentClassId;
        final index = i++;
        groups.add(
          _stagger(
            index,
            TkPressable(
              onTap: () async {
                await _close();
                cubit.openStudent(st.student.id, classId: c.id);
              },
              semanticLabel: '${st.student.name}, ${c.name}',
              focusRadius: 9,
              pressScale: .98,
              builder: (context, p) => AnimatedContainer(
                duration: TkMotion.of(context, TkMotion.hover),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: p.hovered ? tk.paperSunk : Colors.transparent, borderRadius: BorderRadius.circular(9)),
                child: Row(
                  children: [
                    TkAvatar(initials: st.student.initials, seed: st.student.id, size: 26),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        st.student.name,
                        overflow: TextOverflow.ellipsis,
                        style: TkType.sans(fontSize: 14, fontWeight: current ? FontWeight.w600 : FontWeight.w400, color: current ? tk.cobalt : tk.ink),
                      ),
                    ),
                    if (watched.contains('${c.id}|${st.student.id}')) Text('to watch', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                    if (current) ...[const SizedBox(width: 6), Icon(LucideIcons.check, size: 16, color: tk.cobalt)],
                  ],
                ),
              ),
            ),
          ),
        );
      }
    }
    if (groups.isEmpty) {
      final none = s.rosters.values.every((l) => l.isEmpty);
      return Padding(
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
        child: Text(none ? 'No students have joined your classes yet.' : 'No one matches "$_query".', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
      );
    }
    return ListView(shrinkWrap: true, padding: EdgeInsets.zero, children: groups);
  }

  /// Items follow the menu in 30ms apart (only the first few, so long lists stay quick).
  Widget _stagger(int index, Widget child) {
    final start = ((40 + index.clamp(0, 8) * 30) / 400).clamp(0.0, .8);
    final anim = CurvedAnimation(
      parent: _c,
      curve: Interval(start, 1, curve: TkMotion.easeOut),
    );
    return AnimatedBuilder(
      animation: anim,
      builder: (context, c) => _c.status == AnimationStatus.reverse
          ? c!
          : Opacity(
              opacity: anim.value,
              child: Transform.translate(offset: Offset(0, 4 * (1 - anim.value)), child: c),
            ),
      child: child,
    );
  }
}
