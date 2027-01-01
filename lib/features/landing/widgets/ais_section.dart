import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../landing_content.dart';
import 'landing_kit.dart';
import 'scripted_chat.dart';

/// Folio and Doodle: a teacher / student switch with a sliding pill, then the chosen AI's
/// panel beside its scripted chat. Folio shows only on the teacher side, Doodle only on the
/// student side. Each chat plays once, when it is 40% in view.
class AisSection extends StatefulWidget {
  const AisSection({super.key, required this.width});

  /// The content width.
  final double width;

  @override
  State<AisSection> createState() => _AisSectionState();
}

class _AisSectionState extends State<AisSection> with TickerProviderStateMixin {
  // Out: 160ms ease-in, fading up 8px. In: 320ms ease-out, rising from 12px below.
  late final AnimationController _out = AnimationController(vsync: this, duration: const Duration(milliseconds: 160));
  late final AnimationController _in = AnimationController(vsync: this, duration: const Duration(milliseconds: 320), value: 1);
  final _folio = ChatPlayback(() => folioChat);
  final _doodle = ChatPlayback(() => doodleChat);
  Audience _selected = Audience.teacher;
  Audience _shown = Audience.teacher;

  Future<void> _select(Audience a) async {
    if (a == _selected) return;
    setState(() => _selected = a);
    if (TkMotion.reduced(context)) {
      setState(() => _shown = a);
      return;
    }
    if (_out.isAnimating) return; // the running swap picks up the latest choice
    await _out.forward(from: 0).orCancel.catchError((_) {});
    if (!mounted) return;
    setState(() => _shown = _selected);
    _out.value = 0;
    _in.forward(from: 0);
  }

  @override
  void dispose() {
    _out.dispose();
    _in.dispose();
    _folio.dispose();
    _doodle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.width;
    final teacher = _shown == Audience.teacher;
    final panel = _Panel(key: ValueKey(_shown), audience: _shown, playback: teacher ? _folio : _doodle, width: w);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LandingReveal(
          child: LandingSectionHead(overline: context.t.landing.ais.overline, title: context.t.landing.ais.title, lede: context.t.landing.ais.lede, width: w),
        ),
        const SizedBox(height: 48),
        LandingReveal(
          child: _AudienceSwitch(selected: _selected, onChanged: _select, narrow: w < 600),
        ),
        const SizedBox(height: 28),
        LandingReveal(
          child: AnimatedBuilder(
            animation: Listenable.merge([_out, _in]),
            builder: (context, child) {
              final o = Curves.easeIn.transform(_out.value);
              final i = TkMotion.easeOut.transform(_in.value);
              return Opacity(
                opacity: ((1 - o) * i).clamp(0, 1),
                child: Transform.translate(offset: Offset(0, -8 * o + 12 * (1 - i)), child: child),
              );
            },
            child: panel,
          ),
        ),
      ],
    );
  }
}

/// I'm a teacher / I'm a student, on a sunk track with a raised pill that slides on the
/// spring (340ms). Both halves are the same width.
class _AudienceSwitch extends StatelessWidget {
  const _AudienceSwitch({required this.selected, required this.onChanged, required this.narrow});

  final Audience selected;
  final ValueChanged<Audience> onChanged;
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.landing.audience;
    Widget option(Audience a, IconData icon, String label) {
      final on = a == selected;
      return Semantics(
        selected: on,
        inMutuallyExclusiveGroup: true,
        child: TkPressable(
          onTap: () => onChanged(a),
          semanticLabel: label,
          builder: (context, s) {
            final fg = on || s.hovered ? tk.ink : tk.inkMuted;
            return Container(
              height: 46,
              padding: EdgeInsets.symmetric(horizontal: narrow ? 14 : 22),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 20, color: fg),
                  const SizedBox(width: 8),
                  Flexible(
                    child: AnimatedDefaultTextStyle(
                      duration: TkMotion.of(context, const Duration(milliseconds: 200)),
                      style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: fg),
                      child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: tk.paperSunk,
        borderRadius: BorderRadius.circular(TkSize.radiusPill),
        border: Border.all(color: tk.rule),
      ),
      child: IntrinsicWidth(
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedAlign(
                duration: TkMotion.of(context, const Duration(milliseconds: 340)),
                curve: TkMotion.spring,
                alignment: selected == Audience.teacher ? Alignment.centerLeft : Alignment.centerRight,
                child: FractionallySizedBox(
                  widthFactor: .5,
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: tk.paperRaised,
                      borderRadius: BorderRadius.circular(TkSize.radiusPill),
                      boxShadow: [BoxShadow(color: Tk.ink.withValues(alpha: .12), blurRadius: 6, offset: const Offset(0, 2))],
                    ),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(child: option(Audience.teacher, LucideIcons.penLine, l.teacher)),
                Expanded(child: option(Audience.student, LucideIcons.backpack, l.student)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The chosen AI's panel (its block and its chat), side by side on wide screens.
class _Panel extends StatelessWidget {
  const _Panel({super.key, required this.audience, required this.playback, required this.width});

  final Audience audience;
  final ChatPlayback playback;
  final double width;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final folio = audience == Audience.teacher;
    final wide = width >= 900;
    final block = _AiBlock(folio: folio, stacked: !wide, narrow: width < 600);
    final chat = LandingReveal(
      animate: false,
      threshold: .4,
      onReveal: () => playback.play(reduced: TkMotion.reduced(context)),
      child: ScriptedChat(
        playback: playback,
        avatar: folio ? const LandingMascot.folio(FolioMood.ready, size: 36) : const LandingMascot.doodle(DoodleMood.thinking, size: 36),
        name: folio ? 'Folio' : 'Doodle', // i18n-ignore
        subtitle: folio ? folioChatContext : doodleChatContext,
        aiBubble: folio ? tk.folioSoft : tk.marigoldSoft,
      ),
    );
    if (!wide) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [block, const SizedBox(height: 20), chat]);
    }
    // Both halves share the taller one's height. Unlike IntrinsicHeight + Row this lays the halves out
    // for real, so a longer language that wraps the list onto more lines can't spill out of the block.
    return LandingEqualHeightRow(gap: 20, flexes: const [1, 1], children: [block, chat]);
  }
}

/// Folio's solid marigold block, or Doodle's calm cobalt-soft one, with what each does and the
/// mascot hovering in the corner.
class _AiBlock extends StatelessWidget {
  const _AiBlock({required this.folio, required this.stacked, required this.narrow});

  final bool folio;

  /// Stacked above the chat: leave room under the list for the mascot.
  final bool stacked;
  final bool narrow;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final fg = folio ? tk.onFolio : tk.ink;
    final muted = folio ? tk.onFolioMuted : tk.inkMuted;
    final ais = context.t.landing.ais;
    final points = folio ? ais.folioPoints : ais.doodlePoints;
    final icons = folio ? folioPointIcons : doodlePointIcons;
    final mascotBox = folio ? 150.0 : 170.0;
    final mascotSize = narrow ? mascotBox * .7 : mascotBox;
    final mascot = folio
        ? Container(
            width: mascotSize,
            height: mascotSize,
            padding: EdgeInsets.all(mascotSize * 14 / 150),
            decoration: BoxDecoration(color: tk.folioSoft, shape: BoxShape.circle),
            child: LandingMascot.folio(FolioMood.ready, size: mascotSize * (1 - 28 / 150)),
          )
        : LandingMascot.doodle(DoodleMood.hello, size: mascotSize);
    final pad = narrow ? 28.0 : 44.0;
    return Container(
      constraints: const BoxConstraints(minHeight: 460),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: folio ? tk.folio : tk.marigoldSoft, borderRadius: BorderRadius.circular(28)),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(pad, pad, pad, stacked ? mascotSize + 32 : pad),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  folio ? 'Folio' : 'Doodle', // i18n-ignore
                  style: TkType.display(fontSize: narrow ? 36 : 44, color: fg).copyWith(height: 1.05),
                ),
                const SizedBox(height: 8),
                Text(
                  folio ? ais.folioTag : ais.doodleTag,
                  style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w500, color: muted),
                ),
                const SizedBox(height: 26),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 360),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final (i, text) in points.indexed) ...[
                        if (i > 0) const SizedBox(height: 14),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 22,
                              height: 22,
                              margin: const EdgeInsets.only(top: 2),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(color: tk.paperRaised, shape: BoxShape.circle),
                              child: Icon(icons[i], size: 14, color: tk.ink),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                text,
                                style: TkType.sans(fontSize: 17, color: fg).copyWith(height: 26 / 17),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 28,
            bottom: 20,
            child: ExcludeSemantics(
              child: LandingBob(period: const Duration(milliseconds: 3400), child: mascot),
            ),
          ),
        ],
      ),
    );
  }
}
