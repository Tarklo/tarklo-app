import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';
import '../state/folio_cubit.dart';
import '../state/folio_state.dart';
import 'context_picker.dart';
import 'folio_bits.dart';
import 'folio_popover.dart';

/// The pill box at the bottom of the conversation: context chips, + to add more, the message
/// field and the send button. Enter sends, Shift+Enter starts a new line. The send button
/// wakes when there's text, and turns into Stop while Folio is busy.
class FolioComposer extends StatefulWidget {
  const FolioComposer({super.key, required this.controller, required this.focusNode, required this.onUpload, this.compact = false});

  final TextEditingController controller;
  final FocusNode focusNode;

  /// Opens the file picker; `true` also adds the uploaded document to this chat.
  final void Function({bool addToChat}) onUpload;
  final bool compact;

  @override
  State<FolioComposer> createState() => _FolioComposerState();
}

class _FolioComposerState extends State<FolioComposer> {
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_onFocus);
    widget.controller.addListener(_onText);
  }

  @override
  void didUpdateWidget(covariant FolioComposer oldWidget) {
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

  void _send() {
    final cubit = context.read<FolioCubit>();
    if (!_hasText || cubit.state.phase.busy) return;
    final text = widget.controller.text;
    widget.controller.clear();
    cubit.send(text);
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final enter = event.logicalKey == LogicalKeyboardKey.enter || event.logicalKey == LogicalKeyboardKey.numpadEnter;
    if (event is! KeyDownEvent || !enter || HardwareKeyboard.instance.isShiftPressed) return KeyEventResult.ignored;
    // Let an input method finish composing first.
    if (widget.controller.value.composing.isValid && !widget.controller.value.composing.isCollapsed) return KeyEventResult.ignored;
    _send();
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final cubit = context.read<FolioCubit>();
    final l = context.t.folio.composer;
    return BlocBuilder<FolioCubit, FolioState>(
      buildWhen: (a, b) => a.phase != b.phase || a.context != b.context || a.threadStatus != b.threadStatus || a.contextError != b.contextError,
      builder: (context, state) {
        final busy = state.phase.busy;
        final ready = state.threadStatus == LoadStatus.loaded;
        return Padding(
          padding: EdgeInsets.fromLTRB(widget.compact ? 10 : 16, 10, widget.compact ? 10 : 16, widget.compact ? 10 : 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AnimatedContainer(
                duration: TkMotion.of(context, TkMotion.hover),
                curve: TkMotion.easeOut,
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                decoration: BoxDecoration(
                  color: tk.paperRaised,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: _focused ? tk.cobalt : tk.ruleStrong, width: 1.5),
                  boxShadow: _focused ? [BoxShadow(color: tk.cobaltSoft, spreadRadius: 3)] : null,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AnimatedSize(
                      duration: sizeDuration(context, TkMotion.field),
                      curve: TkMotion.easeOut,
                      alignment: Alignment.topLeft,
                      child: state.context.isEmpty
                          ? const SizedBox(width: double.infinity)
                          : Padding(
                              padding: const EdgeInsets.fromLTRB(4, 2, 4, 6),
                              child: Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: [
                                  for (final chip in state.context)
                                    TkRemovableChip(
                                      key: ValueKey('${chip.kind.wire}:${chip.id}'),
                                      label: chip.label,
                                      icon: chipIcon(chip.kind),
                                      onRemove: () => removeChipWithUndo(context, chip),
                                    ),
                                ],
                              ),
                            ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        FolioPopover(
                          anchorBuilder: (context, toggle, open) => Padding(
                            padding: const EdgeInsets.only(bottom: 3),
                            child: TkIconButton(icon: LucideIcons.plus, label: l.addContext, active: open, onPressed: toggle),
                          ),
                          contentBuilder: (context, close) => BlocProvider.value(
                            value: cubit,
                            child: ContextPicker(
                              onPick: (chip) {
                                close();
                                cubit.addContext(chip);
                                widget.focusNode.requestFocus();
                              },
                              onUpload: () {
                                close();
                                widget.onUpload(addToChat: true);
                              },
                            ),
                          ),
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
                              maxLines: 6,
                              keyboardType: TextInputType.multiline,
                              textInputAction: TextInputAction.newline,
                              onChanged: (_) => cubit.settle(),
                              style: TkType.sans(fontSize: 15, color: tk.ink).copyWith(height: 22 / 15),
                              cursorColor: tk.cobalt,
                              decoration: InputDecoration(
                                isDense: true,
                                filled: false,
                                hintText: l.hint,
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
                          child: TkIconButton(icon: LucideIcons.audioLines, label: l.talk, onPressed: () => GoRouter.maybeOf(context)?.go('/folio/voice')),
                        ),
                        const SizedBox(width: 4),
                        _SendButton(busy: busy, awake: _hasText && ready, onSend: _send, onStop: cubit.stop),
                      ],
                    ),
                  ],
                ),
              ),
              if (state.contextError != null) FolioInlineError(message: state.contextError),
              const SizedBox(height: 6),
              Text(
                l.disclaimer,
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

class _SendButton extends StatelessWidget {
  const _SendButton({required this.busy, required this.awake, required this.onSend, required this.onStop});

  final bool busy;
  final bool awake;
  final VoidCallback onSend;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.folio.composer;
    final label = busy ? l.stop : l.send;
    final enabled = busy || awake;
    return Tooltip(
      message: busy ? l.stopTip : l.sendTip,
      waitDuration: const Duration(milliseconds: 600),
      child: TkPressable(
        onTap: enabled ? (busy ? onStop : onSend) : null,
        semanticLabel: label,
        pressScale: .92,
        builder: (context, s) => AnimatedScale(
          scale: enabled ? 1 : .92,
          duration: TkMotion.of(context, const Duration(milliseconds: 200)),
          curve: TkMotion.spring,
          child: AnimatedOpacity(
            opacity: enabled ? 1 : .35,
            duration: TkMotion.of(context, TkMotion.hover),
            child: AnimatedContainer(
              duration: TkMotion.of(context, TkMotion.hover),
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: busy ? tk.ink : (s.hovered ? tk.cobaltStrong : tk.cobalt), shape: BoxShape.circle),
              child: AnimatedSwitcher(
                duration: TkMotion.of(context, const Duration(milliseconds: 180)),
                transitionBuilder: (child, a) => ScaleTransition(
                  scale: a,
                  child: FadeTransition(opacity: a, child: child),
                ),
                child: busy
                    ? Icon(LucideIcons.square, key: const ValueKey('stop'), size: 16, color: tk.paper)
                    : Icon(LucideIcons.arrowUp, key: const ValueKey('send'), size: 20, color: tk.onCobalt),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
