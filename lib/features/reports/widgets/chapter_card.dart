// "By chapter": weakest first. Tapping one asks Zuro for a short read on it.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/report_zuro.dart';
import 'report_parts.dart';

/// Cobalt for a chapter at or above 60%, a lighter cobalt under it.
Color chapterBarColor(double? pct, TarkloColors tk) => (pct ?? 0) < 60 ? Color.lerp(tk.cobalt, tk.paperRaised, .55)! : tk.cobalt;

class ChapterCard extends StatelessWidget {
  const ChapterCard({super.key, required this.chapters, required this.focusBankId, required this.onTap, this.scopeName = '', this.weeks = 4});

  /// Lowest average first, as the server sends them.
  final List<ChapterAverage> chapters;
  final int? focusBankId;
  final ValueChanged<int> onTap;

  /// The classes in view ("9 C", or "all your classes"), for Zuro's read.
  final String scopeName;
  final int weeks;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.chapters;
    final focus = chapters.where((c) => c.bankId == focusBankId).firstOrNull;
    return ReportSection(
      title: l.title,
      sub: l.sub,
      child: chapters.isEmpty
          ? TkEmptyState(title: l.emptyTitle, body: l.emptyBody, padding: const EdgeInsets.symmetric(vertical: 24))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final c in chapters)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: _ChapterRow(chapter: c, selected: c.bankId == focusBankId, onTap: () => onTap(c.bankId)),
                  ),
                AnimatedSize(
                  duration: TkMotion.of(context, TkMotion.field),
                  curve: TkMotion.easeOut,
                  alignment: Alignment.topCenter,
                  child: focus == null
                      ? const SizedBox(width: double.infinity)
                      : Padding(
                          key: ValueKey(focus.bankId),
                          padding: const EdgeInsets.only(top: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l.ask(name: focus.name),
                                style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.ink),
                              ),
                              const SizedBox(height: 6),
                              _ChapterRead(chapter: focus, scopeName: scopeName, weeks: weeks),
                            ],
                          ),
                        ),
                ),
                const SizedBox(height: 10),
                MutedLine(l.paler, icon: LucideIcons.info),
              ],
            ),
    );
  }
}

class _ChapterRow extends StatelessWidget {
  const _ChapterRow({required this.chapter, required this.selected, required this.onTap});

  final ChapterAverage chapter;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.chapters;
    final pct = chapter.average;
    return Tooltip(
      message: l.tip(name: chapter.name, pct: tkPct(pct), n: chapter.answered),
      waitDuration: const Duration(milliseconds: 500),
      child: TkPressable(
        onTap: onTap,
        focusRadius: 10,
        pressScale: .99,
        semanticLabel: l.rowLabel(name: chapter.name, pct: tkPct(pct)),
        builder: (context, s) => AnimatedContainer(
          duration: TkMotion.of(context, TkMotion.hover),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(color: selected ? tk.cobaltSoft : (s.hovered ? tk.paperSunk : Colors.transparent), borderRadius: BorderRadius.circular(10)),
          child: Row(
            children: [
              SizedBox(
                width: 130,
                child: Text(
                  chapter.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TkType.sans(fontSize: 14, color: tk.ink),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TkMeter(value: (pct ?? 0) / 100, height: 10, color: chapterBarColor(pct, tk)),
              ),
              SizedBox(
                width: 48,
                child: Text(
                  tkPct(pct),
                  textAlign: TextAlign.right,
                  style: TkType.mono(fontSize: 13, color: tk.ink),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Zuro's short read on the chapter in focus.
class _ChapterRead extends StatefulWidget {
  const _ChapterRead({required this.chapter, required this.scopeName, required this.weeks});

  final ChapterAverage chapter;
  final String scopeName;
  final int weeks;

  @override
  State<_ChapterRead> createState() => _ChapterReadState();
}

class _ChapterReadState extends State<_ChapterRead> {
  ZuroRead? _read;
  ZuroFailure? _failed;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final c = widget.chapter;
    setState(() => (_read = ReportZuro.instance.cachedRead(ReportZuro.chapterKey(c.bankId, widget.scopeName, widget.weeks)), _failed = null));
    if (_read != null) return;
    try {
      final r = await ReportZuro.instance.chapterRead(c, scopeName: widget.scopeName, weeks: widget.weeks);
      if (mounted) setState(() => _read = r);
    } on ZuroFailure catch (e) {
      if (mounted) setState(() => _failed = e);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.reports.zuro;
    final read = _read;
    final failed = _failed;
    if (failed != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ZuroNotConnected(compact: true, message: failed.unavailable ? l.unavailable : l.failed),
          const SizedBox(height: 4),
          TkLink(label: l.retry, icon: LucideIcons.refreshCw, fontSize: 13, onPressed: _load),
        ],
      );
    }
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(TkSize.radiusSm)),
      child: read == null
          ? Row(
              children: [
                const ZuroMascot(state: MascotState.working, size: 26),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(l.asking, style: TkType.sans(fontSize: 13, color: tk.marigoldInk)),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  read.headline,
                  style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.marigoldInk).copyWith(height: 19 / 13),
                ),
                for (final point in read.points) ...[
                  const SizedBox(height: 3),
                  Text(
                    '· $point',
                    style: TkType.sans(fontSize: 13, color: tk.marigoldInk).copyWith(height: 19 / 13),
                  ), // i18n-ignore
                ],
                if (read.nextStep.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    l.nextStep(text: read.nextStep),
                    style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.marigoldInk).copyWith(height: 19 / 13),
                  ),
                ],
              ],
            ),
    );
  }
}
