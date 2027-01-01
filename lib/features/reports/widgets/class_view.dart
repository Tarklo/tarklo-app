// The Classes view: Folio's block, headline numbers, the weekly chart, chapters, the score
// spread and the students who need a look.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../report_format.dart';
import '../state/report_folio.dart';
import '../state/reports_cubit.dart';
import 'chapter_card.dart';
import 'report_parts.dart';
import 'spread_card.dart';
import 'watchlist_card.dart';
import 'weekly_card.dart';
import 'folio_block.dart';

class ClassView extends StatefulWidget {
  const ClassView({super.key});

  @override
  State<ClassView> createState() => _ClassViewState();
}

class _ClassViewState extends State<ClassView> {
  /// The chapter the teacher tapped; Folio's block follows it.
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
        final l = context.t.reports;
        final o = s.overview;
        if (s.overviewLoad == Load.failed) {
          return TkErrorState(message: s.overviewError ?? ReportsCubit.overviewErrorText, onRetry: cubit.retry);
        }
        if (o == null) return TkLoading(label: l.page.loadingReport);
        final refetching = s.overviewLoad == Load.loading;
        if (overviewIsEmpty(o)) {
          final className = s.selectedClass?.name;
          final period = periodPhrase(s.weeks);
          return Refetching(
            active: refetching,
            child: TkEmptyState(
              art: const Icon(LucideIcons.chartColumn, size: 32),
              title: l.empty.title,
              body: className == null ? l.empty.body(period: period) : l.empty.bodyIn(className: className, period: period),
              action: s.weeks < 26 ? TkButton(label: l.empty.showSixMonths, variant: TkButtonVariant.outline, onPressed: () => cubit.selectWeeks(26)) : null,
            ),
          );
        }
        return Refetching(active: refetching, child: _content(context, s, o));
      },
    );
  }

  /// Asks Folio for a practice set on the chapter in focus (or the weakest one) for the class in view.
  Future<FolioAsk> _askPractice(ReportsState s, ChapterAverage? focus, WeakestChapter? weak) {
    final chapter = focus?.name ?? weak!.name;
    final average = focus != null ? focus.average : weak!.average;
    final classId = s.classId ?? (focus == null ? weak!.classId : null);
    final className = s.selectedClass?.name ?? (focus == null ? weak!.className : '');
    return ReportFolio.instance.askPractice(
      title: 'Practice: $chapter${className.isEmpty ? '' : ' for $className'}', // i18n-ignore
      message: practiceMessage(chapter: chapter, className: className.isEmpty ? null : className, average: average),
      context: [if (classId != null) ContextChip(kind: ContextChipKind.classroom, id: '$classId', label: className)],
    );
  }

  Widget _content(BuildContext context, ReportsState s, ReportOverview o) {
    final cubit = context.read<ReportsCubit>();
    final l = context.t.reports;
    final focus = o.chapters.where((c) => c.bankId == _focusBankId).firstOrNull;
    final weak = o.weakestChapter;
    final allScope = s.classId == null;

    final String overline, text;
    final z = l.folio;
    if (focus != null) {
      overline = z.focusOverline(name: focus.name);
      text = allScope
          ? z.focusAll(name: focus.name, pct: tkPct(focus.average), n: focus.answered)
          : z.focusIn(name: focus.name, pct: tkPct(focus.average), n: focus.answered, className: s.selectedClass?.name ?? '');
    } else if (weak != null) {
      overline = z.weakest;
      text = allScope
          ? (weak.className.isNotEmpty ? z.weakAllIn(name: weak.name, pct: tkPct(weak.average), className: weak.className) : z.weakAll(name: weak.name, pct: tkPct(weak.average)))
          : z.weakIn(className: s.selectedClass?.name ?? weak.className, name: weak.name, pct: tkPct(weak.average));
    } else {
      overline = z.weakest;
      text = z.none;
    }

    final kpis = EvenGrid(
      children: [
        KpiTile(
          label: allScope ? l.kpi.average : l.kpi.classAverage,
          figure: CountUp(value: o.average, suffix: '%'),
          footer: DeltaLine(change: o.averageChange),
        ),
        KpiTile(
          label: l.kpi.onTime,
          figure: CountUp(value: o.onTimeRate, suffix: '%'),
          footer: DeltaLine(change: o.onTimeChange),
        ),
        KpiTile(
          label: l.kpi.answersMarked,
          figure: CountUp(value: o.answersMarked.toDouble()),
          footer: MutedLine(l.kpi.autoMarked(count: o.autoMarked), icon: LucideIcons.check),
        ),
        KpiTile(
          label: l.kpi.toWatch,
          figure: CountUp(value: o.watchlist.length.toDouble()),
          footer: MutedLine(o.watchlist.isEmpty ? l.kpi.keepingUp : l.kpi.watchRule),
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TkEntrance(
          index: 0,
          child: FolioBlock(
            overline: overline,
            text: text,
            actionEnabled: focus != null || weak != null,
            resetKey: '${s.classId}|${s.weeks}|${focus?.bankId}',
            onAction: focus == null && weak == null ? null : () => _askPractice(s, focus, weak),
          ),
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
            right: ChapterCard(
              chapters: o.chapters,
              focusBankId: _focusBankId,
              onTap: (id) => setState(() => _focusBankId = _focusBankId == id ? null : id),
              scopeName: s.selectedClass?.name ?? o.classes.map((c) => c.name).join(', '),
              weeks: s.weeks,
            ),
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
