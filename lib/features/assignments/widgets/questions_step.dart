import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/assignment_draft.dart';
import '../state/new_assignment_cubit.dart';
import '../state/new_assignment_state.dart';
import 'parts.dart';
import 'question_basket.dart';
import 'question_sources.dart';

/// Step 2: questions from a paper, the banks or past assignments, collected in a running list.
class QuestionsStep extends StatefulWidget {
  const QuestionsStep({super.key});

  @override
  State<QuestionsStep> createState() => _QuestionsStepState();
}

class _QuestionsStepState extends State<QuestionsStep> {
  late final TextEditingController _search;

  @override
  void initState() {
    super.initState();
    _search = TextEditingController(text: context.read<NewAssignmentCubit>().state.search);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<NewAssignmentCubit>().ensureSourceLoaded();
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewAssignmentCubit, NewAssignmentState>(
      builder: (context, s) {
        final basket = TkShake(
          trigger: s.errors.questions ? s.errors.shake : null,
          child: QuestionBasket(questions: s.draft.questions, totalMarks: s.draft.totalMarks),
        );
        final sources = _Sources(state: s, search: _search);
        final l = context.t.assignments.questions;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            StepHeading(title: l.title, lead: l.lead),
            LayoutBuilder(
              builder: (context, c) {
                if (c.maxWidth >= 900) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: sources),
                      const SizedBox(width: 20),
                      SizedBox(width: 360, child: basket),
                    ],
                  );
                }
                return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [sources, const SizedBox(height: 20), basket]);
              },
            ),
            InlineError(message: s.errors.questions ? questionsError : null),
          ],
        );
      },
    );
  }
}

class _Sources extends StatelessWidget {
  const _Sources({required this.state, required this.search});

  final NewAssignmentState state;
  final TextEditingController search;

  @override
  Widget build(BuildContext context) {
    final s = state;
    final cubit = context.read<NewAssignmentCubit>();
    final tabs = context.t.assignments.questions.tabs;
    final showSearch = s.source != QuestionSource.paper;
    // On phones the three sources fit as short words.
    final compact = MediaQuery.sizeOf(context).width < 560;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: TkTabs<QuestionSource>(
              selected: s.source,
              onChanged: cubit.setSource,
              tabs: compact
                  ? [
                      TkTab(value: QuestionSource.paper, label: tabs.paperShort),
                      TkTab(value: QuestionSource.bank, label: tabs.bankShort),
                      TkTab(value: QuestionSource.past, label: tabs.pastShort),
                    ]
                  : [
                      TkTab(value: QuestionSource.paper, label: tabs.paper, icon: LucideIcons.fileText),
                      TkTab(value: QuestionSource.bank, label: tabs.bank, icon: LucideIcons.library),
                      TkTab(value: QuestionSource.past, label: tabs.past, icon: LucideIcons.history),
                    ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        AnimatedSize(
          duration: sizeDuration(context, TkMotion.field),
          curve: TkMotion.easeOut,
          alignment: Alignment.topLeft,
          child: AnimatedSwitcher(
            duration: TkMotion.of(context, const Duration(milliseconds: 200)),
            child: showSearch
                ? Padding(
                    key: const ValueKey('search'),
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TkSearchField(controller: search, hint: context.t.assignments.questions.search, onChanged: cubit.setSearch),
                  )
                : const SizedBox(key: ValueKey('none'), width: double.infinity),
          ),
        ),
        AnimatedSwitcher(
          duration: TkMotion.of(context, const Duration(milliseconds: 200)),
          layoutBuilder: (current, previous) => Stack(alignment: Alignment.topLeft, children: [...previous, ?current]),
          child: KeyedSubtree(
            key: ValueKey('${s.source}-${s.openPaperId}'),
            child: switch (s.source) {
              QuestionSource.paper => PaperSource(state: s),
              QuestionSource.bank => BankSource(state: s),
              QuestionSource.past => PastSource(state: s),
            },
          ),
        ),
      ],
    );
  }
}
