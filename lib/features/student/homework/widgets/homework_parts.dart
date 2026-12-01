import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../api/api.dart';
import '../../../../i18n/app_locale.dart';
import '../../../../ui/ui.dart';
import '../state/homework_logic.dart';
import '../state/homework_text.dart';

/// A class's pen: stable per class id (the same rule as Today), so a class wears one colour everywhere.
TkTone classTone(int classId) => const [TkTone.cobalt, TkTone.mint, TkTone.coral][classId % 3];

/// The pen's solid colour, for the week strip's dots.
Color classDot(TarkloColors tk, int classId) => classTone(classId).fill(tk).$1;

/// The subject when there is one ("Physics"), else the class name.
String classLabel(String subject, String name) => subject.trim().isNotEmpty ? subject.trim() : name;

/// An icon for a subject; a book for anything not listed.
IconData subjectIcon(String subject) {
  final s = subject.toLowerCase();
  bool has(List<String> words) => words.any(s.contains);
  if (has(['physics'])) return LucideIcons.zap;
  if (has(['math', 'algebra', 'geometry'])) return LucideIcons.sigma;
  if (has(['chem'])) return LucideIcons.flaskConical;
  if (has(['bio', 'science'])) return LucideIcons.leaf;
  if (has(['history', 'civics', 'social'])) return LucideIcons.landmark;
  if (has(['geo'])) return LucideIcons.globe;
  if (has(['computer', 'coding'])) return LucideIcons.code;
  if (has(['english', 'hindi', 'tamil', 'language', 'sanskrit', 'french'])) return LucideIcons.bookOpenText;
  if (has(['music'])) return LucideIcons.music;
  if (has(['art'])) return LucideIcons.palette;
  return LucideIcons.bookOpen;
}

/// The class's subject icon on its soft pen tint.
class SubjectBadge extends StatelessWidget {
  const SubjectBadge({super.key, required this.item, this.size = 40});

  final StudentAssignment item;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final tone = classTone(item.classId);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: tone.soft(tk), borderRadius: BorderRadius.circular(size * .3)),
      child: Icon(subjectIcon(classLabel(item.classSubject, item.className)), size: 18, color: tone.ink(tk)),
    );
  }
}

/// Where a piece stands, as a calm pill: progress in cobalt, marks in mint, everything else neutral.
class HomeworkStatusPill extends StatelessWidget {
  const HomeworkStatusPill({super.key, required this.item});

  final StudentAssignment item;

  @override
  Widget build(BuildContext context) {
    final l = context.t.student.homework.status;
    return switch (item.status) {
      StudentAssignmentStatus.inProgress => TkPill(
        label: l.started(done: item.answered, total: item.questionCount),
        tone: TkTone.cobalt,
      ),
      StudentAssignmentStatus.todo => TkPill(label: l.notStarted),
      StudentAssignmentStatus.marked => TkPill(label: item.score == null ? l.marked : '${tkMarks(item.score!)} / ${item.points}', icon: LucideIcons.check, tone: TkTone.mint),
      StudentAssignmentStatus.handedIn || StudentAssignmentStatus.late => TkPill(label: l.waiting, icon: LucideIcons.clock),
      StudentAssignmentStatus.missing => TkPill(label: l.missed, icon: LucideIcons.calendarX2),
    };
  }
}

/// "Thu, 3 Dec · 17:00", or "No due date".
String dueWhen(DateTime? due) {
  if (due == null) return t.student.homework.row.noDueDate;
  final d = due.toLocal();
  return '${tkDate(d)} · ${tkTime(d)}';
}

/// "Physics · Worksheet · 10 questions · about 15 min".
String rowMeta(StudentAssignment a) =>
    [classLabel(a.classSubject, a.className), kindText(a.kind), questionsText(a.questionCount), if (tabOf(a) != HomeworkTab.done) aboutText(a.estimatedMinutes)].join(' · ');

/// The status tabs: underlined labels with a muted mono count; the underline slides to the new tab.
class HomeworkTabs extends StatefulWidget {
  const HomeworkTabs({super.key, required this.selected, required this.counts, required this.onChanged});

  final HomeworkTab selected;
  final Map<HomeworkTab, int> counts;
  final ValueChanged<HomeworkTab> onChanged;

  @override
  State<HomeworkTabs> createState() => _HomeworkTabsState();
}

class _HomeworkTabsState extends State<HomeworkTabs> {
  final _rowKey = GlobalKey();
  final _keys = {for (final t in HomeworkTab.values) t: GlobalKey()};
  Rect? _line;

  static const _icons = {HomeworkTab.todo: LucideIcons.listTodo, HomeworkTab.done: LucideIcons.checkCheck, HomeworkTab.missed: LucideIcons.calendarX2};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  @override
  void didUpdateWidget(covariant HomeworkTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  void _measure() {
    if (!mounted) return;
    final row = _rowKey.currentContext?.findRenderObject() as RenderBox?;
    final tab = _keys[widget.selected]?.currentContext?.findRenderObject() as RenderBox?;
    if (row == null || tab == null || !row.hasSize || !tab.hasSize) return;
    final rect = tab.localToGlobal(Offset.zero, ancestor: row) & tab.size;
    if (rect != _line) setState(() => _line = rect);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return NotificationListener<SizeChangedLayoutNotification>(
      onNotification: (_) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
        return false;
      },
      child: SizeChangedLayoutNotifier(
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: tk.rule)),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Stack(
              key: _rowKey,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final t in HomeworkTab.values)
                      KeyedSubtree(
                        key: _keys[t],
                        child: _TabLabel(icon: _icons[t]!, label: t.label, count: widget.counts[t] ?? 0, selected: t == widget.selected, onTap: () => widget.onChanged(t)),
                      ),
                  ],
                ),
                if (_line != null)
                  AnimatedPositioned(
                    duration: TkMotion.of(context, TkMotion.slide),
                    curve: TkMotion.spring,
                    left: _line!.left + 8,
                    width: _line!.width - 16,
                    bottom: 0,
                    height: 2,
                    child: ColoredBox(color: tk.ink),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TabLabel extends StatelessWidget {
  const _TabLabel({required this.icon, required this.label, required this.count, required this.selected, required this.onTap});

  final IconData icon;
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      selected: selected,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: '$label, $count',
        focusRadius: TkSize.radiusSm,
        builder: (context, s) {
          final fg = selected || s.hovered ? tk.ink : tk.inkMuted;
          return Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 16, color: fg),
                const SizedBox(width: 6),
                AnimatedDefaultTextStyle(
                  duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                  style: TkType.sans(fontSize: 15, fontWeight: selected ? FontWeight.w600 : FontWeight.w500, color: fg),
                  child: Text(label),
                ),
                const SizedBox(width: 6),
                Text('$count', style: TkType.mono(fontSize: 12, color: tk.inkMuted)),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// All classes, then one segment per class. The selected pill slides (TkTabs).
class ClassFilter extends StatelessWidget {
  const ClassFilter({super.key, required this.classes, required this.selected, required this.onChanged});

  final List<HomeworkClass> classes;
  final int? selected;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: TkTabs<int?>(
        tabs: [
          TkTab(value: null, label: context.t.student.homework.tabs.allClasses),
          for (final c in classes) TkTab(value: c.id, label: c.label),
        ],
        selected: selected,
        onChanged: onChanged,
      ),
    );
  }
}
