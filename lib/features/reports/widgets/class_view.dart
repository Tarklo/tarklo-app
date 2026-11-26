// The Classes view: Zuro's block, headline numbers, the weekly chart, chapters, the score
// spread and the students who need a look.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../report_format.dart';
import '../state/reports_cubit.dart';
import 'chapter_card.dart';
import 'report_parts.dart';
import 'spread_card.dart';
import 'watchlist_card.dart';
import 'weekly_card.dart';
import 'zuro_block.dart';

class ClassView extends StatefulWidget {
  const ClassView({super.key});

  @override
  State<ClassView> createState() => _ClassViewState();
}

class _ClassViewState extends State<ClassView> {
  /// The chapter the teacher tapped; Zuro's block follows it.
  int? _focusBankId;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReportsCubit, ReportsState>(
      listenWhen: (a, b) => a.classId != b.classId || a.weeks != b.weeks,
      listener: (context, s) => setState(() => _focusBankId = null),
      buildWhen: (a, b) =>
          a.overview != b.overview || a.contextOverview != b.contextOverview || a.overviewLoad != b.overviewLoad || a.classId != b.classId || a.classes != b.classes,
      builder: (context, s) {
        final cubit = context.read<ReportsCubit>();
        final o = s.overview;
        if (s.overviewLoad == Load.failed) {
          return TkErrorState(message: s.overviewError ?? ReportsCubit.overviewErrorText, onRetry: cubit.retry);
        }
        if (o == null) return const TkLoading(label: 'Loading the report…');
        final refetching = s.overviewLoad == Load.loading;
        if (overviewIsEmpty(o)) {
          final scope = s.selectedClass == null ? '' : ' in ${s.selectedClass!.name}';
          return Refetching(
            active: refetching,
            child: TkEmptyState(
              art: const Icon(LucideIcons.chartColumn, size: 32),
              title: 'Reports fill in once marks are released',
              body: 'Nothing has been marked$scope ${periodPhrase(s.weeks)}. Release marks from an assignment, or look further back.',
              action: s.weeks < 26 ? TkButton(label: 'Show the last 6 months', variant: TkButtonVariant.outline, onPressed: () => cubit.selectWeeks(26)) : null,
            ),
          );
        }
        return Refetching(active: refetching, child: _content(context, s, o));
      },
    );
  }

  Widget _content(BuildContext context, ReportsState s, ReportOverview o) {
    final cubit = context.read<ReportsCubit>();
    final focus = o.chapters.where((c) => c.bankId == _focusBankId).firstOrNull;
    final weak = o.weakestChapter;
    final allScope = s.classId == null;

    final String overline, text;
    if (focus != null) {
      overline = 'Zuro · ${focus.name}';
      text =
          '${focus.name} averages ${tkPct(focus.average)} over ${tkCount(focus.answered, 'answer', 'answers')}'
          '${allScope ? '' : ' in ${s.selectedClass?.name ?? ''}'}. Zuro can make a short practice set on it, easiest questions first.';
    } else if (weak != null) {
      overline = 'Weakest chapter';
      final where = allScope && weak.className.isNotEmpty ? ' (${weak.className})' : '';
      text =
          '${allScope ? 'Across your classes' : 'In ${s.selectedClass?.name ?? weak.className}'}, ${weak.name} is the weakest chapter at ${tkPct(weak.average)}$where. '
          'Zuro can make a short practice set on it before the next test.';
    } else {
      overline = 'Weakest chapter';
      text = 'No chapter stands out yet. Once more answers are marked, the one to revisit shows here.';
    }

    final kpis = EvenGrid(
      children: [
        KpiTile(
          label: allScope ? 'Average' : 'Class average',
          figure: CountUp(value: o.average, suffix: '%'),
          footer: DeltaLine(change: o.averageChange),
        ),
        KpiTile(
          label: 'Handed in on time',
          figure: CountUp(value: o.onTimeRate, suffix: '%'),
          footer: DeltaLine(change: o.onTimeChange),
        ),
        KpiTile(
          label: 'Answers marked',
          figure: CountUp(value: o.answersMarked.toDouble()),
          footer: MutedLine('${o.autoMarked} marked for you automatically', icon: LucideIcons.check),
        ),
        KpiTile(
          label: 'Students to watch',
          figure: CountUp(value: o.watchlist.length.toDouble()),
          footer: MutedLine(o.watchlist.isEmpty ? 'Everyone is keeping up' : '10+ points below class, or dropping'),
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TkEntrance(
          index: 0,
          child: ZuroBlock(overline: overline, text: text, actionEnabled: focus != null || weak != null, resetKey: '${s.classId}|${s.weeks}|${focus?.bankId}'),
        ),
        const SizedBox(height: 18),
        TkEntrance(index: 1, child: kpis),
        const SizedBox(height: 14),
        TkEntrance(
          index: 2,
          child: TwoCol(
            left: WeeklyCard(
              overview: o,
              allClasses: s.contextOverview,
              classOrder: [for (final c in s.classes) c.id],
              selectedClassId: s.classId,
              onSelectClass: cubit.selectClass,
            ),
            right: ChapterCard(chapters: o.chapters, focusBankId: _focusBankId, onTap: (id) => setState(() => _focusBankId = _focusBankId == id ? null : id)),
          ),
        ),
        const SizedBox(height: 14),
        TkEntrance(
          index: 3,
          child: TwoCol(
            fixedLeft: true,
            left: SpreadCard(test: o.latestTest, byType: o.byType),
            right: WatchlistCard(
              students: o.watchlist,
              onOpen: (w) => cubit.openStudent(w.student.id, classId: w.classId),
            ),
          ),
        ),
      ],
    );
  }
}
