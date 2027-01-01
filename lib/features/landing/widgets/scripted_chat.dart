import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../ui/ui.dart';
import '../landing_content.dart';
import 'landing_kit.dart';

/// Plays a scripted chat once, on the wireframe's schedule ([chatSchedule]). The panel that
/// owns it keeps it, so switching away and back doesn't replay the chat.
class ChatPlayback extends ChangeNotifier {
  /// [lines] is asked for each time they are drawn, so a language change shows in a chat already played.
  ChatPlayback(this._lines);

  final List<ChatLine> Function() _lines;
  List<ChatLine> get lines => _lines();
  final List<Timer> _timers = [];
  bool _played = false;
  bool _disposed = false;
  int _visible = 0;
  int? _typingAt;

  bool get played => _played;
  int get visible => _visible;
  int? get typingAt => _typingAt;

  void play({required bool reduced}) {
    if (_played) return;
    _played = true;
    for (final beat in chatSchedule(lines, reduced: reduced)) {
      _timers.add(
        Timer(Duration(milliseconds: beat.atMs), () {
          if (_disposed) return;
          _visible = beat.visible;
          _typingAt = beat.typingAt;
          notifyListeners();
        }),
      );
    }
  }

  @override
  void dispose() {
    _disposed = true;
    for (final t in _timers) {
      t.cancel();
    }
    super.dispose();
  }
}

/// A chat card: the AI's bar (mascot, name, context) and the scripted lines. Lines that
/// haven't arrived keep their space, so the card doesn't jump while it plays.
class ScriptedChat extends StatelessWidget {
  const ScriptedChat({super.key, required this.playback, required this.avatar, required this.name, required this.subtitle, required this.aiBubble});

  final ChatPlayback playback;
  final Widget avatar;
  final String name;
  final String subtitle;

  /// The AI's bubble ground: marigold-soft for Folio, cobalt-soft for Doodle.
  final Color aiBubble;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final lines = playback.lines;
    return Container(
      constraints: const BoxConstraints(minHeight: 460),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: tk.rule),
      ),
      child: ListenableBuilder(
        listenable: playback,
        builder: (context, _) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.only(bottom: 14),
              margin: const EdgeInsets.only(bottom: 6),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: tk.rule)),
              ),
              child: Row(
                children: [
                  avatar,
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: TkType.sans(fontSize: 15, fontWeight: FontWeight.w600, color: tk.ink),
                        ),
                        Text(subtitle, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            for (var i = 0; i < lines.length; i++)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: _Slot(line: lines[i], shown: i < playback.visible, typing: playback.typingAt == i, aiBubble: aiBubble),
              ),
          ],
        ),
      ),
    );
  }
}

class _Slot extends StatelessWidget {
  const _Slot({required this.line, required this.shown, required this.typing, required this.aiBubble});

  final ChatLine line;
  final bool shown;
  final bool typing;
  final Color aiBubble;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final me = !line.fromAi;
    final radius = me
        ? const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16), bottomLeft: Radius.circular(16), bottomRight: Radius.circular(4))
        : const BorderRadius.only(topLeft: Radius.circular(4), topRight: Radius.circular(16), bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16));
    final bubble = Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: me ? tk.paperSunk : aiBubble, borderRadius: radius),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            line.text,
            style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 23 / 15),
          ),
          if (line.chips.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(spacing: 6, runSpacing: 6, children: [for (final c in line.chips) VarChip(c, fontSize: 14)]),
          ],
        ],
      ),
    );
    final animated = AnimatedOpacity(
      opacity: shown ? 1 : 0,
      duration: TkMotion.of(context, const Duration(milliseconds: 300)),
      curve: TkMotion.easeOut,
      child: AnimatedContainer(
        duration: TkMotion.of(context, const Duration(milliseconds: 360)),
        curve: TkMotion.spring,
        transform: Matrix4.translationValues(0, shown ? 0 : 8, 0),
        child: bubble,
      ),
    );
    // A bubble takes at most 82% of the row, on the speaker's side.
    final side = Flexible(
      flex: 82,
      child: Align(
        alignment: me ? Alignment.centerRight : Alignment.centerLeft,
        child: ExcludeSemantics(excluding: !shown, child: animated),
      ),
    );
    return Stack(
      children: [
        Row(children: me ? [const Spacer(flex: 18), side] : [side, const Spacer(flex: 18)]),
        if (typing) const Positioned(left: 0, top: 0, child: _TypingDots()),
      ],
    );
  }
}

/// Three dots that rise in turn while the AI is "typing" (never shown with reduced motion).
class _TypingDots extends StatefulWidget {
  const _TypingDots();

  @override
  State<_TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<_TypingDots> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 1))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tk.paperSunk,
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(4), topRight: Radius.circular(16), bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
      ),
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < 3; i++) ...[
              if (i > 0) const SizedBox(width: 4),
              () {
                // 0–60–100%: rest; 30%: up 4px and full opacity.
                final t = (_c.value - i * .15) % 1;
                final k = t < .3 ? t / .3 : (t < .6 ? (.6 - t) / .3 : 0.0);
                final eased = math.sin(k * math.pi / 2);
                return Transform.translate(
                  offset: Offset(0, -4 * eased),
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: tk.inkMuted.withValues(alpha: .4 + .6 * eased),
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              }(),
            ],
          ],
        ),
      ),
    );
  }
}
