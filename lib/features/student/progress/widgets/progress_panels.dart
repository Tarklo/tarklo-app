// Chapters (weakest first, with Practise with Pilo on the weak ones), where marks are lost,
// and the last 8 weeks of activity as a contribution-style grid.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/ui/ui.dart';

import '../progress_logic.dart';
import 'progress_parts.dart';

// ---- Chapters ----

class ChaptersPanel extends StatefulWidget {
  const ChaptersPanel({super.key, required this.chapters, required this.classes, this.showSubject = true});

  /// Weakest first (the server's order).
  final List<ProgressChapter> chapters;
  final List<ClassRef> classes;
  final bool showSubject;

  @override
  State<ChaptersPanel> createState() => _ChaptersPanelState();
}

class _ChaptersPanelState extends State<ChaptersPanel> {
  /// Chapters where the student asked Pilo for practice (shows the not-connected line).
  final Set<int> _asked = {};

  String _subject(ProgressChapter c) {
    if (c.subject.trim().isNotEmpty) return c.subject.trim();
    return widget.classes.where((k) => k.id == c.classId).firstOrNull?.name ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return ProgressBox(
      title: 'Chapters',
      trailing: const Text('Weakest first'),
      child: widget.chapters.isEmpty
          ? _Quiet(icon: LucideIcons.library, text: 'Chapters show here once some of your work is marked.')
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < widget.chapters.length; i++) ...[
                  if (i > 0) Divider(height: 1, thickness: 1, color: tk.rule),
                  _chapter(context, widget.chapters[i], first: i == 0),
                ],
              ],
            ),
    );
  }

  Widget _chapter(BuildContext context, ProgressChapter c, {required bool first}) {
    final tk = context.tk;
    final weak = isWeakChapter(c.percent);
    final subject = widget.showSubject ? _subject(c) : '';
    final asked = _asked.contains(c.bankId);
    return Padding(
      padding: EdgeInsets.only(top: first ? 0 : 10, bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: c.name),
                      if (subject.isNotEmpty)
                        TextSpan(
                          text: ' · $subject',
                          style: TkType.sans(fontSize: 13, color: tk.inkMuted),
                        ),
                    ],
                  ),
                  style: TkType.sans(fontSize: 14.5, color: tk.ink),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                tkPct(c.percent),
                style: TkType.mono(fontSize: 13.5, fontWeight: FontWeight.w600, color: tk.ink),
              ),
            ],
          ),
          const SizedBox(height: 6),
          // Bars draw in once; weak chapters take the teacher's coral pen as a fill.
          TkMeter(value: (c.percent ?? 0) / 100, height: 8, color: weak ? tk.coral : tk.cobalt),
          if (weak) ...[
            const SizedBox(height: 6),
            ProgressLink(
              label: 'Practise with Pilo',
              leading: TkSpark(size: 13, color: tk.marigoldInk),
              onTap: () => setState(() => _asked.contains(c.bankId) ? _asked.remove(c.bankId) : _asked.add(c.bankId)),
            ),
            _Reveal(
              open: asked,
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const PiloMascot(state: MascotState.waiting, size: 34, disc: true),
                    const SizedBox(width: 8),
                    Expanded(
                      child: PiloNotConnected(
                        compact: true,
                        message: "Pilo isn't connected yet, so it can't make a practice set on ${c.name}. Your teacher can still help: ask them from Doubts.",
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Height opens from 0, then the content fades in (a field appearing).
class _Reveal extends StatelessWidget {
  const _Reveal({required this.open, required this.child});

  final bool open;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final body = open ? child : const SizedBox(width: double.infinity);
    if (TkMotion.reduced(context)) return body;
    return AnimatedSize(
      duration: TkMotion.field,
      curve: TkMotion.easeOut,
      alignment: Alignment.topLeft,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: KeyedSubtree(key: ValueKey(open), child: body),
      ),
    );
  }
}

// ---- Where I lose marks ----

class LostMarksPanel extends StatelessWidget {
  const LostMarksPanel({super.key, required this.lost, required this.missed});

  final List<LostMarks> lost;
  final List<MissedPoint> missed;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final shares = lostShares(lost);
    return ProgressBox(
      title: 'Where I lose marks',
      child: shares.isEmpty && missed.isEmpty
          ? _Quiet(icon: LucideIcons.check, iconColor: tk.mintInk, text: 'Nothing lost so far in your marked work.')
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final s in shares)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 9),
                    child: Semantics(
                      label: '${TkQuestionTypes.label(s.type.wire)}: ${s.share}% of the marks you lost, ${tkMarks(s.lost)} of ${tkMarks(s.possible)}',
                      excludeSemantics: true,
                      child: Row(
                        children: [
                          Icon(TkQuestionTypes.icon(s.type.wire), size: 15, color: tk.inkMuted),
                          const SizedBox(width: 6),
                          SizedBox(
                            width: 104,
                            child: Text(
                              TkQuestionTypes.label(s.type.wire),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TkType.sans(fontSize: 13.5, color: tk.ink),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Tooltip(
                              message: 'Lost ${tkMarks(s.lost)} of ${tkMarks(s.possible)} marks',
                              child: TkMeter(value: s.share / 100, height: 10, color: tk.coral),
                            ),
                          ),
                          SizedBox(
                            width: 44,
                            child: Text(
                              '${s.share}%',
                              textAlign: TextAlign.right,
                              style: TkType.mono(fontSize: 12.5, color: tk.inkMuted),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (missed.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  const TkOverline('Points you miss most'),
                  const SizedBox(height: 6),
                  for (final m in missed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(m.text, style: TkType.sans(fontSize: 13.5, color: tk.ink)),
                          ),
                          const SizedBox(width: 8),
                          Text(timesLabel(m.count), style: TkType.mono(fontSize: 12.5, color: tk.inkMuted)),
                        ],
                      ),
                    ),
                ],
                const SizedBox(height: 4),
                Text('From your teachers’ marking points this term.', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
              ],
            ),
    );
  }
}

// ---- Last 8 weeks ----

class ActivityPanel extends StatelessWidget {
  const ActivityPanel({super.key, required this.activity, this.today});

  final List<ActivityDay> activity;
  final DateTime? today;

  static Color levelColor(TarkloColors tk, int level) => switch (level) {
    0 => tk.paperSunk,
    1 => Color.lerp(tk.paperRaised, tk.cobalt, .25)!,
    2 => Color.lerp(tk.paperRaised, tk.cobalt, .55)!,
    _ => tk.cobalt,
  };

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final weeks = activityWeeks(activity, today ?? DateTime.now());
    final total = activity.fold<int>(0, (a, d) => a + d.count);
    final days = activity.where((d) => d.count > 0).length;
    return ProgressBox(
      title: 'Last 8 weeks',
      trailing: const Text('Homework and answers'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            label: days == 0 ? 'No activity in the last 8 weeks.' : 'Active on $days of the last 56 days, $total things done.',
            excludeSemantics: true,
            child: LayoutBuilder(
              builder: (context, c) {
                const labelW = 18.0, gap = 4.0;
                final cell = ((c.maxWidth - labelW - gap * 8) / 8).clamp(10.0, 40.0);
                final h = (cell * .62).clamp(12.0, 20.0);
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: labelW,
                      child: Column(
                        children: [
                          for (final d in const ['M', '', 'W', '', 'F', '', ''])
                            SizedBox(
                              height: h + gap,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(d, style: TkType.mono(fontSize: 10, color: tk.inkMuted)),
                              ),
                            ),
                        ],
                      ),
                    ),
                    for (var w = 0; w < weeks.length; w++) ...[
                      const SizedBox(width: gap),
                      SizedBox(
                        width: cell,
                        child: Column(
                          children: [
                            for (final day in weeks[w])
                              Padding(
                                padding: const EdgeInsets.only(bottom: gap),
                                child: day == null
                                    ? SizedBox(height: h)
                                    : Tooltip(
                                        message: day.inRange ? activityTip(day) : tkDate(day.date),
                                        waitDuration: const Duration(milliseconds: 250),
                                        child: _Cell(height: h, color: day.inRange ? levelColor(tk, day.level) : Colors.transparent, outline: !day.inRange, delay: w * 40),
                                      ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Text('Less', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
              for (var l = 0; l < 4; l++) ...[
                const SizedBox(width: 4),
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(color: levelColor(tk, l), borderRadius: BorderRadius.circular(3)),
                ),
              ],
              const SizedBox(width: 4),
              Text('More', style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
            ],
          ),
        ],
      ),
    );
  }
}

/// One day: fades in column by column on first show.
class _Cell extends StatelessWidget {
  const _Cell({required this.height, required this.color, required this.outline, required this.delay});

  final double height;
  final Color color;
  final bool outline;
  final int delay;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final box = Container(
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
        border: outline ? Border.all(color: tk.rule) : null,
      ),
    );
    if (TkMotion.reduced(context)) return box;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 360 + delay),
      curve: Interval(delay / (360 + delay), 1, curve: TkMotion.easeOut),
      builder: (context, v, child) => Opacity(opacity: v, child: child),
      child: box,
    );
  }
}

/// A quiet one-line empty state inside a panel.
class _Quiet extends StatelessWidget {
  const _Quiet({required this.icon, required this.text, this.iconColor});

  final IconData icon;
  final String text;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Column(
        children: [
          Icon(icon, size: 24, color: iconColor ?? tk.inkMuted),
          const SizedBox(height: 8),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TkType.sans(fontSize: 14, color: tk.inkMuted),
          ),
        ],
      ),
    );
  }
}
