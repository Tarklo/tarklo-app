import 'package:material_ui/material_ui.dart';

import '../../../api/api.dart';
import '../../../ui/ui.dart';
import '../state/paper_logic.dart';

/// The live A4 preview: Set A / Set B, the Answer key switch, and the paper-white sheet.
class PaperPreview extends StatelessWidget {
  const PaperPreview({
    super.key,
    required this.paper,
    required this.showKey,
    required this.setB,
    required this.fresh,
    required this.onToggleKey,
    required this.onSet,
    this.height = 620,
  });

  final PaperDetail paper;
  final bool showKey;
  final bool setB;
  final Set<QuestionRef> fresh;
  final VoidCallback onToggleKey;
  final ValueChanged<bool> onSet;
  final double height;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            AnimatedSwitcher(
              duration: TkMotion.of(context, const Duration(milliseconds: 380)),
              switchInCurve: TkMotion.spring,
              transitionBuilder: (child, a) => ScaleTransition(
                scale: Tween(begin: .6, end: 1.0).animate(a),
                child: FadeTransition(opacity: a, child: child),
              ),
              child: paper.hasSetB
                  ? TkTabs<bool>(
                      key: const ValueKey('sets'),
                      dense: true,
                      selected: setB,
                      onChanged: onSet,
                      tabs: const [
                        TkTab(value: false, label: 'Set A'),
                        TkTab(value: true, label: 'Set B'),
                      ],
                    )
                  : Padding(
                      key: const ValueKey('label'),
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text('Preview', style: TkType.sans(fontSize: 13, color: tk.inkMuted)),
                    ),
            ),
            const Spacer(),
            Semantics(
              toggled: showKey,
              child: TkPressable(
                onTap: onToggleKey,
                semanticLabel: 'Answer key',
                focusRadius: TkSize.radiusSm,
                builder: (context, s) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.scale(scale: .8, child: TkSwitch(value: showKey)),
                      const SizedBox(width: 4),
                      Text('Answer key', style: TkType.sans(fontSize: 13, color: showKey || s.hovered ? tk.ink : tk.inkMuted)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          height: height,
          decoration: BoxDecoration(color: tk.paperSunk, borderRadius: BorderRadius.circular(16)),
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: _FadeSwap(
              swapKey: '$showKey-$setB',
              child: PaperSheet(paper: paper, showKey: showKey, setB: setB, fresh: fresh),
            ),
          ),
        ),
      ],
    );
  }
}

/// Dims the sheet to 25% for a moment when the set or the key changes, then shows the new one.
class _FadeSwap extends StatefulWidget {
  const _FadeSwap({required this.swapKey, required this.child});

  final Object swapKey;
  final Widget child;

  @override
  State<_FadeSwap> createState() => _FadeSwapState();
}

class _FadeSwapState extends State<_FadeSwap> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 140), value: 1);
  late Widget _shown = widget.child;

  @override
  void didUpdateWidget(covariant _FadeSwap old) {
    super.didUpdateWidget(old);
    if (old.swapKey == widget.swapKey || TkMotion.reduced(context)) {
      _shown = widget.child;
      return;
    }
    _c.animateTo(.25, curve: Curves.easeIn).then((_) {
      if (!mounted) return;
      setState(() => _shown = widget.child);
      _c.animateTo(1, duration: const Duration(milliseconds: 160), curve: TkMotion.easeOut);
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(opacity: _c, child: _shown);
}

/// The printed page. It stays paper-white with ink text in both themes, as it will print.
class PaperSheet extends StatelessWidget {
  const PaperSheet({super.key, required this.paper, required this.showKey, required this.setB, this.fresh = const {}});

  final PaperDetail paper;
  final bool showKey;
  final bool setB;
  final Set<QuestionRef> fresh;

  /// The sheet always uses the Day pens: it is a piece of paper, not a screen.
  static const _pen = TarkloColors.day;

  @override
  Widget build(BuildContext context) {
    final base = TkType.sans(fontSize: 11, color: _pen.ink).copyWith(height: 16 / 11);
    final muted = base.copyWith(color: _pen.inkMuted);
    final line = _pen.ruleStrong.withValues(alpha: .5);
    final printedSet = paper.hasSetB ? (setB ? 'B' : 'A') : null;
    final maxMarks = paper.totalMarks > 0 ? paper.totalMarks : paper.targetMarks;
    final subtitle = [if (paper.classLabel.isNotEmpty) 'Class ${paper.classLabel}', if (paper.subject.isNotEmpty) paper.subject].join(' · ');
    final sections = [
      for (final s in paper.sections)
        if (s.items.isNotEmpty) s,
    ];
    var n = 0;

    return Container(
      constraints: const BoxConstraints(minHeight: 500),
      padding: const EdgeInsets.fromLTRB(26, 26, 26, 34),
      decoration: BoxDecoration(color: _pen.paperRaised, borderRadius: BorderRadius.circular(4), boxShadow: TkShadow.float(context)),
      child: DefaultTextStyle(
        style: base,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.only(bottom: 10),
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: _pen.ink, width: 1.5)),
              ),
              child: Column(
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: paper.title,
                          style: base.copyWith(fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                        if (printedSet != null)
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Container(
                              margin: const EdgeInsets.only(left: 6),
                              padding: const EdgeInsets.symmetric(horizontal: 5),
                              decoration: BoxDecoration(
                                border: Border.all(color: _pen.ink),
                                borderRadius: BorderRadius.circular(3),
                              ),
                              child: Text(
                                'SET $printedSet',
                                style: TkType.mono(fontSize: 10, fontWeight: FontWeight.w600, color: _pen.ink),
                              ),
                            ),
                          ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (subtitle.isNotEmpty) Text(subtitle, textAlign: TextAlign.center),
                  const SizedBox(height: 6),
                  DefaultTextStyle.merge(
                    style: const TextStyle(fontSize: 10.5),
                    child: SizedBox(
                      width: double.infinity,
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        spacing: 12,
                        children: [Text('Time: ${durationLabel(paper.durationMinutes)}'), Text('Maximum marks: $maxMarks')],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            DefaultTextStyle.merge(
              style: const TextStyle(fontSize: 10.5),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('Name'),
                    const SizedBox(width: 6),
                    Expanded(flex: 5, child: Container(height: 1, color: line)),
                    const SizedBox(width: 16),
                    const Text('Roll no.'),
                    const SizedBox(width: 6),
                    Expanded(flex: 2, child: Container(height: 1, color: line)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            for (final (i, l) in instructionLines(paper.instructions).indexed) Text('${i + 1}. $l', style: muted.copyWith(fontSize: 10)),
            for (final s in sections) ...[
              Padding(
                padding: const EdgeInsets.only(top: 12, bottom: 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Text((s.note.isEmpty ? s.name : '${s.name} · ${s.note}').toUpperCase(), style: base.copyWith(fontWeight: FontWeight.w600, letterSpacing: .66)),
                    ),
                    Text('${sectionMarks(s)}', style: base.copyWith(fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              for (final q in s.items)
                KeyedSubtree(
                  key: ValueKey(q.ref),
                  child: fresh.contains(q.ref)
                      ? TkEntrance(
                          offset: 8,
                          child: _Question(number: ++n, q: q, showKey: showKey, setB: setB),
                        )
                      : _Question(number: ++n, q: q, showKey: showKey, setB: setB),
                ),
            ],
            if (sections.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Text('Questions you add appear here.', textAlign: TextAlign.center, style: muted),
              ),
          ],
        ),
      ),
    );
  }
}

class _Question extends StatelessWidget {
  const _Question({required this.number, required this.q, required this.showKey, required this.setB});

  final int number;
  final QuestionSummary q;
  final bool showKey, setB;

  static const _pen = TarkloColors.day;

  @override
  Widget build(BuildContext context) {
    final base = DefaultTextStyle.of(context).style;
    final key = base.copyWith(color: _pen.cobalt, fontWeight: FontWeight.w600);
    final opts = printedOptions(q, setB: setB);
    final objective = opts.options.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 20, child: Text('$number.')),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(q.text),
                if (q.type == QuestionType.msq) Text('Choose every correct option.', style: base.copyWith(fontSize: 9.5, color: _pen.inkMuted)),
                if (objective)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: LayoutBuilder(
                      builder: (context, c) {
                        final half = ((c.maxWidth - 10) / 2).floorToDouble();
                        return Wrap(
                          spacing: 10,
                          runSpacing: 1,
                          children: [
                            for (var i = 0; i < opts.options.length; i++)
                              SizedBox(
                                width: half,
                                child: AnimatedDefaultTextStyle(
                                  duration: TkMotion.of(context, const Duration(milliseconds: 160)),
                                  style: showKey && opts.isKey(i) ? key : base,
                                  child: Text('(${optionLetter(i)}) ${opts.options[i]}'),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                if (showKey && !objective) Text('Answer: ${answerText(q, setB: setB)}', style: key),
              ],
            ),
          ),
          const SizedBox(width: 4),
          SizedBox(
            width: 22,
            child: Text(
              '[${q.points}]',
              textAlign: TextAlign.right,
              style: base.copyWith(color: _pen.inkMuted),
            ),
          ),
        ],
      ),
    );
  }
}
