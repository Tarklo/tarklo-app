import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../i18n/app_locale.dart';
import '../../../ui/ui.dart';

/// The marigold Zuro block: Zuro, a question for the time of day, suggestions drawn from the
/// teacher's day and a prompt box whose send button wakes when there is text. Zuro isn't
/// connected yet, so sending (or tapping a suggestion) shows Zuro waiting and says so inline.
class ZuroBlock extends StatefulWidget {
  const ZuroBlock({super.key, required this.question, required this.suggestions, this.fill = false});

  final String question;
  final List<String> suggestions;

  /// Stretches to the bento row's height, with the prompt box at the bottom.
  final bool fill;

  @override
  State<ZuroBlock> createState() => _ZuroBlockState();
}

class _ZuroBlockState extends State<ZuroBlock> {
  final _ask = TextEditingController();
  final _focus = FocusNode();
  bool _asked = false;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    _focus.removeListener(_refresh);
    _focus.dispose();
    _ask.dispose();
    super.dispose();
  }

  bool get _hasText => _ask.text.trim().isNotEmpty;

  void _send() {
    if (!_hasText) return;
    setState(() => _asked = true);
  }

  void _useSuggestion(String s) {
    _ask.value = TextEditingValue(
      text: s,
      selection: TextSelection.collapsed(offset: s.length),
    );
    setState(() => _asked = true);
  }

  void _changed(String _) => setState(() => _asked = false);

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final middle = AnimatedSwitcher(
      duration: TkMotion.of(context, const Duration(milliseconds: 200)),
      switchInCurve: TkMotion.easeOut,
      transitionBuilder: (child, a) => FadeTransition(
        opacity: a,
        child: SlideTransition(
          position: Tween(begin: const Offset(0, .06), end: Offset.zero).animate(a),
          child: child,
        ),
      ),
      layoutBuilder: (current, previous) => Stack(alignment: Alignment.topLeft, children: [...previous, ?current]),
      child: _asked
          ? const KeyedSubtree(key: ValueKey('asked'), child: ZuroNotConnected(compact: true))
          : Wrap(
              key: const ValueKey('suggestions'),
              spacing: 8,
              runSpacing: 8,
              children: [for (final s in widget.suggestions) _Suggestion(label: s, onTap: () => _useSuggestion(s))],
            ),
    );
    return TkBlock(
      color: tk.marigold,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: widget.fill ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(color: tk.paperRaised, shape: BoxShape.circle),
                child: ZuroMascot(state: _asked ? MascotState.waiting : MascotState.ready, size: 44),
              ),
              const SizedBox(width: 10),
              TkOverline('Zuro', color: tk.onMarigoldMuted), // i18n-ignore
              const Spacer(),
              const Flexible(child: _OpenZuro()),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            widget.question,
            style: TkType.display(fontSize: 30, color: tk.onMarigold).copyWith(height: 34 / 30),
          ),
          const SizedBox(height: TkSize.space4),
          middle,
          if (widget.fill) const Spacer(),
          const SizedBox(height: 20),
          _AskBox(controller: _ask, focus: _focus, hasText: _hasText, onChanged: _changed, onSend: _send),
        ],
      ),
    );
  }
}

/// "Open Zuro →" in the block's ink.
class _OpenZuro extends StatelessWidget {
  const _OpenZuro();

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: () => context.go('/zuro'),
      semanticLabel: context.t.home.zuro.open,
      focusRadius: TkSize.radiusSm,
      builder: (context, s) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                context.t.home.zuro.open,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: tk.onMarigold,
                ).copyWith(decoration: s.hovered ? TextDecoration.underline : TextDecoration.none, decorationColor: tk.onMarigold),
              ),
            ),
            const SizedBox(width: 4),
            AnimatedSlide(
              offset: Offset(s.hovered ? .19 : 0, 0),
              duration: TkMotion.of(context, TkMotion.hover),
              curve: TkMotion.easeOut,
              child: Icon(LucideIcons.arrowRight, size: 16, color: tk.onMarigold),
            ),
          ],
        ),
      ),
    );
  }
}

/// A suggestion chip: lifts 2px on hover and its arrow nudges 3px.
class _Suggestion extends StatelessWidget {
  const _Suggestion({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onTap,
      semanticLabel: context.t.home.zuro.ask(label: label),
      pressScale: .96,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        curve: TkMotion.easeOut,
        transform: Matrix4.translationValues(0, s.hovered ? -2 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: tk.paperRaised,
          borderRadius: BorderRadius.circular(TkSize.radiusPill),
          boxShadow: s.hovered ? [BoxShadow(color: tk.ink.withValues(alpha: .12), blurRadius: 12, offset: const Offset(0, 4))] : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w500, color: tk.ink).copyWith(height: 18 / 13),
              ),
            ),
            const SizedBox(width: 6),
            AnimatedSlide(
              offset: Offset(s.hovered ? 3 / 16 : 0, 0),
              duration: TkMotion.of(context, const Duration(milliseconds: 180)),
              curve: TkMotion.easeOut,
              child: Icon(LucideIcons.arrowRight, size: 16, color: s.hovered ? tk.ink : tk.inkMuted),
            ),
          ],
        ),
      ),
    );
  }
}

/// The prompt box: paper pill, a 3px on-marigold ring while focused, Enter or the arrow sends.
class _AskBox extends StatelessWidget {
  const _AskBox({required this.controller, required this.focus, required this.hasText, required this.onChanged, required this.onSend});

  final TextEditingController controller;
  final FocusNode focus;
  final bool hasText;
  final ValueChanged<String> onChanged;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final style = TkType.sans(fontSize: 14, color: tk.ink).copyWith(height: 20 / 14);
    return AnimatedContainer(
      duration: TkMotion.of(context, const Duration(milliseconds: 160)),
      curve: TkMotion.easeOut,
      height: 52,
      padding: const EdgeInsets.fromLTRB(TkSize.space4, 0, 6, 0),
      decoration: BoxDecoration(
        color: tk.paperRaised,
        borderRadius: BorderRadius.circular(TkSize.radiusPill),
        boxShadow: focus.hasFocus ? [BoxShadow(color: tk.onMarigold, spreadRadius: 3)] : const [],
      ),
      child: Row(
        children: [
          ExcludeSemantics(child: Icon(LucideIcons.paperclip, size: 16, color: tk.inkMuted)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focus,
              onChanged: onChanged,
              onSubmitted: (_) => onSend(),
              textInputAction: TextInputAction.send,
              style: style,
              cursorColor: tk.ink,
              decoration: InputDecoration(
                isDense: true,
                filled: false,
                hintText: context.t.home.zuro.hint,
                hintStyle: style.copyWith(color: tk.inkMuted),
                hintMaxLines: 1,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(width: 8),
          TkPressable(
            onTap: hasText ? onSend : null,
            semanticLabel: context.t.home.zuro.send,
            pressScale: .96,
            builder: (context, s) => AnimatedOpacity(
              opacity: hasText ? 1 : .45,
              duration: TkMotion.of(context, TkMotion.hover),
              child: AnimatedScale(
                scale: hasText ? 1 : .9,
                duration: TkMotion.of(context, TkMotion.hover),
                curve: TkMotion.easeOut,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(color: tk.onMarigold, shape: BoxShape.circle),
                  child: Icon(LucideIcons.arrowUp, size: 16, color: tk.marigold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
