import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/blocs/auth/auth_bloc.dart';
import 'package:tarklo/features/student/profile/export/file_saver.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'state/teacher_profile_cubit.dart';
import 'teacher_profile_fields.dart';
import 'widgets/more_sections.dart';
import 'widgets/notify_section.dart';
import 'widgets/profile_section.dart';
import 'widgets/teaching_section.dart';
import 'widgets/zuro_section.dart';

/// The teacher's Profile and settings: one page with a section nav. The section lives in the
/// route (`/profile?section=zuro`); every field saves on its own.
class TeacherProfilePage extends StatelessWidget {
  const TeacherProfilePage({super.key, this.section});

  /// profile, teaching, zuro, notify, billing, school, account or data.
  final String? section;

  @override
  Widget build(BuildContext context) => TeacherProfileView(section: section);
}

/// The page body, with the API, file saver, sign-out and the signed-in teacher injectable for tests.
class TeacherProfileView extends StatefulWidget {
  const TeacherProfileView({super.key, this.section, this.api, this.saveFile, this.onSignOut, this.email, this.userId, this.subjects, this.sendPasswordLinkTo});

  final String? section;
  final TarkloApi? api;
  final SaveFile? saveFile;

  /// Defaults to signing out through the session.
  final VoidCallback? onSignOut;

  /// Default to the signed-in teacher.
  final String? email;
  final String? userId;
  final List<String>? subjects;
  final Future<void> Function(String email)? sendPasswordLinkTo;

  @override
  State<TeacherProfileView> createState() => _TeacherProfileViewState();
}

class _TeacherProfileViewState extends State<TeacherProfileView> {
  late final TeacherProfileCubit _cubit;
  final _scroll = ScrollController();
  final Map<TeacherSection, GlobalKey> _keys = {for (final s in TeacherSection.values) s: GlobalKey(debugLabel: s.id)};
  late TeacherSection _active = TeacherSection.fromId(widget.section) ?? TeacherSection.profile;
  bool _jumping = false;
  bool _placed = false;
  ({String? email, String id, List<String> subjects, VoidCallback? signOut})? _session;

  ({String? email, String id, List<String> subjects, VoidCallback? signOut}) _read() {
    try {
      final bloc = context.read<AuthBloc>();
      final st = bloc.state;
      if (st is AuthSignedInAsTeacher) return (email: st.teacher.email, id: st.teacher.id, subjects: st.teacher.subjects, signOut: () => bloc.add(SignOut()));
      return (email: null, id: '', subjects: const [], signOut: () => bloc.add(SignOut()));
    } catch (_) {
      return (email: null, id: '', subjects: const [], signOut: null);
    }
  }

  @override
  void initState() {
    super.initState();
    final s = _session = _read();
    _cubit = TeacherProfileCubit(
      api: widget.api,
      saveFile: widget.saveFile,
      userId: widget.userId ?? s.id,
      subjects: widget.subjects ?? s.subjects,
      sendPasswordLinkTo: widget.sendPasswordLinkTo,
    );
    _scroll.addListener(_trackActive);
    _cubit.start();
  }

  @override
  void didUpdateWidget(covariant TeacherProfileView old) {
    super.didUpdateWidget(old);
    if (old.section != widget.section) {
      final s = TeacherSection.fromId(widget.section);
      if (s != null) _scrollTo(s);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _cubit.close();
    super.dispose();
  }

  /// The section whose top has passed the top of the view.
  void _trackActive() {
    if (_jumping || !_scroll.hasClients) return;
    var current = TeacherSection.profile;
    for (final s in TeacherSection.values) {
      final ro = _keys[s]!.currentContext?.findRenderObject();
      if (ro == null || !ro.attached) continue;
      final viewport = RenderAbstractViewport.maybeOf(ro);
      if (viewport == null) continue;
      if (viewport.getOffsetToReveal(ro, 0).offset <= _scroll.offset + 60) current = s;
    }
    if (_scroll.offset >= _scroll.position.maxScrollExtent - 4) {
      // At the bottom the last sections can't reach the top; take the last one that shows.
      current = TeacherSection.values.lastWhere((s) => _keys[s]!.currentContext != null, orElse: () => current);
    }
    if (current != _active) setState(() => _active = current);
  }

  Future<void> _scrollTo(TeacherSection s, {bool animate = true}) async {
    setState(() => _active = s);
    final ctx = _keys[s]!.currentContext;
    if (ctx == null) return;
    _jumping = true;
    final reduce = TkMotion.reduced(context);
    await Scrollable.ensureVisible(ctx, duration: animate && !reduce ? const Duration(milliseconds: 420) : Duration.zero, curve: TkMotion.easeOut);
    _jumping = false;
  }

  void _pick(TeacherSection s) {
    final router = GoRouter.maybeOf(context);
    if (router != null && widget.section != s.id) router.go('/profile?section=${s.id}');
    _scrollTo(s);
  }

  void _placeOnce() {
    if (_placed) return;
    _placed = true;
    final s = TeacherSection.fromId(widget.section);
    if (s == null || s == TeacherSection.profile) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _scrollTo(s, animate: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final session = _session!;
    final email = widget.email ?? session.email;
    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<TeacherProfileCubit, TeacherProfileState>(
        buildWhen: (a, b) => a.load != b.load || a.settings != b.settings || a.subjects != b.subjects,
        builder: (context, s) {
          final Widget? state = switch (s.load) {
            TeacherProfileLoad.loading => TkLoading(label: t.teacherProfile.page.loading),
            TeacherProfileLoad.failed => TkErrorState(message: s.error ?? t.teacherProfile.page.loadError, onRetry: _cubit.start),
            TeacherProfileLoad.ready => null,
          };
          if (state == null) _placeOnce();
          final sections = state ?? _Sections(keys: _keys, settings: s.settings, subjects: s.subjects, email: email, onSignOut: widget.onSignOut ?? session.signOut);
          return LayoutBuilder(
            builder: (context, c) {
              final wide = c.maxWidth >= 900;
              final title = TkEntrance(
                child: TkPageTitle(title: t.teacherProfile.page.title, size: 40, subtitle: Text(t.teacherProfile.page.sub)),
              );
              if (wide) {
                return TkPageFrame(
                  bottom: 0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 10),
                      title,
                      const SizedBox(height: 20),
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 240,
                              child: _SideNav(active: _active, onPick: state == null ? _pick : null),
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              child: SingleChildScrollView(controller: _scroll, padding: const EdgeInsets.only(bottom: 48), child: sections),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }
              return SingleChildScrollView(
                controller: _scroll,
                padding: const EdgeInsets.only(top: 10, bottom: 32),
                child: TkPageFrame(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      title,
                      const SizedBox(height: 16),
                      _ChipNav(active: _active, onPick: state == null ? _pick : null),
                      const SizedBox(height: 16),
                      sections,
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _Sections extends StatelessWidget {
  const _Sections({required this.keys, required this.settings, required this.subjects, required this.email, required this.onSignOut});

  final Map<TeacherSection, GlobalKey> keys;
  final UserSettings settings;
  final List<String> subjects;
  final String? email;
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) {
    final boxes = {
      TeacherSection.profile: TeacherProfileSection(settings: settings, subjects: subjects, email: email),
      TeacherSection.teaching: TeachingSection(settings: settings, subjects: subjects),
      TeacherSection.zuro: TeacherZuroSection(settings: settings),
      TeacherSection.notify: TeacherNotifySection(settings: settings),
      TeacherSection.billing: const TeacherBillingSection(),
      TeacherSection.school: const TeacherSchoolSection(),
      TeacherSection.account: TeacherAccountSection(email: email, onSignOut: onSignOut),
      TeacherSection.data: const TeacherDataSection(),
    };
    var i = 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final e in boxes.entries)
          Padding(
            key: keys[e.key],
            padding: const EdgeInsets.only(bottom: 16),
            child: TkEntrance(index: 1 + i++, child: e.value),
          ),
      ],
    );
  }
}

/// The sticky section list on the left (desktop).
class _SideNav extends StatelessWidget {
  const _SideNav({required this.active, required this.onPick});

  final TeacherSection active;
  final ValueChanged<TeacherSection>? onPick;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final t = context.t;
    return Semantics(
      container: true,
      label: t.teacherProfile.page.navLabel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final s in TeacherSection.values)
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: TkPressable(
                onTap: onPick == null ? null : () => onPick!(s),
                semanticLabel: s.label(t),
                focusRadius: 12,
                pressScale: .98,
                builder: (context, st) {
                  final on = s == active;
                  return AnimatedContainer(
                    duration: TkMotion.of(context, TkMotion.hover),
                    curve: TkMotion.easeOut,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: on ? tk.paperRaised : (st.hovered ? tk.paperSunk : Colors.transparent),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: on ? tk.rule : Colors.transparent),
                      boxShadow: on ? TkShadow.raise(context) : null,
                    ),
                    child: Row(
                      children: [
                        Icon(s.icon, size: 17, color: on || st.hovered ? tk.ink : tk.inkMuted),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            s.label(t),
                            style: TkType.sans(fontSize: 14.5, fontWeight: on ? FontWeight.w600 : FontWeight.w400, color: on || st.hovered ? tk.ink : tk.inkMuted),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

/// The section list as a row of chips (narrow screens).
class _ChipNav extends StatelessWidget {
  const _ChipNav({required this.active, required this.onPick});

  final TeacherSection active;
  final ValueChanged<TeacherSection>? onPick;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final s in TeacherSection.values) ...[
            TkChoiceChip(label: s.label(t), icon: s.icon, selected: s == active, onTap: onPick == null ? null : () => onPick!(s)),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}
