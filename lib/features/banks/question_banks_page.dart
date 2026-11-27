import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';

import '../../ui/ui.dart';
import 'state/banks_cubit.dart';
import 'widgets/bank_detail.dart';
import 'widgets/bank_form.dart';
import 'widgets/bank_list.dart';
import 'widgets/bulk_bar.dart';
import 'widgets/question_card.dart';
import 'widgets/editor/group_editor.dart';
import 'widgets/editor/question_editor.dart';
import 'widgets/zuro_drawer.dart';

/// Question banks: the teacher's banks on the left, the chosen bank and its questions on the
/// right. The chosen bank lives in the URL as `/banks?bank=<id>`; `/banks?search=1` (the dock's
/// search button) focuses the search box, and so does the `/` key.
class QuestionBanksPage extends StatelessWidget {
  const QuestionBanksPage({super.key, this.bankId, this.focusSearch = false});

  final int? bankId;
  final bool focusSearch;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BanksCubit(initialBankId: bankId)..load(),
      child: _BanksView(bankId: bankId, focusSearch: focusSearch),
    );
  }
}

class _BanksView extends StatefulWidget {
  const _BanksView({required this.bankId, required this.focusSearch});

  final int? bankId;
  final bool focusSearch;

  @override
  State<_BanksView> createState() => _BanksViewState();
}

class _BanksViewState extends State<_BanksView> {
  final _search = TextEditingController();
  final _searchFocus = FocusNode(debugLabel: 'bank search');
  bool _drawerOpen = false;
  bool _newBank = false;

  /// Editing the chosen bank inline; `tags` puts the caret in the tags box.
  ({bool tags})? _editBank;

  BanksCubit get _cubit => context.read<BanksCubit>();

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
    if (widget.focusSearch) WidgetsBinding.instance.addPostFrameCallback((_) => _searchFocus.requestFocus());
  }

  @override
  void didUpdateWidget(covariant _BanksView oldWidget) {
    super.didUpdateWidget(oldWidget);
    final id = widget.bankId;
    if (id != null && id != oldWidget.bankId) _cubit.selectBank(id);
    if (widget.focusSearch && !oldWidget.focusSearch) _searchFocus.requestFocus();
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    _search.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  /// `/` focuses the search unless the person is typing somewhere or a drawer is open.
  bool _onKey(KeyEvent e) {
    if (e is! KeyDownEvent || !mounted || _drawerOpen) return false;
    if (e.character != '/' && e.logicalKey != LogicalKeyboardKey.slash) return false;
    final focused = FocusManager.instance.primaryFocus?.context;
    if (focused != null && (focused.widget is EditableText || focused.findAncestorWidgetOfExactType<EditableText>() != null)) return false;
    _searchFocus.requestFocus();
    return true;
  }

  // ---------------------------------------------------------------- feedback

  /// A confirmation toast. It replaces any Undo toast, so a waiting delete goes through now.
  void _toast(String message) {
    unawaited(_cubit.flushPending());
    TkToast.show(context, message);
  }

  void _clearSearch() {
    _search.clear();
    _cubit.search('');
  }

  // ---------------------------------------------------------------- banks

  void _selectBank(int id) {
    setState(() => _editBank = null);
    _cubit.selectBank(id);
  }

  Future<String?> _createBank(BankFormValue v) async {
    final error = await _cubit.createBank(name: v.name, subject: v.subject, grade: v.grade, tags: v.tags);
    if (error == null && mounted) {
      setState(() => _newBank = false);
      _clearSearch();
      _toast('${v.name} created');
    }
    return error;
  }

  Future<String?> _saveBank(Bank bank, BankFormValue v) async {
    final error = await _cubit.updateBank(bank.id, BankPatch(name: v.name, subject: v.subject, grade: v.grade, tags: v.tags));
    if (error == null && mounted) {
      setState(() => _editBank = null);
      _toast('Bank saved');
    }
    return error;
  }

  void _deleteBank(Bank bank) {
    setState(() => _editBank = null);
    unawaited(_cubit.deleteBank(bank.id));
    TkToast.undo(context, '${bank.name} deleted', _cubit.undo);
  }

  // ---------------------------------------------------------------- questions

  Future<void> _openEditor(EditorKind kind, {QuestionSummary? existing}) async {
    final bank = _cubit.state.selectedBank;
    if (bank == null) return;
    if (kind == EditorKind.group) return _openGroup(bank, existing: existing);
    _drawerOpen = true;
    final result = await showTkDrawer<EditorResult>(
      context,
      width: 560,
      builder: (_) => QuestionEditor(kind: kind, bankId: bank.id, bankName: bank.name, api: _cubit.api.questions, existing: existing),
    );
    _drawerOpen = false;
    if (result == null || !mounted) return;
    _cubit.upsertQuestion(result.summary, created: result.created);
    if (result.convertToMcq) {
      await _convert(result.summary, saved: result.created ? '${kind.title} saved' : 'Question updated');
      return;
    }
    _toast(result.created ? '${kind.title} saved to ${bank.name}' : 'Question updated');
  }

  Future<void> _openGroup(Bank bank, {QuestionSummary? existing}) async {
    _drawerOpen = true;
    final saved = await showTkDrawer<bool>(
      context,
      width: 560,
      builder: (_) => GroupEditor(
        bankId: bank.id,
        bankName: bank.name,
        api: _cubit.api,
        existing: existing,
        callbacks: GroupCallbacks(
          changed: (g, {required created}) => _cubit.upsertQuestion(g, created: created),
          partReleased: _cubit.partReleased,
          convertToMcq: (q) => _convert(q),
        ),
      ),
    );
    _drawerOpen = false;
    if (saved == true && mounted) _toast(existing == null ? 'Question group saved to ${bank.name}' : 'Question group updated');
  }

  /// Makes an MCQ from an ordering question; Undo takes it away again.
  Future<void> _convert(QuestionSummary q, {String? saved}) async {
    final bank = _cubit.state.bankById(q.bankId);
    unawaited(_cubit.flushPending());
    final ref = await _cubit.convertToMcq(q);
    if (!mounted) return;
    if (ref == null) {
      if (saved != null) _toast(saved);
      return;
    }
    TkToast.undo(context, '${saved == null ? '' : '$saved. '}MCQ made in ${bank?.name ?? 'the bank'}', () => _cubit.removeMade(ref, q.bankId));
  }

  Future<void> _openZuro(ZuroJob job, QuestionSummary q) async {
    final bank = _cubit.state.selectedBank;
    if (bank == null) return;
    final details = _cubit.state.details[q.ref];
    _drawerOpen = true;
    await showTkDrawer<void>(
      context,
      builder: (_) => ZuroJobDrawer(
        job: job,
        question: q,
        bankName: bank.name,
        values: details == null || variablesOf(details).isEmpty ? null : {for (final v in variablesOf(details)) v.name: v.value},
      ),
    );
    _drawerOpen = false;
  }

  void _delete(List<QuestionRef> refs) {
    if (refs.isEmpty) return;
    unawaited(_cubit.deleteQuestions(refs, leave: TkMotion.of(context, const Duration(milliseconds: 260))));
    TkToast.undo(context, refs.length == 1 ? 'Question deleted' : '${refs.length} questions deleted', _cubit.undo);
  }

  Future<void> _move(List<QuestionRef> refs, Bank to) async {
    final ok = await _cubit.moveQuestions(refs, to.id);
    if (ok && mounted) _toast(refs.length == 1 ? 'Moved to ${to.name}' : '${refs.length} questions moved to ${to.name}');
  }

  Future<void> _addToPaper(List<QuestionRef> refs, PaperSummary paper) async {
    final r = await _cubit.addToPaper(refs, paper);
    if (r == null || !mounted) return;
    final title = paper.title.isEmpty ? 'the paper' : paper.title;
    if (r.added == 0) {
      _toast(refs.length == 1 ? 'Already in $title' : 'All of them are already in $title');
    } else if (r.alreadyThere == 0) {
      _toast('Added to $title');
    } else {
      _toast('Added ${r.added} to $title. ${r.alreadyThere} ${r.alreadyThere == 1 ? 'was' : 'were'} already there.');
    }
  }

  Future<void> _duplicate(QuestionSummary q) async {
    if (await _cubit.duplicate(q) && mounted) _toast('Question duplicated');
  }

  QuestionActions get _actions => QuestionActions(
    toggleSelect: (q) => _cubit.toggleSelect(q.ref),
    toggleOpen: _cubit.toggleOpen,
    variants: (q) => _openZuro(ZuroJob.variants, q),
    split: (q) => _openZuro(ZuroJob.split, q),
    edit: (q) => _openEditor(EditorKind.of(q), existing: q),
    duplicate: _duplicate,
    delete: (q) => _delete([q.ref]),
    move: (q, b) => _move([q.ref], b),
    addToPaper: (q, p) => _addToPaper([q.ref], p),
    retryPapers: _cubit.loadDraftPapers,
    openPapers: () => context.go('/papers'),
    retryDetails: (q) => _cubit.loadDetails(q.ref),
    convertToMcq: (q) => _convert(q),
  );

  // ---------------------------------------------------------------- layout

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BanksCubit, BanksState>(
      listenWhen: (a, b) => a.selectedBankId != b.selectedBankId,
      listener: (context, s) {
        final id = s.selectedBankId;
        if (id != null && id != widget.bankId) {
          context.go('/banks?bank=$id');
        } else if (id == null && widget.bankId != null) {
          context.go('/banks');
        }
      },
      builder: (context, s) {
        final phone = MediaQuery.sizeOf(context).width < 720;
        return Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                child: TkPageFrame(
                  // Room under the last card for its menus, the bulk bar and toasts.
                  bottom: 160,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: phone ? 4 : 8),
                      TkEntrance(child: _head(context, s, phone)),
                      SizedBox(height: phone ? 18 : 24),
                      _body(context, s),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: phone ? 16 : 28,
              child: BulkBar(
                state: s,
                onMove: (b) => _move(s.selected.toList(), b),
                onAddToPaper: (p) => _addToPaper(s.selected.toList(), p),
                onDelete: () => _delete(s.selected.toList()),
                onClear: _cubit.clearSelection,
                onRetryPapers: _cubit.loadDraftPapers,
                onOpenPapers: () => context.go('/papers'),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _head(BuildContext context, BanksState s, bool phone) {
    final tk = context.tk;
    final mono = TkType.mono(fontSize: 15, color: tk.inkMuted);
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TkOverline('Question banks', color: tk.cobalt),
        const SizedBox(height: 6),
        Text(
          "Every question you've set",
          style: TkType.display(fontSize: phone ? 32 : 44, color: tk.ink).copyWith(height: 1.05),
        ),
        const SizedBox(height: 6),
        if (s.status == LoadStatus.loaded)
          Text.rich(
            TextSpan(
              style: TkType.sans(fontSize: 15, color: tk.inkMuted),
              children: [
                TextSpan(text: '${s.banks.length}', style: mono),
                TextSpan(text: s.banks.length == 1 ? ' bank · ' : ' banks · '),
                TextSpan(text: '${s.totalQuestions}', style: mono),
                TextSpan(text: s.totalQuestions == 1 ? ' question' : ' questions'),
              ],
            ),
          ),
      ],
    );
    final search = TkSearchField(controller: _search, focusNode: _searchFocus, hint: 'Search banks and questions', shortcutHint: !phone, onChanged: _cubit.search);
    final newBank = TkButton(
      label: 'New bank',
      icon: LucideIcons.plus,
      variant: TkButtonVariant.outline,
      onPressed: s.status == LoadStatus.loaded ? () => setState(() => _newBank = true) : null,
    );
    if (phone) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          title,
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: search),
              const SizedBox(width: 10),
              newBank,
            ],
          ),
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: title),
        const SizedBox(width: 20),
        SizedBox(width: 300, child: search),
        const SizedBox(width: 10),
        newBank,
      ],
    );
  }

  Widget _body(BuildContext context, BanksState s) {
    switch (s.status) {
      case LoadStatus.loading:
        return const TkLoading(label: 'Loading your question banks…');
      case LoadStatus.error:
        return TkErrorState(message: s.error ?? loadBanksError, onRetry: _cubit.load);
      case LoadStatus.loaded:
        break;
    }
    final form = _newBank ? BankForm(onSubmit: _createBank, onCancel: () => setState(() => _newBank = false)) : null;
    if (s.banks.isEmpty) {
      return TkEntrance(
        index: 1,
        child: form != null
            ? Center(
                child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 520), child: form),
              )
            : Container(
                decoration: BoxDecoration(
                  color: context.tk.paperRaised,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: context.tk.rule),
                ),
                child: EmptyArt(
                  title: 'No question banks yet',
                  body: "A bank holds questions on one topic, like Ohm's law. Make one, then add questions by type.",
                  actions: [TkButton(label: 'New bank', icon: LucideIcons.plus, onPressed: () => setState(() => _newBank = true))],
                ),
              ),
      );
    }
    final bank = s.selectedBank;
    final edit = _editBank;
    return TkSplit(
      list: TkEntrance(
        index: 1,
        child: BankList(state: s, onSelect: _selectBank, header: form),
      ),
      detail: TkEntrance(
        index: 2,
        child: bank == null
            ? const SizedBox.shrink()
            : BankDetail(
                state: s,
                bank: bank,
                actions: _actions,
                editForm: edit == null
                    ? null
                    : BankForm(
                        key: ValueKey('edit-${bank.id}'),
                        initial: bank,
                        focusTags: edit.tags,
                        onSubmit: (v) => _saveBank(bank, v),
                        onCancel: () => setState(() => _editBank = null),
                      ),
                callbacks: DetailCallbacks(
                  addQuestion: (t) => _openEditor(t),
                  editBank: ({bool tags = false}) => setState(() => _editBank = (tags: tags)),
                  deleteBank: () => _deleteBank(bank),
                  clearSearch: _clearSearch,
                  askZuro: () => context.go('/zuro'),
                ),
              ),
      ),
    );
  }
}
