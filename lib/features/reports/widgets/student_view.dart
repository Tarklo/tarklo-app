// The One student view: who they are, Zuro's read (needs Zuro), the parent note step (needs
// Zuro), headline numbers, every piece of work, chapters, lost marks and the assignment list.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../report_format.dart';
import '../state/export_cubit.dart';
import '../state/reports_cubit.dart';
import 'report_parts.dart';
import 'student_sections.dart';
import 'zuro_block.dart';

class StudentView extends StatelessWidget {
  const StudentView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportsCubit, ReportsState>(
      buildWhen: (a, b) => a.student != b.student || a.studentLoad != b.studentLoad || a.studentId != b.studentId || a.rostersLoad != b.rostersLoad || a.weeks != b.weeks,
      builder: (context, s) {
        final cubit = context.read<ReportsCubit>();
        final l = context.t.reports;
        if (s.studentLoad == Load.failed) {
          return TkErrorState(message: s.studentError ?? ReportsCubit.studentErrorText, onRetry: cubit.retry);
        }
        final r = s.student;
        final current = r != null && r.student.id == s.studentId;
        if (s.studentId == null && s.studentLoad == Load.ready) {
          return TkEmptyState(
            art: const Icon(LucideIcons.usersRound, size: 32),
            title: l.student.noStudentsTitle,
            body: l.student.noStudentsBody,
            action: TkButton(
              label: l.student.goClasses,
              variant: TkButtonVariant.outline,
              icon: LucideIcons.arrowRight,
              onPressed: () => GoRouter.maybeOf(context)?.go('/classes'),
            ),
          );
        }
        if (!current) return TkLoading(label: l.page.loadingReport);
        return Refetching(
          active: s.studentLoad == Load.loading,
          child: _StudentReportBody(key: ValueKey('${r.student.id}|${r.classInfo.id}'), report: r, weeks: s.weeks),
        );
      },
    );
  }
}

class _StudentReportBody extends StatelessWidget {
  const _StudentReportBody({super.key, required this.report, required this.weeks});

  final StudentReport report;
  final int weeks;

  @override
  Widget build(BuildContext context) {
    final r = report;
    final l = context.t.reports;
    final first = firstName(r.student.name);
    final noWork = r.work.isEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TkEntrance(
          index: 0,
          child: _ParentNoteAndHead(report: r, weeks: weeks),
        ),
        const SizedBox(height: 14),
        TkEntrance(
          index: 1,
          child: ZuroBlock(
            overline: l.zuro.studentRead(name: first),
            text: l.zuro.studentBody(name: first),
            alwaysNotConnected: true,
            resetKey: r.student.id,
          ),
        ),
        const SizedBox(height: 14),
        if (noWork)
          TkEntrance(
            index: 2,
            child: TkCard(
              child: TkEmptyState(
                art: const Icon(LucideIcons.fileText, size: 30),
                title: l.student.noWorkTitle(name: first),
                body: l.student.noWorkBody(className: r.classInfo.name),
              ),
            ),
          )
        else ...[
          TkEntrance(index: 2, child: _Kpis(report: r)),
          const SizedBox(height: 14),
          TkEntrance(
            index: 3,
            child: TwoCol(
              left: WorkChartCard(report: r),
              right: StudentChaptersCard(report: r),
            ),
          ),
          const SizedBox(height: 14),
          TkEntrance(
            index: 4,
            child: TwoCol(
              fixedLeft: true,
              left: LostMarksCard(report: r, weeks: weeks),
              right: AssignmentsCard(report: r),
            ),
          ),
        ],
      ],
    );
  }
}

class _Kpis extends StatelessWidget {
  const _Kpis({required this.report});

  final StudentReport report;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports;
    final r = report;
    final h = r.handIns;
    final standing = r.standing;
    final evening = Theme.of(context).brightness == Brightness.dark;
    // "{done} of {total}" with the number in big mono, whichever side of it each language puts its words.
    final (onTimeBefore, onTimeAfter) = around((v) => l.student.onTimeOf(done: v, total: h.total));
    return EvenGrid(
      children: [
        KpiTile(
          label: l.kpi.average,
          figure: CountUp(value: r.average, suffix: '%'),
          footer: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DeltaLine(change: r.averageChange),
              const SizedBox(height: 2),
              MutedLine(l.student.classAverage(pct: tkPct(r.classAverage))),
            ],
          ),
        ),
        KpiTile(
          label: l.kpi.onTime,
          figure: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: onTimeBefore,
                  style: TkType.sans(fontSize: 22, color: tk.inkMuted),
                ),
                TextSpan(
                  text: '${h.onTime}',
                  style: TkType.mono(fontSize: 40, fontWeight: FontWeight.w600, color: tk.ink).copyWith(height: 1.05),
                ),
                TextSpan(
                  text: onTimeAfter,
                  style: TkType.sans(fontSize: 22, color: tk.inkMuted),
                ),
              ],
            ),
          ),
          footer: h.total == 0
              ? MutedLine(l.student.nothingDue)
              : h.late == 0 && h.missing == 0
              ? MutedLine(l.student.neverLate, icon: LucideIcons.check, color: tk.mintInk)
              : MutedLine(
                  [if (h.late > 0) l.student.late(n: h.late), if (h.missing > 0) l.student.missing(n: h.missing)].join(' · '),
                  icon: h.missing > 0 ? LucideIcons.circleAlert : LucideIcons.clock,
                  color: h.missing > 0 ? tk.danger : tk.inkMuted,
                ),
        ),
        KpiTile(
          label: l.student.pilo,
          figure: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(color: tk.marigoldSoft, shape: BoxShape.circle),
                child: SvgPicture.asset(TkMascots.pilo(PiloMood.hello, evening: evening), semanticsLabel: 'Pilo'), // i18n-ignore
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  l.student.notTracked,
                  style: TkType.sans(fontSize: 17, fontWeight: FontWeight.w600, color: tk.ink),
                ),
              ),
            ],
          ),
          footer: MutedLine(l.student.piloNote),
        ),
        KpiTile(
          label: l.student.standing,
          figure: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(standing == null ? '–' : standingLabel(standing), style: TkType.display(fontSize: 32, color: tk.ink).copyWith(height: 1.1)),
          ),
          footer: MutedLine(standing == null ? l.student.standingNone : l.student.standingLine(rank: ordinal(standing.rank), total: standing.of, className: r.classInfo.name)),
        ),
      ],
    );
  }
}

/// The student header with its two actions, and the parent note as an inline step under it.
class _ParentNoteAndHead extends StatefulWidget {
  const _ParentNoteAndHead({required this.report, required this.weeks});

  final StudentReport report;
  final int weeks;

  @override
  State<_ParentNoteAndHead> createState() => _ParentNoteAndHeadState();
}

class _ParentNoteAndHeadState extends State<_ParentNoteAndHead> {
  /// null = closed; working while Zuro "drafts"; waiting once it is clear Zuro is needed.
  MascotState? _note;
  int _run = 0;

  Future<void> _toggleNote() async {
    final run = ++_run;
    if (_note != null) {
      setState(() => _note = null);
      return;
    }
    setState(() => _note = MascotState.working);
    await Future<void>.delayed(TkMotion.of(context, const Duration(milliseconds: 1000)));
    if (mounted && run == _run) setState(() => _note = MascotState.waiting);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports;
    final r = widget.report;
    final first = firstName(r.student.name);
    final sub = [
      r.classInfo.name,
      if (r.classInfo.subject.isNotEmpty) r.classInfo.subject,
      if (r.rollNo.isNotEmpty) l.header.roll(no: r.rollNo),
      if (r.email.isNotEmpty) r.email,
    ].join(' · ');
    final exporting = context.select<ExportCubit, bool>((c) => c.state.running == ExportKind.pdf);
    final actions = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        TkButton(label: l.student.draftNote, icon: LucideIcons.mail, variant: TkButtonVariant.outline, onPressed: _toggleNote),
        TkButton(
          label: l.student.card,
          icon: LucideIcons.fileText,
          variant: TkButtonVariant.outline,
          busy: exporting,
          busyLabel: l.student.making,
          onPressed: () => context.read<ExportCubit>().exportStudentPdf(r, weeks: widget.weeks),
        ),
      ],
    );
    final who = Row(
      children: [
        TkAvatar(initials: r.student.initials, seed: r.student.id, size: 64),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(r.student.name, style: TkType.display(fontSize: 30, color: tk.ink).copyWith(height: 1.1)),
              const SizedBox(height: 4),
              Text(sub, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
            ],
          ),
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, c) => c.maxWidth < 760
              ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [who, const SizedBox(height: 12), actions])
              : Row(
                  children: [
                    Expanded(child: who),
                    const SizedBox(width: 16),
                    actions,
                  ],
                ),
        ),
        AnimatedSize(
          duration: TkMotion.of(context, const Duration(milliseconds: 320)),
          curve: TkMotion.easeOut,
          alignment: Alignment.topCenter,
          child: _note == null
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
                    decoration: BoxDecoration(
                      color: tk.paperRaised,
                      borderRadius: BorderRadius.circular(TkSize.radiusLg),
                      border: Border.all(color: tk.rule, width: 1.5),
                    ),
                    child: AnimatedSwitcher(
                      duration: TkMotion.of(context, const Duration(milliseconds: 220)),
                      child: _note == MascotState.working
                          ? Container(
                              key: const ValueKey('working'),
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(TkSize.radiusMd)),
                              child: Row(
                                children: [
                                  const ZuroMascot(state: MascotState.working, size: 34),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      l.student.drafting(name: first),
                                      style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.marigoldInk),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Column(
                              key: const ValueKey('waiting'),
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TkOverline(l.student.noteTitle),
                                const SizedBox(height: 10),
                                const ZuroNotConnected(),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        l.student.noteBody(name: first),
                                        style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    TkButton(label: l.export.close, variant: TkButtonVariant.ghost, size: TkButtonSize.sm, onPressed: _toggleNote),
                                  ],
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
