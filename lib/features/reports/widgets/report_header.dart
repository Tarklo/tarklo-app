// The page head (overline, headline, summary line, Export menu), the filter row (view
// switch, class tabs or the student picker, period menu) and the inline export step.

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../report_format.dart';
import '../state/export_cubit.dart';
import '../state/reports_cubit.dart';
import 'report_parts.dart';
import 'student_picker.dart';

/// "4 classes, 52 students · this term · 1 Sep – 26 Nov".
String reportSummary(ReportsState s) {
  final l = t.reports.header;
  if (s.view == ReportsView.student) {
    final r = s.student?.student.id == s.studentId ? s.student : null;
    if (r == null) return periodLabel(s.weeks);
    return [r.classInfo.name, if (r.rollNo.isNotEmpty) l.roll(no: r.rollNo), periodPhrase(s.weeks)].join(' · ');
  }
  final o = s.overview;
  final cls = s.selectedClass;
  final students = o != null ? o.classes.fold<int>(0, (p, c) => p + c.studentCount) : (cls?.studentCount ?? s.classes.fold<int>(0, (p, c) => p + c.studentCount));
  final who = cls == null
      ? l.summaryAll(
          classes: l.classCount(n: s.classes.length),
          students: l.studentCount(n: students),
        )
      : l.summaryOne(
          className: cls.name,
          students: l.studentCount(n: students),
        );
  return [who, periodPhrase(s.weeks), if (o != null) dateRange(o.from, o.to)].join(' · ');
}

class ReportHeader extends StatelessWidget {
  const ReportHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.header;
    final s = context.watch<ReportsCubit>().state;
    final r = s.student?.student.id == s.studentId ? s.student : null;
    final title = s.view == ReportsView.student && r != null ? l.titleStudent(name: firstName(r.student.name)) : l.titleClasses;
    final ready = s.classesLoad == Load.ready && s.classes.isNotEmpty;
    final head = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TkOverline(l.overline, color: tk.cobalt),
        const SizedBox(height: 6),
        _Fade(
          id: title,
          child: Text(
            title,
            style: TkType.display(fontSize: MediaQuery.sizeOf(context).width < 600 ? 34 : 44, color: tk.ink).copyWith(height: 1.05),
          ),
        ),
        if (ready) ...[
          const SizedBox(height: 6),
          _Fade(
            id: reportSummary(s),
            child: Text(reportSummary(s), style: TkType.sans(fontSize: 15, color: tk.inkMuted)),
          ),
        ],
      ],
    );
    return LayoutBuilder(
      builder: (context, c) {
        if (!ready) return head;
        if (c.maxWidth < 640) {
          return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [head, const SizedBox(height: 14), const _ExportMenu()]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(child: head),
            const SizedBox(width: 16),
            const _ExportMenu(),
          ],
        );
      },
    );
  }
}

class _Fade extends StatelessWidget {
  const _Fade({required this.id, required this.child});

  final String id;
  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: TkMotion.of(context, const Duration(milliseconds: 200)),
    reverseDuration: TkMotion.of(context, const Duration(milliseconds: 110)),
    layoutBuilder: (current, previous) => Stack(alignment: Alignment.topLeft, children: [...previous, ?current]),
    transitionBuilder: (child, a) => FadeTransition(
      opacity: a,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, .06), end: Offset.zero).animate(a),
        child: child,
      ),
    ),
    child: KeyedSubtree(key: ValueKey(id), child: child),
  );
}

class _ExportMenu extends StatelessWidget {
  const _ExportMenu();

  @override
  Widget build(BuildContext context) {
    final l = context.t.reports;
    final s = context.watch<ReportsCubit>().state;
    final export = context.watch<ExportCubit>();
    final student = s.view == ReportsView.student && s.student?.student.id == s.studentId ? s.student : null;
    final o = s.overview;
    // The PDF and the file names use the English scope; the screen and the spreadsheet use the language showing.
    final scope = s.selectedClass?.name ?? 'All classes'; // i18n-ignore
    final scopeLabel = s.selectedClass?.name ?? l.filters.allClasses;
    final busy = export.state.running == ExportKind.pdf || export.state.running == ExportKind.spreadsheet;

    void reportCards() {
      final classId = s.view == ReportsView.student ? s.studentClassId : s.classId;
      final cls = s.classById(classId);
      if (cls == null) {
        export.askForClass();
      } else {
        export.reportCards(classId: cls.id, className: cls.name, weeks: s.weeks);
      }
    }

    final items = s.view == ReportsView.student
        ? [
            TkMenuItem(
              label: l.export.cardAsPdf,
              icon: LucideIcons.fileText,
              onTap: student == null ? null : () => export.exportStudentPdf(student, weeks: s.weeks),
            ),
            TkMenuItem(
              label: l.export.marksSheet,
              icon: LucideIcons.table2,
              onTap: student == null ? null : () => export.exportStudentSpreadsheet(student, weeks: s.weeks),
            ),
            TkMenuItem(label: l.export.cardForEach, subtitle: s.classById(s.studentClassId)?.name, icon: LucideIcons.users, onTap: reportCards),
          ]
        : [
            TkMenuItem(
              label: l.export.reportAsPdf,
              subtitle: scopeLabel,
              icon: LucideIcons.fileText,
              onTap: o == null ? null : () => export.exportOverviewPdf(o, scope: scope),
            ),
            TkMenuItem(
              label: l.export.marksSheet,
              subtitle: scopeLabel,
              icon: LucideIcons.table2,
              onTap: o == null ? null : () => export.exportOverviewSpreadsheet(o, scope: scope, scopeLabel: scopeLabel),
            ),
            TkMenuItem(label: l.export.cardForEach, subtitle: s.selectedClass?.name ?? l.export.pickClass, icon: LucideIcons.users, onTap: reportCards),
          ];
    return TkMenu(
      width: 280,
      items: items,
      builder: (context, open, isOpen) => PillAnchor(label: busy ? l.export.exporting : l.export.export, icon: LucideIcons.download, busy: busy, open: isOpen, onTap: open),
    );
  }
}

class ReportFilters extends StatelessWidget {
  const ReportFilters({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.t.reports.filters;
    final s = context.watch<ReportsCubit>().state;
    final cubit = context.read<ReportsCubit>();
    // Scales down a little rather than overflow on a phone when a language's tab names are long.
    final viewSwitch = FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: TkTabs<ReportsView>(
        tabs: [
          TkTab(value: ReportsView.classes, label: l.classes, icon: LucideIcons.users),
          TkTab(value: ReportsView.student, label: l.oneStudent, icon: LucideIcons.user),
        ],
        selected: s.view,
        onChanged: (v) => v == ReportsView.classes ? cubit.showClasses() : cubit.showStudentView(),
      ),
    );
    if (s.view == ReportsView.student) {
      return Wrap(spacing: 10, runSpacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [viewSwitch, const StudentPicker()]);
    }
    final classTabs = SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: TkTabs<int?>(
        tabs: [
          TkTab<int?>(value: null, label: l.allClasses),
          for (final c in s.classes) TkTab<int?>(value: c.id, label: c.name),
        ],
        selected: s.classId,
        onChanged: cubit.selectClass,
      ),
    );
    final period = TkMenu(
      width: 240,
      items: [for (final p in reportPeriods) TkMenuItem(label: p.label, trailing: p.hint, checked: p.weeks == s.weeks, onTap: () => cubit.selectWeeks(p.weeks))],
      builder: (context, open, isOpen) => PillAnchor(
        label: periodLabel(s.weeks),
        icon: LucideIcons.calendar,
        open: isOpen,
        onTap: open,
        semanticLabel: context.t.reports.period.semantic(label: periodLabel(s.weeks)),
      ),
    );
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth >= 900) {
          return Row(
            children: [
              viewSwitch,
              const SizedBox(width: 10),
              Expanded(
                child: Align(alignment: Alignment.centerLeft, child: classTabs),
              ),
              const SizedBox(width: 10),
              period,
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, children: [viewSwitch, period]),
            const SizedBox(height: 10),
            Align(alignment: Alignment.centerLeft, child: classTabs),
          ],
        );
      },
    );
  }
}

/// The inline export step (Steps, not popups): pick a class for report cards, progress while
/// they are made, or what went wrong.
class ExportPanel extends StatelessWidget {
  const ExportPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final e = context.watch<ExportCubit>().state;
    final show = e.panelOpen || e.failed != null;
    return AnimatedSize(
      duration: TkMotion.of(context, TkMotion.field),
      curve: TkMotion.easeOut,
      alignment: Alignment.topCenter,
      child: show ? Padding(padding: const EdgeInsets.only(bottom: 18), child: _panel(context, e)) : const SizedBox(width: double.infinity),
    );
  }

  Widget _panel(BuildContext context, ExportState e) {
    final tk = context.tk;
    final l = context.t.reports.export;
    final export = context.read<ExportCubit>();
    final reports = context.read<ReportsCubit>();
    final s = reports.state;
    final Widget body;
    if (e.failed != null) {
      body = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(LucideIcons.circleAlert, size: 20, color: tk.danger),
          const SizedBox(width: 10),
          Expanded(
            child: Text(e.error ?? ExportCubit.fileErrorText, style: TkType.sans(fontSize: 14, color: tk.ink)),
          ),
          const SizedBox(width: 10),
          if (e.failed == ExportKind.reportCards && e.classId != null) ...[
            TkButton(
              label: l.tryAgain,
              icon: LucideIcons.refreshCw,
              variant: TkButtonVariant.outline,
              size: TkButtonSize.sm,
              onPressed: () => export.reportCards(classId: e.classId!, className: e.className, weeks: s.weeks),
            ),
            const SizedBox(width: 6),
          ],
          TkButton(label: l.close, variant: TkButtonVariant.ghost, size: TkButtonSize.sm, onPressed: export.dismiss),
        ],
      );
    } else if (e.pickClass) {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.users, size: 18, color: tk.ink),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l.whichClass,
                  style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
                ),
              ),
              TkButton(label: l.cancel, variant: TkButtonVariant.ghost, size: TkButtonSize.sm, onPressed: export.dismiss),
            ],
          ),
          const SizedBox(height: 4),
          Text(l.oneClassAtATime, style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final c in s.classes)
                TkChoiceChip(
                  label: c.name,
                  selected: false,
                  onTap: () {
                    reports.selectClass(c.id);
                    export.reportCards(classId: c.id, className: c.name, weeks: s.weeks);
                  },
                ),
            ],
          ),
        ],
      );
    } else {
      final started = e.total > 0;
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: tk.cobalt)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  started ? l.making(className: e.className) : l.finding(className: e.className),
                  style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
                ),
              ),
              if (started)
                Text(
                  l.progress(done: e.done, total: e.total),
                  style: TkType.mono(fontSize: 13, color: tk.inkMuted),
                ),
              const SizedBox(width: 8),
              TkButton(label: l.cancel, variant: TkButtonVariant.ghost, size: TkButtonSize.sm, onPressed: export.cancel),
            ],
          ),
          const SizedBox(height: 10),
          TkMeter(value: started ? e.done / e.total : 0, height: 8),
        ],
      );
    }
    return TkCard(padding: const EdgeInsets.fromLTRB(18, 14, 14, 14), child: body);
  }
}
