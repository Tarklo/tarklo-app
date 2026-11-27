import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../ui/ui.dart';
import '../state/add_questions_cubit.dart';
import '../state/paper_logic.dart' show isUsed;
import '../state/papers_state.dart' show LoadStatus;
import '../state/print_logic.dart';
import 'paper_bits.dart';

/// What the drawer closes with: the questions to add, or a request to go to the banks.
class AddQuestionsResult {
  const AddQuestionsResult.add(this.questions) : openBanks = false;
  const AddQuestionsResult.openBanks() : questions = const [], openBanks = true;

  final List<QuestionSummary> questions;
  final bool openBanks;
}

/// Opens the right-hand drawer to pick questions for [section] from the question banks or
/// from past assignments. Questions already in the paper are marked and can't be picked.
Future<AddQuestionsResult?> showAddQuestionsDrawer(BuildContext context, {required PaperSection section, required Set<QuestionRef> used, TarkloApi? api}) =>
    showTkDrawer<AddQuestionsResult>(
      context,
      builder: (_) => BlocProvider(
        create: (_) => AddQuestionsCubit(api: api)..load(),
        child: _AddQuestionsDrawer(section: section, used: used),
      ),
    );

class _AddQuestionsDrawer extends StatefulWidget {
  const _AddQuestionsDrawer({required this.section, required this.used});

  final PaperSection section;
  final Set<QuestionRef> used;

  @override
  State<_AddQuestionsDrawer> createState() => _AddQuestionsDrawerState();
}

class _AddQuestionsDrawerState extends State<_AddQuestionsDrawer> {
  final _search = TextEditingController();
  final _searchFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 80), () {
      if (mounted) _searchFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _search.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = widget.section;
    return BlocBuilder<AddQuestionsCubit, AddQuestionsState>(
      builder: (context, st) {
        final cubit = context.read<AddQuestionsCubit>();
        final n = st.picked.length;
        final m = st.pickedMarks;
        return TkDrawerScaffold(
          title: 'Add questions',
          subtitle: s.note.isEmpty ? s.name : '${s.name} · ${s.note}',
          leading: Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(color: tk.cobaltSoft, shape: BoxShape.circle),
            child: Icon(LucideIcons.library, size: 20, color: tk.cobalt),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: TkTabs<AddSource>(
                  dense: true,
                  selected: st.source,
                  onChanged: cubit.setSource,
                  tabs: const [
                    TkTab(value: AddSource.banks, label: 'Question banks', icon: LucideIcons.library),
                    TkTab(value: AddSource.past, label: 'Past assignments', icon: LucideIcons.history),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              TkSearchField(controller: _search, focusNode: _searchFocus, hint: 'Search questions', onChanged: cubit.setQuery),
              const SizedBox(height: 10),
              _TypeChips(selected: st.type, onChanged: cubit.setType),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _FilterMenu<Difficulty>(
                    allLabel: 'Any difficulty',
                    value: st.difficulty,
                    options: [
                      for (final d in const [Difficulty.easy, Difficulty.medium, Difficulty.hard]) (d, d.label, null),
                    ],
                    onChanged: cubit.setDifficulty,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              AnimatedSwitcher(
                duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                child: KeyedSubtree(
                  key: ValueKey(st.source),
                  child: st.source == AddSource.banks ? _BanksTab(state: st, used: widget.used) : _PastTab(state: st, used: widget.used),
                ),
              ),
            ],
          ),
          footer: Row(
            children: [
              TkButton(label: 'Cancel', variant: TkButtonVariant.outline, onPressed: () => Navigator.of(context).pop()),
              const SizedBox(width: 10),
              Expanded(
                child: TkButton(
                  label: n == 0 ? 'Add questions' : 'Add ${tkCount(n, 'question', 'questions')} · ${tkMarksLabel(m)}',
                  icon: LucideIcons.plus,
                  expand: true,
                  onPressed: n == 0 ? null : () => Navigator.of(context).pop(AddQuestionsResult.add(st.picked.values.toList())),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BanksTab extends StatelessWidget {
  const _BanksTab({required this.state, required this.used});

  final AddQuestionsState state;
  final Set<QuestionRef> used;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddQuestionsCubit>();
    switch (state.status) {
      case LoadStatus.loading:
        return const TkLoading(label: 'Loading your banks…');
      case LoadStatus.error:
        return TkErrorState(message: state.error ?? '', onRetry: cubit.load);
      case LoadStatus.loaded:
        break;
    }
    if (state.banks.isEmpty) {
      return TkEmptyState(
        art: Icon(LucideIcons.library, size: 28, color: context.tk.inkMuted),
        title: 'No question banks yet.',
        body: 'Make a bank and add questions to it, then pick them here.',
        action: TkButton(
          label: 'Open question banks',
          icon: LucideIcons.arrowRight,
          variant: TkButtonVariant.outline,
          onPressed: () => Navigator.of(context).pop(const AddQuestionsResult.openBanks()),
        ),
      );
    }
    final list = filterBankQuestions(state);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            _Chip(label: 'All banks', selected: state.bankId == null, onTap: () => cubit.setBank(null)),
            for (final b in state.banks) _Chip(label: b.name, selected: state.bankId == b.id, onTap: () => cubit.setBank(b.id)),
          ],
        ),
        const SizedBox(height: 12),
        if (list.isEmpty) const _NoMatch(),
        for (final (i, q) in list.indexed)
          _PickRow(
            key: ValueKey(q.ref),
            index: i,
            question: q,
            meta: questionMeta(q),
            picked: state.picked.containsKey(q.ref),
            used: isUsed(q, used),
            onTap: () => cubit.toggle(q),
          ),
      ],
    );
  }
}

class _PastTab extends StatelessWidget {
  const _PastTab({required this.state, required this.used});

  final AddQuestionsState state;
  final Set<QuestionRef> used;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cubit = context.read<AddQuestionsCubit>();
    if (state.status == LoadStatus.error) return TkErrorState(message: state.error ?? '', onRetry: cubit.load);
    if (state.pastStatus == LoadStatus.error) return TkErrorState(message: state.pastError ?? '', onRetry: cubit.loadPast);
    if (state.status == LoadStatus.loading || state.pastStatus == LoadStatus.loading) return const TkLoading(label: 'Loading past assignments…');
    final past = state.past ?? const <PastAssignment>[];
    if (past.isEmpty) {
      return TkEmptyState(
        art: Icon(LucideIcons.history, size: 28, color: tk.inkMuted),
        title: 'No past assignments yet.',
        body: 'Assignments show here once their due date has passed, with how many got each question right.',
      );
    }
    final groups = filterPast(state);
    var i = 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            _Chip(label: 'All assignments', selected: state.assignmentId == null, onTap: () => cubit.setAssignment(null)),
            for (final a in past)
              _Chip(label: a.className.isEmpty ? a.title : '${a.title} · ${a.className}', selected: state.assignmentId == a.id, onTap: () => cubit.setAssignment(a.id)),
          ],
        ),
        const SizedBox(height: 12),
        if (groups.isEmpty) const _NoMatch(),
        for (final g in groups) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 6, 2, 8),
            child: Row(
              children: [
                Icon(LucideIcons.fileText, size: 16, color: tk.inkMuted),
                const SizedBox(width: 8),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: g.assignment.title,
                          style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
                        ),
                        TextSpan(
                          text: [
                            if (g.assignment.className.isNotEmpty) g.assignment.className,
                            if (g.assignment.dueAt != null) tkDate(g.assignment.dueAt!),
                          ].map((x) => ' · $x').join(),
                          style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          for (final q in g.questions) _pastRow(context, cubit, g.assignment, q, i++),
        ],
      ],
    );
  }

  /// A part of a group that is already picked can't be picked on its own as well.
  bool _inPickedGroup(QuestionRef ref) => state.picked.values.any((g) => g.isGroup && g.children.any((c) => c.ref == ref));

  Widget _pastRow(BuildContext context, AddQuestionsCubit cubit, PastAssignment a, PastQuestion q, int index) {
    final source = cubit.source(q);
    final rate = q.correctRate == null ? 'No answers yet' : '${tkPct(q.correctRate)} got it right';
    final missing = source == null;
    final meta = [
      TkQuestionTypes.label(q.type.wire),
      if (q.difficulty != Difficulty.none) q.difficulty.label,
      tkMarksLabel(q.points),
      rate,
      if (missing) 'no longer in your banks',
    ].join(' · ');
    return _PickRow(
      key: ValueKey('${a.id}-${q.questionId}'),
      index: index,
      question: source,
      text: source == null ? plainText(q.text) : listText(source),
      meta: meta,
      picked: state.picked.containsKey(q.sourceRef),
      used: used.contains(q.sourceRef) || _inPickedGroup(q.sourceRef),
      disabled: missing,
      onTap: source == null ? null : () => cubit.toggle(source),
    );
  }
}

class _NoMatch extends StatelessWidget {
  const _NoMatch();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 24),
    child: Text(
      'No questions match.',
      textAlign: TextAlign.center,
      style: TkType.sans(fontSize: 14, color: context.tk.inkMuted),
    ),
  );
}

/// A compact filter chip (type, bank or assignment).
class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.selected, required this.onTap, this.icon});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      selected: selected,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: label,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          curve: TkMotion.easeOut,
          transform: Matrix4.translationValues(0, s.hovered && !selected ? -2 : 0, 0),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: selected ? tk.cobaltSoft : tk.paperRaised,
            borderRadius: BorderRadius.circular(TkSize.radiusPill),
            border: Border.all(color: selected ? tk.cobalt : (s.hovered ? tk.ruleStrong : tk.rule)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 13, color: selected ? tk.cobalt : tk.inkMuted), const SizedBox(width: 5)],
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.sans(fontSize: 13, fontWeight: selected ? FontWeight.w600 : FontWeight.w400, color: selected ? tk.cobalt : tk.ink),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A dropdown filter ("Any difficulty") built on [TkMenu].
class _FilterMenu<T> extends StatelessWidget {
  const _FilterMenu({required this.allLabel, required this.value, required this.options, required this.onChanged});

  final String allLabel;
  final T? value;
  final List<(T, String, IconData?)> options;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final current = options.where((o) => o.$1 == value).firstOrNull;
    return TkMenu(
      alignRight: false,
      width: 220,
      items: [
        TkMenuItem(label: allLabel, checked: value == null, onTap: () => onChanged(null)),
        const TkMenuItem.divider(),
        for (final o in options) TkMenuItem(label: o.$2, icon: o.$3, checked: o.$1 == value, onTap: () => onChanged(o.$1)),
      ],
      builder: (context, open, isOpen) => TkPressable(
        onTap: open,
        semanticLabel: current?.$2 ?? allLabel,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          height: 34,
          padding: const EdgeInsets.only(left: 12, right: 8),
          decoration: BoxDecoration(
            color: value != null ? tk.cobaltSoft : (s.hovered || isOpen ? tk.paperSunk : tk.paperRaised),
            borderRadius: BorderRadius.circular(TkSize.radiusPill),
            border: Border.all(color: value != null ? tk.cobalt : tk.ruleStrong, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                current?.$2 ?? allLabel,
                style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: value != null ? tk.cobalt : tk.ink),
              ),
              const SizedBox(width: 4),
              AnimatedRotation(
                turns: isOpen ? .5 : 0,
                duration: TkMotion.of(context, TkMotion.menuOpen),
                curve: TkMotion.spring,
                child: Icon(LucideIcons.chevronDown, size: 16, color: value != null ? tk.cobalt : tk.inkMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// One question to pick, with a checkbox. Questions already in the paper are dimmed.
class _PickRow extends StatelessWidget {
  const _PickRow({
    super.key,
    required this.index,
    required this.question,
    required this.meta,
    required this.picked,
    required this.used,
    required this.onTap,
    this.text,
    this.disabled = false,
  });

  final int index;
  final QuestionSummary? question;
  final String? text;
  final String meta;
  final bool picked, used, disabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final off = used || disabled;
    final q = question;
    final label = text ?? (q == null ? '' : listText(q));
    final row = Semantics(
      checked: picked,
      enabled: !off,
      child: TkPressable(
        onTap: off ? null : onTap,
        semanticLabel: label,
        pressScale: .99,
        focusRadius: 14,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: picked ? Color.alphaBlend(tk.cobaltSoft.withValues(alpha: .35), tk.paperRaised) : tk.paperRaised,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: picked ? tk.cobalt : (s.hovered ? tk.ruleStrong : tk.rule), width: 1.5),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: TkMotion.of(context, TkMotion.hover),
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: picked ? tk.cobalt : tk.paperRaised,
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: picked ? tk.cobalt : tk.ruleStrong, width: 1.5),
                ),
                child: AnimatedScale(
                  scale: picked ? 1 : .5,
                  duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                  curve: TkMotion.spring,
                  child: AnimatedOpacity(
                    opacity: picked ? 1 : 0,
                    duration: TkMotion.of(context, TkMotion.hover),
                    child: Icon(LucideIcons.check, size: 14, color: tk.onCobalt),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14),
                    ),
                    const SizedBox(height: 4),
                    Text(used ? '$meta · already in this paper' : meta, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                    if (q != null && q.isGroup) GroupParts(group: q),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Opacity(
        opacity: off ? .5 : 1,
        child: TkEntrance(index: index.clamp(0, 6), offset: 10, child: row),
      ),
    );
  }
}

/// One chip per type, groups included ("All types" first); tapping the chosen one clears it.
class _TypeChips extends StatelessWidget {
  const _TypeChips({required this.selected, required this.onChanged});

  final ItemType? selected;
  final ValueChanged<ItemType?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        _Chip(label: 'All types', selected: selected == null, onTap: () => onChanged(null)),
        for (final t in ItemType.values)
          _Chip(label: TkQuestionTypes.label(t.wire), icon: TkQuestionTypes.icon(t.wire), selected: selected == t, onTap: () => onChanged(selected == t ? null : t)),
      ],
    );
  }
}
