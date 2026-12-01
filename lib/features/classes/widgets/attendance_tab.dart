import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/attendance_cubit.dart';
import '../state/classes_logic.dart';
import '../state/classes_text.dart';
import '../state/load_status.dart';
import 'common.dart';

/// Attendance: a session segment (today and the last few days), the day's counts, All present and
/// Take by voice, then a row per student with Present / Late / Absent (saved at once), this month's
/// rate and the last 5 days as dots.
class AttendanceTab extends StatefulWidget {
  const AttendanceTab({super.key, required this.klass});

  final ClassSummary klass;

  @override
  State<AttendanceTab> createState() => _AttendanceTabState();
}

class _AttendanceTabState extends State<AttendanceTab> {
  bool _voice = false;
  bool _allBusy = false;

  Future<void> _mark(AttendanceRow row, AttendanceStatus status) async {
    if (row.status == status) return;
    final ok = await context.read<AttendanceCubit>().mark(row.student.id, status);
    if (ok && mounted) TkToast.show(context, context.t.classes.attendance.saved, icon: LucideIcons.calendarCheck);
  }

  Future<void> _allPresent(int unmarked, int total) async {
    setState(() => _allBusy = true);
    final ok = await context.read<AttendanceCubit>().allPresent();
    if (!mounted) return;
    setState(() => _allBusy = false);
    if (!ok) return;
    final l = context.t.classes.attendance;
    final message = unmarked == total ? l.allMarked(total: total) : l.moreMarked(n: unmarked);
    TkToast.show(context, message, icon: LucideIcons.checkCheck);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.classes.attendance;
    final state = context.watch<AttendanceCubit>().state;
    final cubit = context.read<AttendanceCubit>();
    switch (state.status) {
      case LoadStatus.loading:
        return TkLoading(label: l.loading);
      case LoadStatus.error:
        return TkErrorState(message: state.error ?? '', onRetry: cubit.load);
      case LoadStatus.loaded:
        break;
    }
    final sheet = state.sheet;
    final counts = sheet?.counts;
    final toolbar = Wrap(
      spacing: 12,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (state.days.isNotEmpty)
          TkTabs<int>(
            dense: true,
            selected: state.selected,
            onChanged: cubit.select,
            tabs: [for (var i = 0; i < state.days.length; i++) TkTab(value: i, label: attendanceDayLabel(state.days[i]))],
          ),
        if (counts != null) _Counts(counts: counts),
      ],
    );
    final unmarked = counts?.unmarked ?? 0;
    final actions = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        TkButton(
          label: l.allPresent,
          icon: LucideIcons.checkCheck,
          variant: TkButtonVariant.outline,
          size: TkButtonSize.sm,
          busy: _allBusy,
          busyLabel: l.saving,
          onPressed: sheet == null || unmarked == 0 ? null : () => _allPresent(unmarked, sheet.rows.length),
        ),
        TkButton(label: l.byVoice, icon: LucideIcons.mic, variant: TkButtonVariant.outline, size: TkButtonSize.sm, onPressed: () => setState(() => _voice = !_voice)),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, c) => c.maxWidth < 720
              ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [toolbar, const SizedBox(height: 10), actions])
              : Row(
                  children: [
                    Expanded(child: toolbar),
                    const SizedBox(width: 12),
                    actions,
                  ],
                ),
        ),
        const SizedBox(height: 12),
        SmoothSize(
          duration: TkMotion.of(context, TkMotion.field),
          child: _voice ? const Padding(padding: EdgeInsets.only(bottom: 12), child: _VoiceNotice()) : const SizedBox(width: double.infinity),
        ),
        RevealNotice(message: state.notice, onDismiss: cubit.dismissNotice),
        PanelSwitcher(
          rise: 6,
          child: KeyedSubtree(
            key: ValueKey('${state.selected}-${state.sheetStatus.name}'),
            child: switch (state.sheetStatus) {
              LoadStatus.loading => const TkLoading(padding: EdgeInsets.all(32)),
              LoadStatus.error => TkErrorState(message: state.sheetError ?? '', onRetry: cubit.retrySheet),
              LoadStatus.loaded when sheet == null || sheet.rows.isEmpty => TkEmptyState(
                art: Icon(LucideIcons.calendarCheck, size: 28, color: tk.inkMuted),
                title: l.noneTitle,
                body: l.noneBody(name: widget.klass.name),
              ),
              LoadStatus.loaded => _Register(rows: sheet!.rows, onMark: _mark),
            },
          ),
        ),
      ],
    );
  }
}

/// "26 present · 1 late · 2 absent", with "· 3 not marked" while anyone is.
class _Counts extends StatelessWidget {
  const _Counts({required this.counts});

  final AttendanceCounts counts;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final mono = TkType.mono(fontSize: 13, fontWeight: FontWeight.w600, color: tk.ink);
    final words = context.t.classes.labels.attendance;
    TextSpan n(int v) => TextSpan(text: '$v', style: mono);
    return Text.rich(
      TextSpan(
        children: [
          n(counts.present),
          TextSpan(text: ' ${AttendanceStatus.present.text.toLowerCase()} · '),
          n(counts.late),
          TextSpan(text: ' ${AttendanceStatus.late.text.toLowerCase()} · '),
          n(counts.absent),
          TextSpan(text: ' ${AttendanceStatus.absent.text.toLowerCase()}'),
          if (counts.unmarked > 0) ...[const TextSpan(text: ' · '), n(counts.unmarked), TextSpan(text: ' ${words.notMarked}')],
        ],
      ),
      style: TkType.sans(fontSize: 13, color: tk.inkMuted),
    );
  }
}

class _VoiceNotice extends StatelessWidget {
  const _VoiceNotice();

  @override
  Widget build(BuildContext context) {
    final l = context.t.classes.attendance;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ZuroNotConnected(compact: true, message: l.voiceNote),
        const SizedBox(height: 6),
        TkLink(label: l.voiceLink, icon: LucideIcons.mic, fontSize: 13, onPressed: () => context.go('/zuro/voice')),
      ],
    );
  }
}

/// Column widths: student (flex), this session, this month, last 5.
const _cols = <double?>[null, 280, 110, 110];

Widget _cells(List<Widget> children) => Row(
  children: [
    for (var i = 0; i < children.length; i++)
      if (_cols[i] == null) Expanded(child: children[i]) else SizedBox(width: _cols[i], child: children[i]),
  ],
);

class _Register extends StatelessWidget {
  const _Register({required this.rows, required this.onMark});

  final List<AttendanceRow> rows;
  final void Function(AttendanceRow row, AttendanceStatus status) onMark;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        const minWidth = 720.0;
        final width = math.max(c.maxWidth, minWidth);
        final cols = context.t.classes.attendance.cols;
        final table = SizedBox(
          width: width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                child: _cells([TkOverline(cols.student), TkOverline(cols.session), TkOverline(cols.month), TkOverline(cols.last5)]),
              ),
              for (var i = 0; i < rows.length; i++)
                StaggerRise(
                  key: ValueKey(rows[i].student.id),
                  index: i,
                  child: _RegisterRow(row: rows[i], onMark: (s) => onMark(rows[i], s)),
                ),
            ],
          ),
        );
        if (width <= c.maxWidth) return table;
        return Scrollbar(
          child: SingleChildScrollView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.only(bottom: 10), child: table),
        );
      },
    );
  }
}

class _RegisterRow extends StatefulWidget {
  const _RegisterRow({required this.row, required this.onMark});

  final AttendanceRow row;
  final ValueChanged<AttendanceStatus> onMark;

  @override
  State<_RegisterRow> createState() => _RegisterRowState();
}

class _RegisterRowState extends State<_RegisterRow> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final r = widget.row;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: _hover ? tk.paperSunk : Colors.transparent,
          border: Border(top: BorderSide(color: tk.rule)),
        ),
        child: _cells([
          Row(
            children: [
              TkAvatar(initials: r.student.initials, seed: r.student.id, size: 34),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r.student.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.ink),
                    ),
                    if (r.rollNo.isNotEmpty)
                      Text(
                        context.t.classes.attendance.roll(rollNo: r.rollNo),
                        style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: StatusSegment(name: r.student.name, value: r.status, onChanged: widget.onMark),
            ),
          ),
          Text(tkPct(r.monthRate), style: TkType.mono(fontSize: 13, color: r.monthRate == null ? tk.inkMuted : tk.ink)),
          Align(
            alignment: Alignment.centerLeft,
            child: LastFiveDots(last5: r.last5),
          ),
        ]),
      ),
    );
  }
}

/// Present / Late / Absent in one sunk pill; the chosen one takes its colour (mint, muted, coral).
class StatusSegment extends StatelessWidget {
  const StatusSegment({super.key, required this.name, required this.value, required this.onChanged});

  final String name;
  final AttendanceStatus? value;
  final ValueChanged<AttendanceStatus> onChanged;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final s in AttendanceStatus.values) ...[
            if (s != AttendanceStatus.values.first) const SizedBox(width: 2),
            _SegmentButton(status: s, on: value == s, name: name, onTap: () => onChanged(s)),
          ],
        ],
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({required this.status, required this.on, required this.name, required this.onTap});

  final AttendanceStatus status;
  final bool on;
  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final (Color bg, Color fg) = switch (status) {
      AttendanceStatus.present => (tk.mintSoft, tk.mintInk),
      AttendanceStatus.late => (tk.paperRaised, tk.ink),
      AttendanceStatus.absent => (tk.coralSoft, tk.coralInk),
    };
    return Semantics(
      selected: on,
      inMutuallyExclusiveGroup: true,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: '${status.text}, $name',
        pressScale: .96,
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, const Duration(milliseconds: 150)),
          curve: TkMotion.easeOut,
          height: 28,
          padding: const EdgeInsets.symmetric(horizontal: 11),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: on ? bg : (s.hovered ? tk.paperRaised.withValues(alpha: .6) : Colors.transparent),
            borderRadius: BorderRadius.circular(TkSize.radiusPill),
          ),
          child: Text(
            status.text,
            style: TkType.sans(fontSize: 13, fontWeight: on ? FontWeight.w600 : FontWeight.w400, color: on ? fg : tk.inkMuted),
          ),
        ),
      ),
    );
  }
}

/// The last 5 marked days, newest first: mint present, muted late, coral absent, a ring when unmarked.
class LastFiveDots extends StatelessWidget {
  const LastFiveDots({super.key, required this.last5});

  final List<AttendanceStatus?> last5;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    if (last5.isEmpty) return Text('–', style: TkType.sans(fontSize: 13, color: tk.inkMuted));
    final l = context.t.classes;
    final words = last5.map((s) => s?.text.toLowerCase() ?? l.labels.attendance.notMarked).join(', ');
    return Semantics(
      label: l.attendance.lastDays(n: last5.length, words: words),
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < last5.length; i++) ...[
              if (i > 0) const SizedBox(width: 4),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: switch (last5[i]) {
                    AttendanceStatus.present => tk.mint,
                    AttendanceStatus.late => tk.inkMuted,
                    AttendanceStatus.absent => tk.coral,
                    null => Colors.transparent,
                  },
                  border: last5[i] == null ? Border.all(color: tk.ruleStrong, width: 1.5) : null,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
