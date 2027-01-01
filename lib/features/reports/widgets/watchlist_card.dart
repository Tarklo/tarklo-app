// "Students who need a look": the server's watchlist, worst first. A name opens the One
// student view; Practice set asks Folio for one, built in the background.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/report_folio.dart';
import 'chart_bits.dart';
import 'report_parts.dart';
import 'folio_block.dart';

class WatchlistCard extends StatelessWidget {
  const WatchlistCard({super.key, required this.students, required this.onOpen});

  final List<WatchlistStudent> students;
  final void Function(WatchlistStudent s) onOpen;

  static const _minTableWidth = 660.0;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.watchlist;
    return ReportSection(
      title: l.title,
      sub: l.sub,
      child: students.isEmpty
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: MutedLine(l.none, icon: LucideIcons.check, color: tk.mintInk),
            )
          : LayoutBuilder(
              builder: (context, c) {
                final table = Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _HeadRow(),
                    for (var i = 0; i < students.length; i++)
                      TkEntrance(
                        index: i,
                        offset: 8,
                        child: _WatchRow(key: ValueKey('${students[i].student.id}-${students[i].classId}'), s: students[i], onOpen: () => onOpen(students[i])),
                      ),
                  ],
                );
                if (c.maxWidth >= _minTableWidth) return table;
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(width: _minTableWidth, child: table),
                );
              },
            ),
    );
  }
}

const _wAvg = 110.0, _wTrend = 96.0, _wWeak = 150.0, _wAct = 150.0;

class _HeadRow extends StatelessWidget {
  const _HeadRow();

  @override
  Widget build(BuildContext context) {
    final l = context.t.reports.watchlist;
    Widget h(String text, {double? w, TextAlign align = TextAlign.left}) {
      final label = Padding(padding: const EdgeInsets.fromLTRB(8, 0, 8, 8), child: TkOverline(text));
      return w == null ? Expanded(child: label) : SizedBox(width: w, child: label);
    }

    return Row(
      children: [
        h(l.student),
        h(l.average, w: _wAvg),
        h(l.trend, w: _wTrend),
        h(l.weakest, w: _wWeak),
        const SizedBox(width: _wAct),
      ],
    );
  }
}

class _WatchRow extends StatefulWidget {
  const _WatchRow({super.key, required this.s, required this.onOpen});

  final WatchlistStudent s;
  final VoidCallback onOpen;

  @override
  State<_WatchRow> createState() => _WatchRowState();
}

class _WatchRowState extends State<_WatchRow> {
  MascotState _state = MascotState.ready;
  FolioAsk? _ask;
  FolioFailure? _failed;

  Future<void> _practice() async {
    final s = widget.s;
    setState(() => (_state = MascotState.working, _ask = null, _failed = null));
    final chapter = s.weakestChapter.trim();
    try {
      final ask = await ReportFolio.instance.askPractice(
        title: 'Practice for ${s.student.name}', // i18n-ignore
        message: chapter.isEmpty
            ? 'Make a short practice set for ${s.student.name} on what they find hardest, easiest questions first.' // i18n-ignore
            : practiceMessage(chapter: chapter, student: s.student.name),
        context: [
          ContextChip(kind: ContextChipKind.student, id: s.student.id, label: s.student.name),
          ContextChip(kind: ContextChipKind.classroom, id: '${s.classId}', label: s.className),
        ],
      );
      if (mounted) setState(() => (_ask = ask, _state = MascotState.ready));
    } on FolioFailure catch (e) {
      if (mounted) setState(() => (_failed = e, _state = MascotState.waiting));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.watchlist;
    final s = widget.s;
    final drop = s.drop.round();
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: tk.rule)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 9),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: TkPressable(
                        onTap: widget.onOpen,
                        focusRadius: 10,
                        pressScale: .98,
                        semanticLabel: l.openReport(name: s.student.name),
                        builder: (context, st) => Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TkAvatar(initials: s.student.initials, seed: s.student.id, size: 34),
                            const SizedBox(width: 10),
                            Flexible(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    s.student.name,
                                    overflow: TextOverflow.ellipsis,
                                    style: TkType.sans(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: st.hovered ? tk.cobalt : tk.ink,
                                    ).copyWith(decoration: st.hovered ? TextDecoration.underline : TextDecoration.none, decorationColor: tk.cobalt),
                                  ),
                                  Text(s.className, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: _wAvg,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Semantics(
                      label: l.avgLabel(pct: tkPct(s.average), n: drop),
                      excludeSemantics: true,
                      child: Row(
                        children: [
                          Text(tkPct(s.average), style: TkType.mono(fontSize: 14, color: tk.ink)),
                          const SizedBox(width: 6),
                          Icon(LucideIcons.arrowDown, size: 14, color: tk.danger),
                          Text(
                            '$drop',
                            style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.danger),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: _wTrend,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Semantics(
                        label: l.trendLabel(values: s.trend.map((v) => tkPct(v)).join(', ')),
                        child: Sparkline(values: s.trend),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: _wWeak,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: s.weakestChapter.isEmpty
                          ? Text('–', style: TkType.sans(fontSize: 13, color: tk.inkMuted))
                          : Container(
                              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                              decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(TkSize.radiusPill)),
                              child: Text(
                                s.weakestChapter,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TkType.sans(fontSize: 12, color: tk.ink),
                              ),
                            ),
                    ),
                  ),
                ),
                SizedBox(
                  width: _wAct,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: _PracticeButton(state: _state, onTap: _practice),
                    ),
                  ),
                ),
              ],
            ),
          ),
          AnimatedSize(
            duration: TkMotion.of(context, TkMotion.field),
            curve: TkMotion.easeOut,
            alignment: Alignment.topCenter,
            child: _ask != null
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(8, 0, 8, 10),
                    child: FolioAnswer(ask: _ask!),
                  )
                : _failed != null
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(8, 0, 8, 10),
                    child: FolioNotConnected(compact: true, message: _failed!.unavailable ? context.t.reports.folio.unavailable : context.t.reports.folio.failed),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

/// The small Practice set pill: outline → marigold-soft "Folio is on it" → waiting.
class _PracticeButton extends StatelessWidget {
  const _PracticeButton({required this.state, required this.onTap});

  final MascotState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.watchlist;
    final busy = state == MascotState.working;
    final waiting = state == MascotState.waiting;
    return TkPressable(
      onTap: busy ? null : onTap,
      semanticLabel: l.makePractice,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, const Duration(milliseconds: 200)),
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: busy || waiting ? tk.folioSoft : (s.hovered ? tk.paperSunk : tk.paperRaised),
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          border: Border.all(color: busy || waiting ? tk.ruleStrong.clear : tk.ruleStrong, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (busy) SizedBox(width: 13, height: 13, child: CircularProgressIndicator(strokeWidth: 2, color: tk.folioInk)) else const TkSparkDisc(size: 18),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                busy ? l.working : l.practice,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: busy || waiting ? tk.folioInk : tk.ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
