import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/ui.dart';

/// A dropdown that holds any content and opens ABOVE its anchor (the composer sits at the
/// bottom of the screen). Same motion as [TkMenu]: fade, a 6px rise and scale from 0.97 on a
/// spring, anchored to the button's corner; closes quickly with ease-in. Escape and an
/// outside click close it.
class FolioPopover extends StatefulWidget {
  const FolioPopover({super.key, required this.anchorBuilder, required this.contentBuilder, this.width = 290});

  /// Builds the button; call `toggle()` to open or close.
  final Widget Function(BuildContext context, VoidCallback toggle, bool isOpen) anchorBuilder;

  /// Builds the content; call `close()` when a choice is made.
  final Widget Function(BuildContext context, VoidCallback close) contentBuilder;
  final double width;

  @override
  State<FolioPopover> createState() => _FolioPopoverState();
}

class _FolioPopoverState extends State<FolioPopover> with SingleTickerProviderStateMixin {
  final _link = LayerLink();
  final _portal = OverlayPortalController();
  late final AnimationController _c = AnimationController(vsync: this, duration: TkMotion.menuOpen, reverseDuration: TkMotion.menuClose);
  final _scope = FocusScopeNode(debugLabel: 'FolioPopover');
  FocusNode? _returnFocus;

  bool get _open => _portal.isShowing;

  void _toggle() {
    if (_open) {
      _close();
      return;
    }
    _c.duration = TkMotion.of(context, TkMotion.menuOpen);
    _c.reverseDuration = TkMotion.of(context, TkMotion.menuClose);
    _returnFocus = FocusManager.instance.primaryFocus;
    _portal.show();
    setState(() {});
    _c.forward(from: 0);
    // Take focus so Escape and the keyboard reach the menu, even from the text field.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _open) _scope.requestFocus();
    });
  }

  Future<void> _close() async {
    if (!_open) return;
    final hadFocus = _scope.hasFocus;
    await _c.reverse();
    if (mounted) {
      _portal.hide();
      setState(() {});
      final back = _returnFocus;
      if (hadFocus && back != null && back.context != null && back.canRequestFocus) back.requestFocus();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    _scope.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _link,
      child: OverlayPortal(controller: _portal, overlayChildBuilder: _overlay, child: widget.anchorBuilder(context, _toggle, _open)),
    );
  }

  Widget _overlay(BuildContext context) {
    final tk = context.tk;
    final a = CurvedAnimation(parent: _c, curve: TkMotion.spring, reverseCurve: Curves.easeIn);
    final screen = MediaQuery.sizeOf(context).width;
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(behavior: HitTestBehavior.translucent, onTap: _close),
        ),
        CompositedTransformFollower(
          link: _link,
          targetAnchor: Alignment.topLeft,
          followerAnchor: Alignment.bottomLeft,
          offset: const Offset(0, -8),
          child: CallbackShortcuts(
            bindings: {const SingleActivator(LogicalKeyboardKey.escape): _close},
            child: FocusScope(
              node: _scope,
              child: AnimatedBuilder(
                animation: a,
                builder: (context, child) => Opacity(
                  opacity: _c.value.clamp(0, 1),
                  child: Transform.translate(
                    offset: Offset(0, 6 * (1 - a.value)),
                    child: Transform.scale(scale: .97 + .03 * a.value, alignment: Alignment.bottomLeft, child: child),
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: widget.width.clamp(0, screen - 32).toDouble(),
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: tk.paperRaised,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: tk.rule),
                      boxShadow: TkShadow.float(context),
                    ),
                    child: widget.contentBuilder(context, _close),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// A row inside a popover: icon, label, optional line under it and a trailing mark.
class FolioPopoverRow extends StatelessWidget {
  const FolioPopoverRow({super.key, required this.label, this.icon, this.leading, this.subtitle, this.trailing, this.onTap, this.checked = false});

  final String label;
  final IconData? icon;
  final Widget? leading;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Already chosen: cobalt with a tick, and not tappable.
  final bool checked;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final fg = checked ? tk.cobalt : tk.ink;
    return TkPressable(
      onTap: checked ? null : onTap,
      semanticLabel: checked ? context.t.folio.context.added(label: label) : label,
      pressScale: .98,
      focusRadius: 9,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        decoration: BoxDecoration(color: s.hovered ? tk.paperSunk : tk.paperSunk.clear, borderRadius: BorderRadius.circular(9)),
        child: Row(
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: 10),
            ] else if (icon != null) ...[
              Icon(icon, size: 18, color: checked ? tk.cobalt : tk.inkMuted),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TkType.sans(fontSize: 14, fontWeight: checked ? FontWeight.w600 : FontWeight.w400, color: fg),
                  ),
                  if (subtitle != null && subtitle!.isNotEmpty)
                    Text(
                      subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TkType.sans(fontSize: 12, color: tk.inkMuted),
                    ),
                ],
              ),
            ),
            if (checked) Icon(LucideIcons.check, size: 16, color: tk.cobalt) else ?trailing,
          ],
        ),
      ),
    );
  }
}
