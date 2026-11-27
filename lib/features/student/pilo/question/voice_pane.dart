import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

/// Talking to Pilo. Voice needs the Pilo service, so the layout is here (transcript, mic, the
/// promise that nothing is submitted without the student's yes) with the not-connected line.
class VoicePane extends StatefulWidget {
  const VoicePane({super.key, required this.onUseChat});

  final VoidCallback onUseChat;

  @override
  State<VoicePane> createState() => _VoicePaneState();
}

class _VoicePaneState extends State<VoicePane> {
  bool _tried = false;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
            children: [
              Center(child: PiloMascot(state: _tried ? MascotState.waiting : MascotState.ready, size: 72)),
              const SizedBox(height: 12),
              Text(
                'Talk it through with Pilo',
                textAlign: TextAlign.center,
                style: TkType.sans(fontSize: 16, fontWeight: FontWeight.w600, color: tk.ink),
              ),
              const SizedBox(height: 4),
              Text(
                'In any language. Pilo reads your working, gives a hint at a time, and reads your answer back before anything is submitted.',
                textAlign: TextAlign.center,
                style: TkType.sans(fontSize: 13, color: tk.inkMuted).copyWith(height: 1.45),
              ),
              const SizedBox(height: 16),
              const PiloNotConnected(message: "Pilo's voice isn't connected yet, so it can't listen or speak. Use Chat to save your questions, or ask your teacher."),
              const SizedBox(height: 10),
              Center(
                child: TkLink(label: 'Use Chat instead', icon: LucideIcons.arrowRight, onPressed: widget.onUseChat),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
          child: Row(
            children: [
              const Expanded(child: _Wave(alignEnd: true)),
              const SizedBox(width: 12),
              _Mic(onTap: () => setState(() => _tried = true)),
              const SizedBox(width: 12),
              const Expanded(child: _Wave(alignEnd: false)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: AnimatedSwitcher(
            duration: TkMotion.of(context, const Duration(milliseconds: 200)),
            child: Text(
              _tried ? "Pilo can't listen yet. Nothing was recorded or sent." : 'Tap to talk, in any language. Nothing is submitted without your yes.',
              key: ValueKey(_tried),
              textAlign: TextAlign.center,
              style: TkType.sans(fontSize: 12, color: tk.inkMuted),
            ),
          ),
        ),
      ],
    );
  }
}

class _Mic extends StatelessWidget {
  const _Mic({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: 'Talk to Pilo',
      pressScale: .94,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: s.hovered ? tk.cobaltStrong : tk.cobalt,
          shape: BoxShape.circle,
          boxShadow: s.hovered ? [BoxShadow(color: tk.cobalt.withValues(alpha: .25), blurRadius: 16, offset: const Offset(0, 6))] : null,
        ),
        child: Icon(LucideIcons.mic, size: 26, color: tk.onCobalt),
      ),
    );
  }
}

/// Resting wave bars beside the mic.
class _Wave extends StatelessWidget {
  const _Wave({required this.alignEnd});

  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return SizedBox(
      height: 34,
      child: Row(
        mainAxisAlignment: alignEnd ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          for (var i = 0; i < 12; i++)
            Container(
              width: 3,
              height: 5,
              margin: const EdgeInsets.symmetric(horizontal: 1.5),
              decoration: BoxDecoration(color: tk.ruleStrong, borderRadius: BorderRadius.circular(2)),
            ),
        ],
      ),
    );
  }
}
