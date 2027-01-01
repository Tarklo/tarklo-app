import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../landing_content.dart';
import 'landing_kit.dart';

/// For students: a calm question screen beside the pitch. Tapping an answer marks it
/// (mint for right, a quiet sunk ground for wrong, never red) and Doodle's scripted hint
/// opens under it, starting from what went right.
class StudentsSection extends StatelessWidget {
  const StudentsSection({super.key, required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final demo = const LandingReveal(child: StudentQuestionDemo());
    final pitch = LandingReveal(index: 1, child: _Pitch(width: width));
    if (width < 900) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [pitch, const SizedBox(height: 32), demo]);
    }
    return Row(
      children: [
        Expanded(child: demo),
        const SizedBox(width: 56),
        Expanded(child: pitch),
      ],
    );
  }
}

class _Pitch extends StatelessWidget {
  const _Pitch({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TkOverline(context.t.landing.students.overline, color: tk.cobalt),
        const SizedBox(height: 14),
        Semantics(
          header: true,
          child: Text(
            context.t.landing.students.title,
            style: TkType.display(fontSize: LandingSectionHead.titleSize(width), color: tk.ink).copyWith(height: 1.04),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          context.t.landing.students.lede,
          style: TkType.sans(fontSize: width < 600 ? 17 : 19, color: tk.inkMuted).copyWith(height: 30 / 19),
        ),
        const SizedBox(height: 24),
        for (final (i, point) in context.t.landing.students.points.indexed) ...[
          if (i > 0) const SizedBox(height: 12),
          Row(
            children: [
              Icon(LucideIcons.check, size: 20, color: tk.mintInk),
              const SizedBox(width: 12),
              Expanded(
                child: Text(point, style: TkType.sans(fontSize: 17, color: tk.ink)),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// The calm question card with Doodle's hint. Public for tests.
class StudentQuestionDemo extends StatefulWidget {
  const StudentQuestionDemo({super.key});

  @override
  State<StudentQuestionDemo> createState() => _StudentQuestionDemoState();
}

class _StudentQuestionDemoState extends State<StudentQuestionDemo> {
  StudentOption? _picked;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final picked = _picked;
    final body = TkType.sans(fontSize: 19, color: tk.ink).copyWith(height: 30 / 19);
    return Container(
      padding: const EdgeInsets.all(36),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: tk.rule),
        boxShadow: TkShadow.float(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 12,
            runSpacing: 6,
            children: [
              Text(studentQuestionPlace, style: TkType.sans(fontSize: 14, color: tk.inkMuted)),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(LucideIcons.clock, size: 16, color: tk.mintInk),
                  const SizedBox(width: 6),
                  Text(
                    studentQuestionTime,
                    style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.mintInk),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text.rich(
            TextSpan(
              style: body,
              children: [
                for (final (text, isVar) in studentQuestion) isVar ? WidgetSpan(alignment: PlaceholderAlignment.middle, child: VarChip(text, fontSize: 17)) : TextSpan(text: text),
              ],
            ),
          ),
          const SizedBox(height: 20),
          for (final (i, o) in studentOptions.indexed) ...[
            if (i > 0) const SizedBox(height: 10),
            _Option(option: o, state: picked == o ? (o.correct ? _Mark.right : _Mark.wrong) : _Mark.none, onTap: () => setState(() => _picked = o)),
          ],
          _DoodleHint(picked: picked),
        ],
      ),
    );
  }
}

enum _Mark { none, right, wrong }

class _Option extends StatelessWidget {
  const _Option({required this.option, required this.state, required this.onTap});

  final StudentOption option;
  final _Mark state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Semantics(
      selected: state != _Mark.none,
      child: TkPressable(
        onTap: onTap,
        semanticLabel: '${option.key}, ${option.answer}',
        pressScale: .99,
        focusRadius: 14,
        builder: (context, s) {
          final (Color border, Color ground, Color keyGround, Color keyInk) = switch (state) {
            _Mark.right => (tk.mintInk, tk.mintSoft, tk.mintInk, tk.paperRaised),
            _Mark.wrong => (tk.ruleStrong, tk.paperSunk, tk.paperRaised, tk.ink),
            _Mark.none => (s.hovered ? tk.cobalt : tk.ruleStrong, tk.paperRaised, tk.paperSunk, tk.ink),
          };
          final d = TkMotion.of(context, TkMotion.hover);
          return AnimatedContainer(
            duration: d,
            curve: TkMotion.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: ground,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: border, width: 1.5),
            ),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: d,
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: keyGround, borderRadius: BorderRadius.circular(8)),
                  child: Text(
                    option.key,
                    style: TkType.mono(fontSize: 14, fontWeight: FontWeight.w600, color: keyInk),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(option.answer, style: TkType.sans(fontSize: 16, color: tk.ink)),
                ),
                if (state == _Mark.right) Icon(LucideIcons.check, size: 18, color: tk.mintInk),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Doodle's hint on marigold-soft. It opens (height, then fade) on the first tap; later taps
/// change the words with the "changing text" motion and swap Doodle's mood.
class _DoodleHint extends StatelessWidget {
  const _DoodleHint({required this.picked});

  final StudentOption? picked;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final p = picked;
    final open = p != null;
    final reply = p == null ? '' : doodleReplyFor(p);
    final mood = p?.correct == true ? DoodleMood.proud : DoodleMood.thinking;
    return AnimatedSize(
      duration: TkMotion.of(context, const Duration(milliseconds: 320)),
      curve: TkMotion.easeOut,
      alignment: Alignment.topCenter,
      child: !open
          ? const SizedBox(width: double.infinity)
          : TweenAnimationBuilder<double>(
              tween: Tween(begin: TkMotion.reduced(context) ? 1 : 0, end: 1),
              duration: TkMotion.of(context, const Duration(milliseconds: 240)),
              curve: TkMotion.easeOut,
              builder: (context, v, child) => Opacity(opacity: v, child: child),
              child: Semantics(
                liveRegion: true,
                child: Container(
                  margin: const EdgeInsets.only(top: 16),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: tk.marigoldSoft, borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AnimatedSwitcher(
                        duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                        child: LandingMascot.doodle(mood, key: ValueKey(mood), size: 40),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Doodle', // i18n-ignore
                              style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.marigoldInk),
                            ),
                            AnimatedSwitcher(
                              duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                              reverseDuration: TkMotion.of(context, const Duration(milliseconds: 110)),
                              layoutBuilder: (current, previous) => Stack(alignment: Alignment.topLeft, children: [...previous, ?current]),
                              transitionBuilder: (child, animation) {
                                final incoming = child.key == ValueKey(reply);
                                return AnimatedBuilder(
                                  animation: animation,
                                  builder: (context, c) => Opacity(
                                    opacity: animation.value.clamp(0, 1),
                                    child: Transform.translate(offset: Offset(0, (incoming ? 3 : -3) * (1 - animation.value)), child: c),
                                  ),
                                  child: child,
                                );
                              },
                              child: Text(
                                reply,
                                key: ValueKey(reply),
                                style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 22 / 15),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
