import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../../blocs/auth/auth_bloc.dart';
import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';
import 'state/classes_logic.dart';
import 'state/join_cubit.dart';
import 'state/material_opener.dart';
import 'state/student_classes_cubit.dart';
import 'widgets/class_list.dart';
import 'widgets/class_panel.dart';
import 'widgets/join_card.dart';

/// The student's classes: a card per class and Join a class on the left, the chosen class on the
/// right with Stream, Classwork, Materials and People. The choice lives in the URL:
/// `/student/classes?class=4&tab=materials`; `?code=K4X92Q` fills Join a class from a shared link.
class StudentClassesPage extends StatelessWidget {
  const StudentClassesPage({super.key, this.classId, this.tab, this.joinCode});

  final int? classId;

  /// stream, classwork, materials or people.
  final String? tab;

  /// Prefills Join a class (from a shared link).
  final String? joinCode;

  @override
  Widget build(BuildContext context) => StudentClassesView(classId: classId, tab: tab, joinCode: joinCode, me: _me(context));

  static UserRef? _me(BuildContext context) {
    try {
      final s = context.read<AuthBloc>().state;
      if (s is AuthSignedInAsStudent) {
        final name = s.student.name.trim();
        final initials = name.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).take(2).map((w) => w[0].toUpperCase()).join();
        return UserRef(
          id: s.student.id,
          name: name.isEmpty ? context.t.student.classes.page.you : name,
          initials: initials.isEmpty ? context.t.student.classes.page.youInitial : initials,
        );
      }
    } catch (_) {
      // No AuthBloc above (previews, tests): comments still post, just without a name until saved.
    }
    return null;
  }
}

/// The Classes screen itself. [api] and [opener] are for tests.
class StudentClassesView extends StatefulWidget {
  const StudentClassesView({super.key, this.classId, this.tab, this.joinCode, this.me, this.api, this.opener});

  final int? classId;
  final String? tab;
  final String? joinCode;
  final UserRef? me;
  final TarkloApi? api;
  final MaterialOpener? opener;

  @override
  State<StudentClassesView> createState() => _StudentClassesViewState();
}

class _StudentClassesViewState extends State<StudentClassesView> {
  late final TarkloApi _api = widget.api ?? TarkloApi.instance;
  late final MaterialOpener _opener = widget.opener ?? materialOpener(_api);
  late final StudentClassesCubit _classes = StudentClassesCubit(api: _api)..load();
  late final JoinCubit _join = JoinCubit(api: _api);

  @override
  void initState() {
    super.initState();
    _join.prefill(widget.joinCode);
  }

  @override
  void didUpdateWidget(covariant StudentClassesView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.joinCode != null && widget.joinCode != oldWidget.joinCode) _join.prefill(widget.joinCode);
  }

  @override
  void dispose() {
    _classes.close();
    _join.close();
    super.dispose();
  }

  StudentClassTab get _tab => StudentClassTab.fromWire(widget.tab);

  void _go({int? classId, StudentClassTab tab = StudentClassTab.stream}) => context.go(studentClassesLocation(classId: classId, tab: tab));

  void _openAssignment(int id) => context.go('/student/assignments/$id');

  Future<void> _toggleMute(ClassSummary k) async {
    final mute = !k.muted;
    final ok = await _classes.setMuted(k.id, mute);
    if (!ok || !mounted) return;
    final title = classTitle(k.name, k.subject);
    final l = context.t.student.classes.toasts;
    TkToast.show(
      context,
      mute ? l.muted(title: title) : l.unmuted(title: title),
      icon: mute ? LucideIcons.bellOff : LucideIcons.bellRing,
    );
  }

  Future<void> _leave(ClassSummary k) async {
    final title = classTitle(k.name, k.subject);
    final teacher = teacherOf(k);
    final l = context.t.student.classes.leave;
    final ok = await confirmTk(
      context,
      title: l.title(title: title),
      body: l.body(teacher: teacher.isEmpty ? l.yourTeacher : teacher),
      confirmLabel: l.confirm,
      danger: true,
    );
    if (!ok || !mounted) return;
    if (await _classes.leave(k.id) && mounted) {
      TkToast.show(context, context.t.student.classes.toasts.left(title: title), icon: LucideIcons.logOut);
      _go();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _classes),
        BlocProvider.value(value: _join),
      ],
      child: BlocListener<JoinCubit, JoinState>(
        listenWhen: (a, b) => a.step != JoinStep.joined && b.step == JoinStep.joined,
        listener: (context, s) {
          final k = s.joined!;
          _classes.addJoined(k, s.work);
          TkToast.show(context, context.t.student.classes.toasts.joined(title: classTitle(k.name, k.subject)));
          _go(classId: k.id);
        },
        child: BlocBuilder<StudentClassesCubit, StudentClassesState>(
          builder: (context, state) {
            final phone = MediaQuery.sizeOf(context).width < 720;
            final l = context.t.student.classes.page;
            final selected = state.byId(widget.classId) ?? (state.classes.isEmpty ? null : state.classes.first);
            return SingleChildScrollView(
              child: TkPageFrame(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TkEntrance(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: TkPageTitle(title: l.title, size: phone ? 34 : 40, subtitle: Text(l.subtitle)),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ...switch (state.status) {
                      LoadStatus.loading => [TkLoading(label: l.loading)],
                      LoadStatus.error => [TkErrorState(message: state.error ?? loadClassesError, onRetry: _classes.load)],
                      LoadStatus.loaded => [
                        TkSplit(
                          listWidth: 300,
                          gap: 20,
                          list: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              ClassList(
                                classes: state.classes,
                                assignments: state.assignments,
                                selectedId: selected?.id,
                                onSelect: (c) {
                                  if (c.id != selected?.id) _go(classId: c.id, tab: _tab);
                                },
                              ),
                              TkEntrance(
                                index: state.classes.length + 1,
                                offset: 10,
                                child: JoinCard(onOpenAssignment: _openAssignment),
                              ),
                            ],
                          ),
                          detail: selected == null
                              ? const TkEntrance(index: 2, child: _NoClasses())
                              : ClassPanel(
                                  key: ValueKey(selected.id),
                                  klass: selected,
                                  tab: _tab,
                                  assignments: state.assignments,
                                  sessions: state.sessions,
                                  api: _api,
                                  opener: _opener,
                                  me: widget.me,
                                  notice: state.notice,
                                  onDismissNotice: _classes.dismissNotice,
                                  onTab: (t) => _go(classId: selected.id, tab: t),
                                  onToggleMute: () => _toggleMute(selected),
                                  onLeave: () => _leave(selected),
                                  onOpenAssignment: _openAssignment,
                                ),
                        ),
                      ],
                    },
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _NoClasses extends StatelessWidget {
  const _NoClasses();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.student.classes.page;
    return Container(
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(TkSize.radiusLg),
        border: Border.all(color: tk.rule),
      ),
      child: TkEmptyState(
        art: Container(
          width: 52,
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: tk.actionSoft, shape: BoxShape.circle),
          child: Icon(LucideIcons.usersRound, size: 24, color: tk.actionInk),
        ),
        title: l.noClassesTitle,
        body: l.noClassesBody,
      ),
    );
  }
}
