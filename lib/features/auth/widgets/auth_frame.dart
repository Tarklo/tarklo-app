import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:tarklo/ui/ui.dart';

import 'auth_bits.dart';
import 'exercise_book_panel.dart';

/// The sign-in and reset-password layout, drawn without the teacher dock.
///
/// Desktop (from [breakpoint]): the exercise-book page on the left and the form on the
/// right, in a frame up to 1280px wide; the form scrolls on its own if a step runs long.
/// Narrower: the form alone with the lockup on top.
class AuthFrame extends StatelessWidget {
  const AuthFrame({super.key, required this.panel, required this.card, required this.play, this.top, this.breakpoint = 920});

  final Widget panel;
  final Widget Function(bool narrow) card;
  final Widget Function(bool narrow)? top;

  /// Play the entrance (first arrival only).
  final bool play;
  final double breakpoint;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return ColoredBox(
      color: tk.paper,
      child: SafeArea(child: LayoutBuilder(builder: (context, c) => c.maxWidth >= breakpoint ? _wide(context, c) : _narrow(context, c))),
    );
  }

  Widget _wide(BuildContext context, BoxConstraints c) {
    final width = math.min(c.maxWidth, 1280.0);
    final height = math.max(c.maxHeight, 720.0);
    final side = width >= 1180 ? 56.0 : 32.0;
    return SingleChildScrollView(
      child: Center(
        child: SizedBox(
          width: width,
          height: height,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 105,
                child: Padding(padding: const EdgeInsets.fromLTRB(24, 24, 0, 24), child: panel),
              ),
              Expanded(
                flex: 100,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(side, 32, side, 32),
                  child: Column(
                    children: [
                      if (top != null)
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: Rise(play: play, child: top!(false)),
                        ),
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, inner) => SingleChildScrollView(
                            child: ConstrainedBox(
                              constraints: BoxConstraints(minHeight: inner.maxHeight),
                              child: Center(
                                child: Padding(padding: const EdgeInsets.symmetric(vertical: 24), child: card(false)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _narrow(BuildContext context, BoxConstraints c) {
    final gutter = c.maxWidth < 720 ? 16.0 : 40.0;
    return SingleChildScrollView(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: EdgeInsets.fromLTRB(gutter, 20, gutter, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Rise(
                  play: play,
                  child: Row(children: [const AuthLockup(height: 30), const Spacer(), if (top != null) top!(c.maxWidth < 380)]),
                ),
                SizedBox(height: c.maxHeight > 700 ? 48 : 32),
                Center(child: card(true)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
