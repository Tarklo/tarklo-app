// "By chapter": weakest first. Tapping one asks Zuro about it (an AI-only entry point).

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import 'report_parts.dart';

/// Cobalt for a chapter at or above 60%, a lighter cobalt under it.
Color chapterBarColor(double? pct, TarkloColors tk) => (pct ?? 0) < 60 ? Color.lerp(tk.cobalt, tk.paperRaised, .55)! : tk.cobalt;

class ChapterCard extends StatelessWidget {
  const ChapterCard({super.key, required this.chapters, required this.focusBankId, required this.onTap});

  /// Lowest average first, as the server sends them.
  final List<ChapterAverage> chapters;
  final int? focusBankId;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final focus = chapters.where((c) => c.bankId == focusBankId).firstOrNull;
    return ReportSection(
      title: 'By chapter',
      sub: 'Average score. Click one to ask Zuro about it.',
      child: chapters.isEmpty
          ? const TkEmptyState(title: 'No chapters yet', body: 'Chapters fill in as answers are marked.', padding: EdgeInsets.symmetric(vertical: 24))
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
                                'Ask Zuro about ${focus.name}',
                                style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.ink),
                              ),
                              const SizedBox(height: 6),
                              const ZuroNotConnected(compact: true),
                            ],
                          ),
                        ),
                ),
                const SizedBox(height: 10),
                MutedLine('Paler bars are under 60%.', icon: LucideIcons.info),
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
    final pct = chapter.average;
    return Tooltip(
      message: '${chapter.name}: ${tkPct(pct)} over ${tkCount(chapter.answered, 'answer', 'answers')}',
      waitDuration: const Duration(milliseconds: 500),
      child: TkPressable(
        onTap: onTap,
        focusRadius: 10,
        pressScale: .99,
        semanticLabel: '${chapter.name}, ${tkPct(pct)}. Ask Zuro about it',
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
