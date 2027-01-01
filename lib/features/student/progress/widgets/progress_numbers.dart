// The four numbers: average (with its change against the student's own past), handed in on
// time, minutes with Doodle (not tracked until the Doodle service is live), and the streak.

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../progress_logic.dart';

class ProgressNumbers extends StatelessWidget {
  const ProgressNumbers({super.key, required this.progress, this.subject});

  final StudentProgress progress;

  /// The filtered subject, or null for all subjects.
  final String? subject;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final p = progress;
    final change = p.averageChange;
    final changeText = averageChangeLabel(change);
    final up = change != null && change.round() > 0;
    final down = change != null && change.round() < 0;
    final f = context.t.student.progress.numbers;
    final tiles = [
      _Tile(
        value: Text(tkPct(p.average)),
        label: subject == null ? f.average : f.subjectAverage(subject: subject!),
        note: changeText,
        noteIcon: up ? LucideIcons.trendingUp : (down ? LucideIcons.trendingDown : null),
        // Up is a tick in mint; down stays quiet ink (calm side: no red).
        noteColor: up ? tk.mintInk : tk.inkMuted,
      ),
      _Tile(value: Text(onTimeValue(p.onTime)), label: f.onTime, note: onTimeNote(p.onTime)),
      _Tile(
        value: Text(
          f.notTracked,
          style: TkType.sans(fontSize: 17, fontWeight: FontWeight.w500, color: tk.inkMuted),
        ),
        label: subject == null ? f.withDoodle : f.withDoodleOn(subject: subject!),
        note: f.connectedNote,
        leading: TkSpark(size: 14, color: tk.marigoldInk),
      ),
      _Tile(value: Text(daysLabel(p.streak.current)), label: f.inARow, note: streakNote(p.streak)),
    ];
    return LayoutBuilder(
      builder: (context, c) {
        final cols = c.maxWidth >= 860 ? 4 : 2;
        final w = (c.maxWidth - 12 * (cols - 1)) / cols;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (var i = 0; i < tiles.length; i++)
              SizedBox(
                width: w,
                child: TkEntrance(index: i, child: tiles[i]),
              ),
          ],
        );
      },
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.value, required this.label, this.note, this.noteIcon, this.noteColor, this.leading});

  final Widget value;
  final String label;
  final String? note;
  final IconData? noteIcon;
  final Color? noteColor;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      constraints: const BoxConstraints(minHeight: 112),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(TkSize.radiusLg),
        border: Border.all(color: tk.rule),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 34,
            child: Align(
              alignment: Alignment.centerLeft,
              child: DefaultTextStyle.merge(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.mono(fontSize: 26, fontWeight: FontWeight.w600, color: tk.ink),
                child: value,
              ),
            ),
          ),
          Row(
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 5)],
              Flexible(
                child: Text(label, style: TkType.sans(fontSize: 13.5, color: tk.inkMuted)),
              ),
            ],
          ),
          if (note != null) ...[
            const SizedBox(height: 4),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (noteIcon != null) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: 1),
                    child: Icon(noteIcon, size: 14, color: noteColor ?? tk.inkMuted),
                  ),
                  const SizedBox(width: 4),
                ],
                Flexible(
                  child: Text(
                    note!,
                    style: TkType.sans(fontSize: 12.5, fontWeight: FontWeight.w600, color: noteColor ?? tk.inkMuted),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
