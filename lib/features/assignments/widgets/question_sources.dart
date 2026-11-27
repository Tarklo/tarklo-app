// The three places questions come from on step 2: a paper, the banks, past assignments.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignment_draft.dart';
import '../state/new_assignment_cubit.dart';
import '../state/new_assignment_state.dart';
import 'parts.dart';
import 'pick_row.dart';

const _listPadding = EdgeInsets.symmetric(vertical: 28, horizontal: 12);

// ---------------------------------------------------------------------------
// A paper
// ---------------------------------------------------------------------------

class PaperSource extends StatelessWidget {
  const PaperSource({super.key, required this.state});

  final NewAssignmentState state;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final cubit = context.read<NewAssignmentCubit>();
    if (s.openPaperId != null) return _OpenPaper(state: s);
    final list = s.papers.data;
    if (list == null && s.papers.hasError) return TkErrorState(message: s.papers.error!, onRetry: cubit.loadPapers, padding: _listPadding);
    if (list == null) return const TkLoading(label: 'Loading your papers…', padding: _listPadding);
    if (list.isEmpty) {
      return TkEmptyState(
        title: 'No papers here yet.',
        body: 'Build one in Papers, or pick from your banks.',
        padding: _listPadding,
        action: TkButton(label: 'Open Papers', icon: LucideIcons.fileText, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: () => context.go('/papers')),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CappedList(
          itemCount: list.length,
          itemBuilder: (context, i) => _PaperCard(key: ValueKey(list[i].id), paper: list[i], added: s.draft.sourcePaperId == list[i].id, index: i),
        ),
        const SizedBox(height: 14),
        const TipLine('Using a paper adds all its questions. You can still remove or add single ones.'),
      ],
    );
  }
}

class _PaperCard extends StatefulWidget {
  const _PaperCard({super.key, required this.paper, required this.added, required this.index});

  final PaperSummary paper;
  final bool added;
  final int index;

  @override
  State<_PaperCard> createState() => _PaperCardState();
}

class _PaperCardState extends State<_PaperCard> {
  bool _busy = false;
  String? _error;

  Future<void> _use() async {
    final p = widget.paper;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final added = await context.read<NewAssignmentCubit>().usePaper(p.id);
      if (!mounted) return;
      TkToast.show(context, added == 0 ? 'Every question from ${p.title} is already in.' : '${questionCount(added)} added from ${p.title}');
    } catch (_) {
      if (mounted) _error = "Couldn't load that paper. Check your connection and try again.";
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final p = widget.paper;
    final meta = [countLine(p.questionCount, p.totalMarks), if (p.classLabel.isNotEmpty) p.classLabel, if (p.status == PaperStatus.draft) 'Draft'].join(' · ');
    final button = TkButton(
      label: widget.added ? 'Added' : 'Use this paper',
      icon: widget.added ? LucideIcons.check : null,
      variant: TkButtonVariant.outline,
      size: TkButtonSize.sm,
      busy: _busy,
      busyLabel: 'Adding…',
      onPressed: _use,
    );
    return Rise(
      delay: Duration(milliseconds: 40 * widget.index.clamp(0, 10)),
      offset: 8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TkPressable(
            onTap: () => context.read<NewAssignmentCubit>().openPaper(p.id),
            semanticLabel: 'Open ${p.title}, $meta',
            pressScale: .99,
            focusRadius: 16,
            builder: (context, s) => AnimatedContainer(
              duration: TkMotion.of(context, TkMotion.hover),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: tk.paperRaised,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: widget.added ? tk.cobalt : (s.hovered ? tk.ruleStrong : tk.rule), width: 1.5),
                boxShadow: widget.added ? [BoxShadow(color: tk.cobaltSoft, spreadRadius: 3)] : null,
              ),
              child: LayoutBuilder(
                builder: (context, c) {
                  final info = Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(12)),
                        child: Icon(LucideIcons.fileText, size: 18, color: tk.inkMuted),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.title,
                              style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w500, color: tk.ink),
                            ),
                            const SizedBox(height: 2),
                            Text(meta, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                          ],
                        ),
                      ),
                    ],
                  );
                  if (c.maxWidth < 420) {
                    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [info, const SizedBox(height: 10), button]);
                  }
                  return Row(
                    children: [
                      Expanded(child: info),
                      const SizedBox(width: 12),
                      button,
                    ],
                  );
                },
              ),
            ),
          ),
          InlineError(message: _error, top: 6),
        ],
      ),
    );
  }
}

class _OpenPaper extends StatelessWidget {
  const _OpenPaper({required this.state});

  final NewAssignmentState state;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = state;
    final cubit = context.read<NewAssignmentCubit>();
    final paper = s.openPaper.data;
    Widget body;
    if (s.openPaper.hasError) {
      body = TkErrorState(message: s.openPaper.error!, onRetry: () => cubit.openPaper(s.openPaperId!), padding: _listPadding);
    } else if (paper == null) {
      body = const TkLoading(label: 'Loading the paper…', padding: _listPadding);
    } else {
      // Section names between the questions, in the paper's order.
      final rows = <Object>[];
      var n = 0;
      for (final section in paper.sections) {
        if (section.items.isEmpty) continue;
        if (paper.sections.length > 1) rows.add(section.note.isEmpty ? section.name : '${section.name} · ${section.note}');
        rows.addAll(section.items);
        n += section.items.length;
      }
      final items = rows.whereType<QuestionSummary>().toList();
      final allIn = items.isNotEmpty && items.every((q) => s.draft.contains(q.ref) || s.draft.groupHolding(q.ref) != null);
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      paper.title,
                      style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
                    ),
                    const SizedBox(height: 2),
                    Text(countLine(paper.questionCount, paper.totalMarks), style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              TkButton(
                label: allIn ? 'All added' : 'Add all $n',
                icon: allIn ? LucideIcons.check : LucideIcons.plus,
                variant: TkButtonVariant.outline,
                size: TkButtonSize.sm,
                onPressed: allIn || items.isEmpty
                    ? null
                    : () {
                        final added = cubit.addPaper(paper);
                        TkToast.show(context, '${questionCount(added)} added from ${paper.title}');
                      },
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (items.isEmpty)
            const ListNote('This paper has no questions yet.')
          else
            CappedList(
              itemCount: rows.length,
              itemBuilder: (context, i) {
                final row = rows[i];
                if (row is String) {
                  return Padding(padding: const EdgeInsets.only(top: 6, left: 2), child: TkOverline(row));
                }
                final q = PickedQuestion.fromSummary(row as QuestionSummary);
                return PickRow(
                  key: ValueKey(q.ref),
                  question: q,
                  selected: s.draft.contains(q.ref),
                  heldBy: s.draft.groupHolding(q.ref),
                  index: i,
                  onTap: () => cubit.toggleQuestion(q),
                );
              },
            ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: TkPressable(
            onTap: cubit.closePaper,
            semanticLabel: 'All papers',
            focusRadius: TkSize.radiusXs,
            builder: (context, st) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(LucideIcons.arrowLeft, size: 16, color: st.hovered ? tk.ink : tk.inkMuted),
                const SizedBox(width: 6),
                Text('All papers', style: TkType.sans(fontSize: 14, color: st.hovered ? tk.ink : tk.inkMuted)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        body,
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Question banks
// ---------------------------------------------------------------------------

class BankSource extends StatelessWidget {
  const BankSource({super.key, required this.state});

  final NewAssignmentState state;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final cubit = context.read<NewAssignmentCubit>();
    final banks = s.banks.data;
    if (banks == null && s.banks.hasError) {
      return TkErrorState(
        message: s.banks.error!,
        padding: _listPadding,
        onRetry: () {
          cubit.loadBanks();
          cubit.loadBankQuestions();
        },
      );
    }
    if (banks == null) return const TkLoading(label: 'Loading your banks…', padding: _listPadding);
    if (banks.isEmpty) {
      return TkEmptyState(
        title: 'No question banks yet.',
        body: 'Add questions to a bank, then pick them here.',
        padding: _listPadding,
        action: TkButton(label: 'Open Question banks', icon: LucideIcons.library, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: () => context.go('/banks')),
      );
    }

    final qs = s.bankQuestions;
    final list = qs.data;
    Widget results;
    if (list == null && qs.hasError) {
      results = TkErrorState(message: qs.error!, onRetry: cubit.loadBankQuestions, padding: _listPadding);
    } else if (list == null) {
      results = const TkLoading(padding: _listPadding);
    } else if (list.isEmpty) {
      final filtered = s.search.trim().isNotEmpty || s.typeFilter != null;
      results = ListNote(filtered ? 'No questions match.' : 'No questions in this bank yet.');
    } else {
      results = AnimatedOpacity(
        opacity: qs.isLoading ? .55 : 1,
        duration: TkMotion.of(context, TkMotion.hover),
        child: CappedList(
          itemCount: list.length,
          itemBuilder: (context, i) {
            final q = PickedQuestion.fromSummary(list[i]);
            return PickRow(
              key: ValueKey(q.ref),
              question: q,
              selected: s.draft.contains(q.ref),
              heldBy: s.draft.groupHolding(q.ref),
              index: i,
              onTap: () => cubit.toggleQuestion(q),
            );
          },
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            FilterChoice(label: 'All banks', selected: s.bankFilter == null, onTap: () => cubit.setBankFilter(null)),
            for (final b in banks) FilterChoice(label: b.name, selected: s.bankFilter == b.id, onTap: () => cubit.setBankFilter(b.id)),
          ],
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerLeft,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: TkTabs<ItemType?>(
              dense: true,
              selected: s.typeFilter,
              onChanged: cubit.setTypeFilter,
              tabs: [
                const TkTab(value: null, label: 'All types'),
                for (final t in ItemType.values) TkTab(value: t, label: TkQuestionTypes.label(t.wire), icon: TkQuestionTypes.icon(t.wire)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        results,
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Past assignments
// ---------------------------------------------------------------------------

class PastSource extends StatelessWidget {
  const PastSource({super.key, required this.state});

  final NewAssignmentState state;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final s = state;
    final cubit = context.read<NewAssignmentCubit>();
    final list = s.past.data;
    if (list == null && s.past.hasError) return TkErrorState(message: s.past.error!, onRetry: cubit.loadPast, padding: _listPadding);
    if (list == null) return const TkLoading(label: 'Loading past assignments…', padding: _listPadding);
    if (list.isEmpty) {
      return const TkEmptyState(
        title: 'No past assignments yet.',
        body: 'Once an assignment closes, its questions show up here with how many got each right.',
        padding: _listPadding,
      );
    }
    final picked = s.selectedPast!;
    final query = s.search.trim().toLowerCase();
    final questions = [
      for (final q in picked.questions)
        if (query.isEmpty || q.text.toLowerCase().contains(query)) q,
    ];
    final when = picked.dueAt == null ? '' : ' on ${tkDate(picked.dueAt!)}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final p in list)
              FilterChoice(label: p.className.isEmpty ? p.title : '${p.title} · ${p.className}', selected: p.id == picked.id, onTap: () => cubit.selectPast(p.id)),
          ],
        ),
        const SizedBox(height: 12),
        if (questions.isEmpty)
          ListNote(query.isEmpty ? 'This assignment had no questions.' : 'No questions match.')
        else
          CappedList(
            itemCount: questions.length,
            itemBuilder: (context, i) {
              final past = questions[i];
              final q = PickedQuestion.fromPast(past);
              final rate = past.correctRate;
              final note = rate == null || past.answered == 0
                  ? TextSpan(text: 'No answers yet from ${picked.className}')
                  : TextSpan(
                      children: [
                        TextSpan(
                          text: '${rate.round()}%',
                          style: TkType.mono(fontSize: 12, fontWeight: FontWeight.w700, color: tk.ink),
                        ),
                        TextSpan(text: ' of ${picked.className} got it right$when'),
                      ],
                    );
              return PickRow(
                key: ValueKey('${picked.id}-${past.questionId}'),
                question: q,
                selected: s.draft.contains(q.ref),
                heldBy: s.draft.groupHolding(q.ref),
                note: note,
                index: i,
                onTap: () => cubit.toggleQuestion(q),
              );
            },
          ),
      ],
    );
  }
}
