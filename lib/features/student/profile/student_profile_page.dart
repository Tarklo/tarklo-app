import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/blocs/auth/auth_bloc.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import 'export/file_saver.dart';
import 'profile_fields.dart';
import 'state/profile_cubit.dart';
import 'widgets/account_section.dart';
import 'widgets/details_sections.dart';
import 'widgets/family_section.dart';
import 'widgets/settings_sections.dart';

/// Profile and settings: one page with a section nav. The section lives in the route
/// (`/student/profile?section=family`); every field saves on its own.
class StudentProfilePage extends StatelessWidget {
  const StudentProfilePage({super.key, this.section});

  /// profile, language, notify, family, privacy or account.
  final String? section;

  @override
  Widget build(BuildContext context) => StudentProfileView(section: section);
}

/// The page body, with injectable API, file saver and sign-out for tests.
class StudentProfileView extends StatefulWidget {
  const StudentProfileView({super.key, this.section, this.api, this.saveFile, this.onSignOut, this.email});

  final String? section;
  final TarkloApi? api;
  final SaveFile? saveFile;

  /// Defaults to signing out through the session.
  final VoidCallback? onSignOut;

  /// Defaults to the signed-in student's email.
  final String? email;

  @override
  State<StudentProfileView> createState() => _StudentProfileViewState();
}

class _StudentProfileViewState extends State<StudentProfileView> {
  late final ProfileCubit _cubit = ProfileCubit(api: widget.api, saveFile: widget.saveFile);
  final _scroll = ScrollController();
  final Map<ProfileSection, GlobalKey> _keys = {for (final s in ProfileSection.values) s: GlobalKey(debugLabel: s.id)};
  late ProfileSection _active = ProfileSection.fromId(widget.section) ?? ProfileSection.profile;
  bool _jumping = false;
  bool _placed = false;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_trackActive);
    _cubit.start();
  }

  @override
  void didUpdateWidget(covariant StudentProfileView old) {
    super.didUpdateWidget(old);
    if (old.section != widget.section) {
      final s = ProfileSection.fromId(widget.section);
      if (s != null) _scrollTo(s);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _cubit.close();
    super.dispose();
  }

  ({String? email, VoidCallback? signOut}) _session() {
    try {
      final bloc = context.read<AuthBloc>();
      final st = bloc.state;
      final email = st is AuthSignedInAsStudent ? st.student.email : null;
      return (email: email, signOut: () => bloc.add(SignOut()));
    } catch (_) {
      return (email: null, signOut: null);
    }
  }

  /// The section whose top has passed the top of the view.
  void _trackActive() {
    if (_jumping || !_scroll.hasClients) return;
    var current = ProfileSection.profile;
    for (final s in ProfileSection.values) {
      final ro = _keys[s]!.currentContext?.findRenderObject();
      if (ro == null || !ro.attached) continue;
      final viewport = RenderAbstractViewport.maybeOf(ro);
      if (viewport == null) continue;
      if (viewport.getOffsetToReveal(ro, 0).offset <= _scroll.offset + 60) current = s;
    }
    if (_scroll.offset >= _scroll.position.maxScrollExtent - 4) {
      // At the bottom the last sections can't reach the top; take the last one that shows.
      current = ProfileSection.values.lastWhere((s) => _keys[s]!.currentContext != null, orElse: () => current);
    }
    if (current != _active) setState(() => _active = current);
  }

  Future<void> _scrollTo(ProfileSection s, {bool animate = true}) async {
    setState(() => _active = s);
    final ctx = _keys[s]!.currentContext;
    if (ctx == null) return;
    _jumping = true;
    final reduce = TkMotion.reduced(context);
    await Scrollable.ensureVisible(ctx, duration: animate && !reduce ? const Duration(milliseconds: 420) : Duration.zero, curve: TkMotion.easeOut);
    _jumping = false;
  }

  void _pick(ProfileSection s) {
    final router = GoRouter.maybeOf(context);
    if (router != null && widget.section != s.id) router.go('/student/profile?section=${s.id}');
    _scrollTo(s);
  }

  void _placeOnce() {
    if (_placed) return;
    _placed = true;
    final s = ProfileSection.fromId(widget.section);
    if (s == null || s == ProfileSection.profile) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _scrollTo(s, animate: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final session = _session();
    final email = widget.email ?? session.email;
    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<ProfileCubit, ProfileState>(
        buildWhen: (a, b) => a.load != b.load || a.settings != b.settings,
        builder: (context, s) {
          final Widget? state = switch (s.load) {
            ProfileLoad.loading => TkLoading(label: context.t.student.profile.page.loading),
            ProfileLoad.failed => TkErrorState(message: s.error ?? ProfileCubit.loadErrorText, onRetry: _cubit.start),
            ProfileLoad.ready => null,
          };
          if (state == null) _placeOnce();
          final sections = state ?? _Sections(keys: _keys, settings: s.settings, email: email, onSignOut: widget.onSignOut ?? session.signOut);
          return LayoutBuilder(
            builder: (context, c) {
              final wide = c.maxWidth >= 900;
              final title = TkEntrance(
                child: TkPageTitle(title: context.t.student.profile.page.title, size: 40, subtitle: Text(context.t.student.profile.page.sub)),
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
                              width: 230,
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
                padding: const EdgeInsets.only(top: 10),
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
  const _Sections({required this.keys, required this.settings, required this.email, required this.onSignOut});

  final Map<ProfileSection, GlobalKey> keys;
  final UserSettings settings;
  final String? email;
  final VoidCallback? onSignOut;

  @override
  Widget build(BuildContext context) {
    final boxes = {
      ProfileSection.profile: ProfileDetailsSection(settings: settings, email: email),
      ProfileSection.language: LanguageSection(settings: settings),
      ProfileSection.notify: NotificationsSection(settings: settings),
      ProfileSection.family: const FamilySection(),
      ProfileSection.privacy: PrivacySection(settings: settings),
      ProfileSection.account: AccountSection(email: email, onSignOut: onSignOut),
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

  final ProfileSection active;
  final ValueChanged<ProfileSection>? onPick;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      container: true,
      label: context.t.student.profile.page.navLabel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final s in ProfileSection.values)
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: TkPressable(
                onTap: onPick == null ? null : () => onPick!(s),
                semanticLabel: s.label,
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
                            s.label,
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

  final ProfileSection active;
  final ValueChanged<ProfileSection>? onPick;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final s in ProfileSection.values) ...[
            TkChoiceChip(label: s.label, icon: s.icon, selected: s == active, onTap: onPick == null ? null : () => onPick!(s)),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}
