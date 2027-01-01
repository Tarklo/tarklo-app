import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';
import 'package:tarklo/ui/ui.dart';

import '../state/doodle_home_cubit.dart';
import '../state/doodle_home_state.dart';
import 'doodle_bits.dart';

/// The pill box under the chat: photo, the message field, mic and send. Enter sends,
/// Shift+Enter starts a new line. Photo and mic need Doodle, so they say so above the box.
class DoodleComposer extends StatefulWidget {
  const DoodleComposer({super.key, required this.controller, required this.focusNode, this.compact = false});

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool compact;

  @override
  State<DoodleComposer> createState() => _DoodleComposerState();
}

class _DoodleComposerState extends State<DoodleComposer> {
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_onFocus);
    widget.controller.addListener(_onText);
  }

  @override
  void didUpdateWidget(covariant DoodleComposer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      oldWidget.focusNode.removeListener(_onFocus);
      widget.focusNode.addListener(_onFocus);
    }
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onText);
      widget.controller.addListener(_onText);
    }
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocus);
    widget.controller.removeListener(_onText);
    super.dispose();
  }

  void _onFocus() => setState(() => _focused = widget.focusNode.hasFocus);

  void _onText() => setState(() {});

  bool get _hasText => widget.controller.text.trim().isNotEmpty;

  Future<void> _send() async {
    final cubit = context.read<DoodleHomeCubit>();
    if (!_hasText || cubit.state.sending) return;
    final text = widget.controller.text;
    widget.controller.clear();
    final ok = await cubit.send(text);
    // Keep what they wrote when it didn't go.
    if (!ok && mounted && widget.controller.text.isEmpty) widget.controller.text = text;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final enter = event.logicalKey == LogicalKeyboardKey.enter || event.logicalKey == LogicalKeyboardKey.numpadEnter;
    if (event is! KeyDownEvent || !enter || HardwareKeyboard.instance.isShiftPressed) return KeyEventResult.ignored;
    if (widget.controller.value.composing.isValid && !widget.controller.value.composing.isCollapsed) return KeyEventResult.ignored;
    _send();
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final f = context.t.student.doodle.composer;
    final cubit = context.read<DoodleHomeCubit>();
    return BlocBuilder<DoodleHomeCubit, DoodleHomeState>(
      buildWhen: (a, b) => a.sending != b.sending || a.notice != b.notice || a.sendError != b.sendError || a.threadStatus != b.threadStatus,
      builder: (context, state) {
        final ready = state.threadStatus == DoodleLoad.loaded;
        final notice = state.notice;
        return Padding(
          padding: EdgeInsets.fromLTRB(widget.compact ? 10 : 16, 10, widget.compact ? 10 : 16, widget.compact ? 10 : 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Reveal(
                child: notice == null
                    ? const SizedBox(width: double.infinity)
                    : Padding(
                        key: ValueKey(notice),
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: DoodleNotConnected(message: notice == DoodleNotice.photo ? doodlePhotoNotConnected : doodleVoiceNotConnected, compact: true)),
                            const SizedBox(width: 4),
                            TkIconButton(icon: LucideIcons.x, label: f.close, onPressed: cubit.dismissNotice),
                          ],
                        ),
                      ),
              ),
              AnimatedContainer(
                duration: TkMotion.of(context, TkMotion.hover),
                curve: TkMotion.easeOut,
                padding: const EdgeInsets.fromLTRB(6, 6, 6, 6),
                decoration: BoxDecoration(
                  color: tk.paperRaised,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: _focused ? tk.actionInk : tk.ruleStrong, width: 1.5),
                  boxShadow: _focused ? [BoxShadow(color: tk.actionSoft, spreadRadius: 3)] : null,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: TkIconButton(icon: LucideIcons.camera, label: f.addPhoto, onPressed: () => cubit.showNotice(DoodleNotice.photo)),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Focus(
                        onKeyEvent: _onKey,
                        canRequestFocus: false,
                        skipTraversal: true,
                        child: TextField(
                          controller: widget.controller,
                          focusNode: widget.focusNode,
                          enabled: ready,
                          minLines: 1,
                          maxLines: 5,
                          keyboardType: TextInputType.multiline,
                          textInputAction: TextInputAction.newline,
                          style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 22 / 15),
                          cursorColor: tk.actionInk,
                          decoration: InputDecoration(
                            isDense: true,
                            filled: false,
                            hintText: f.hint,
                            hintMaxLines: 1,
                            hintStyle: TkType.sans(fontSize: 15, color: tk.inkMuted),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(vertical: 9),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: TkIconButton(icon: LucideIcons.mic, label: f.talk, onPressed: () => cubit.showNotice(DoodleNotice.voice)),
                    ),
                    const SizedBox(width: 4),
                    _SendButton(awake: _hasText && ready && !state.sending, busy: state.sending, onSend: _send),
                  ],
                ),
              ),
              DoodleInlineError(message: state.sendError),
              const SizedBox(height: 6),
              Text(
                f.footer,
                textAlign: TextAlign.center,
                style: TkType.sans(fontSize: 12, color: tk.inkMuted),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Opens from 0 height, then fades in (brand book: a field appearing or leaving).
class _Reveal extends StatelessWidget {
  const _Reveal({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (TkMotion.reduced(context)) return child;
    return AnimatedSize(
      duration: TkMotion.field,
      curve: TkMotion.easeOut,
      alignment: Alignment.topLeft,
      child: AnimatedSwitcher(duration: const Duration(milliseconds: 200), child: child),
    );
  }
}

class _SendButton extends StatelessWidget {
  const _SendButton({required this.awake, required this.busy, required this.onSend});

  final bool awake;
  final bool busy;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final f = context.t.student.doodle.composer;
    return Tooltip(
      message: f.sendTip,
      waitDuration: const Duration(milliseconds: 600),
      child: TkPressable(
        onTap: awake ? onSend : null,
        semanticLabel: f.send,
        pressScale: .92,
        builder: (context, s) => AnimatedScale(
          scale: awake || busy ? 1 : .92,
          duration: TkMotion.of(context, const Duration(milliseconds: 200)),
          curve: TkMotion.spring,
          child: AnimatedOpacity(
            opacity: awake || busy ? 1 : .35,
            duration: TkMotion.of(context, TkMotion.hover),
            child: AnimatedContainer(
              duration: TkMotion.of(context, TkMotion.hover),
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: s.hovered ? tk.actionStrong : tk.action, shape: BoxShape.circle),
              child: busy
                  ? SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: tk.onAction))
                  : Icon(LucideIcons.arrowUp, size: 20, color: tk.onAction),
            ),
          ),
        ),
      ),
    );
  }
}
