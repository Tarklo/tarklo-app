import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../i18n/app_locale.dart';
import '../../ui/ui.dart';
import 'state/paper_logic.dart';
import 'state/paper_text.dart';
import 'state/papers_cubit.dart';
import 'widgets/add_questions_drawer.dart';
import 'widgets/new_paper_form.dart';
import 'widgets/paper_bits.dart';
import 'widgets/paper_detail.dart';
import 'widgets/paper_list.dart';

/// Question papers: the list (All / Drafts / Ready) and the chosen paper, with its marks
/// meter, sections, live A4 preview and PDF download. The chosen paper lives in the URL
/// as `/papers?paper=<id>`.
class PapersPage extends StatefulWidget {
  const PapersPage({super.key, this.paperId});

  final int? paperId;

  @override
  State<PapersPage> createState() => _PapersPageState();
}

class _PapersPageState extends State<PapersPage> implements PaperActions {
  late final PapersCubit _cubit = PapersCubit()..load(selectId: widget.paperId);
  bool _newOpen = false;

  @override
  void didUpdateWidget(covariant PapersPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    final id = widget.paperId;
    if (id != null && id != oldWidget.paperId) _cubit.select(id);
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  void _select(int id) => context.go('/papers?paper=$id');

  void _openNew() {
    _cubit.clearCreateError();
    setState(() => _newOpen = true);
  }

  void _closeNew() => setState(() => _newOpen = false);

  Future<void> _create(NewPaperValues v) async {
    final paper = await _cubit.create(title: v.title, classLabel: v.classLabel, durationMinutes: v.durationMinutes, targetMarks: v.targetMarks, folioDraft: v.folioDraft);
    if (paper == null || !mounted) return;
    setState(() => _newOpen = false);
    context.go('/papers?paper=${paper.id}');
    TkToast.show(context, context.t.papers.page.created(title: paper.title));
  }

  // ---- Actions the chosen paper asks for ----

  @override
  Future<void> download() async {
    final st = _cubit.state;
    final paper = st.detail;
    if (paper == null) return;
    final setB = st.showSetB && paper.hasSetB;
    final saved = await _cubit.download();
    if (saved == null || !mounted) return;
    final l = context.t.papers.page;
    final file = pdfFileName(paper, setB: setB);
    TkToast.show(
      context,
      st.showKey ? l.savedWithKey(file: file) : l.saved(file: file),
      icon: LucideIcons.download,
    );
  }

  @override
  Future<void> delete() async {
    final paper = _cubit.state.detail;
    if (paper == null) return;
    final l = context.t.papers.page;
    final ok = await confirmTk(
      context,
      title: l.deleteTitle,
      body: l.deleteBody(title: paper.title),
      confirmLabel: l.deleteConfirm,
      danger: true,
    );
    if (!ok || !mounted) return;
    final result = await _cubit.deleteSelected();
    if (!result.ok || !mounted) return;
    context.go(result.next == null ? '/papers' : '/papers?paper=${result.next}');
    TkToast.show(context, context.t.papers.page.deleted, icon: LucideIcons.trash2);
  }

  @override
  void giveToClass() {
    final id = _cubit.state.selectedId;
    if (id != null) context.go('/assignments/new?paper=$id');
  }

  @override
  Future<void> addTo(int section) async {
    final paper = _cubit.state.detail;
    if (paper == null || section >= paper.sections.length) return;
    final target = paper.sections[section];
    final result = await showAddQuestionsDrawer(context, section: target, used: usedRefs(paper));
    if (result == null || !mounted) return;
    if (result.openBanks) {
      context.go('/banks');
      return;
    }
    // Let the drawer slide away first, so the new rows are seen flashing in.
    if (!TkMotion.reduced(context)) await Future<void>.delayed(const Duration(milliseconds: 220));
    if (!mounted || _cubit.state.selectedId != paper.id) return;
    final added = await _cubit.addQuestions(section, result.questions);
    if (added > 0 && mounted) TkToast.show(context, context.t.papers.page.added(n: added, section: target.name));
  }

  @override
  Future<void> remove(int section, int index) async {
    final removed = await _cubit.removeQuestion(section, index);
    if (removed == null || !mounted) return;
    final cubit = _cubit;
    TkToast.undo(context, context.t.papers.page.removed, () => cubit.restoreQuestion(removed));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocBuilder<PapersCubit, PapersState>(
        builder: (context, state) => SingleChildScrollView(
          child: TkPageFrame(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 8),
                TkEntrance(
                  child: _Header(state: state, onNew: _openNew),
                ),
                const SizedBox(height: 24),
                _body(context, state),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _form(PapersState state) => NewPaperForm(busy: state.creating, error: state.createError, onCreate: _create, onCancel: _closeNew, onEdit: _cubit.clearCreateError);

  Widget _body(BuildContext context, PapersState state) {
    final tk = context.tk;
    switch (state.status) {
      case LoadStatus.loading:
        return TkLoading(label: context.t.papers.page.loading);
      case LoadStatus.error:
        return TkErrorState(
          message: state.error ?? '',
          onRetry: () => _cubit.load(selectId: widget.paperId),
        );
      case LoadStatus.loaded:
        break;
    }

    if (state.papers.isEmpty) {
      return TkEntrance(
        index: 1,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: tk.paperRaised,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: tk.rule),
          ),
          child: SizeEase(
            child: _newOpen
                ? Center(
                    child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 480), child: _form(state)),
                  )
                : TkEmptyState(
                    art: Icon(LucideIcons.fileText, size: 32, color: tk.inkMuted),
                    title: context.t.papers.page.emptyTitle,
                    body: context.t.papers.page.emptyBody,
                    action: TkButton(label: context.t.papers.page.newPaper, icon: LucideIcons.plus, onPressed: _openNew),
                  ),
          ),
        ),
      );
    }

    return TkSplit(
      listWidth: 280,
      breakpoint: 1000,
      list: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppearSize(
            visible: _newOpen,
            child: Padding(padding: const EdgeInsets.only(bottom: 16), child: _form(state)),
          ),
          TkEntrance(
            index: 1,
            child: PaperListPane(state: state, onSelect: _select, onFilter: _cubit.setFilter),
          ),
        ],
      ),
      detail: TkEntrance(
        index: 2,
        child: PaperDetailPane(state: state, actions: this, quiet: _newOpen),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.state, required this.onNew});

  final PapersState state;
  final VoidCallback onNew;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final phone = MediaQuery.sizeOf(context).width < 720;
    final loaded = state.status == LoadStatus.loaded;
    final mono = TkType.mono(fontSize: 15, color: tk.inkMuted);
    final l = context.t.papers.page;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TkOverline(l.overline, color: tk.cobalt),
        const SizedBox(height: 6),
        TkPageTitle(
          title: l.title,
          size: phone ? 32 : 44,
          subtitle: loaded
              ? Text.rich(
                  TextSpan(
                    children: [
                      ...countSpans(papersLine(state.papers.length), '${state.papers.length}', mono),
                      const TextSpan(text: ' · '),
                      ...countSpans(draftsLine(state.draftCount), '${state.draftCount}', mono),
                    ],
                  ),
                )
              : null,
          trailing: loaded && state.papers.isNotEmpty ? TkButton(label: l.newPaper, icon: LucideIcons.plus, variant: TkButtonVariant.outline, onPressed: onNew) : null,
        ),
      ],
    );
  }
}
