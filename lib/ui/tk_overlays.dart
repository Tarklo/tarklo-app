import 'dart:async';

import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/tarklo_theme.dart';
import 'tk_buttons.dart';
import 'tk_chips.dart';
import 'tk_motion.dart';
import 'tk_surfaces.dart';

// ---------------------------------------------------------------------------
// Toast
// ---------------------------------------------------------------------------

/// Toasts confirm small things ("Saved 3 questions") and leave on their own after about
/// 2.5s (6s when they offer Undo). Errors never go in a toast; they stay inline.
abstract final class TkToast {
  static OverlayEntry? _current;
  static Timer? _timer;

  static void show(BuildContext context, String message, {IconData icon = LucideIcons.check, String? actionLabel, VoidCallback? onAction}) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;
    _dismiss();
    final key = GlobalKey<_ToastState>();
    final entry = OverlayEntry(
      builder: (_) => _Toast(
        key: key,
        message: message,
        icon: icon,
        actionLabel: actionLabel,
        onAction: onAction == null
            ? null
            : () {
                onAction();
                _dismiss();
              },
      ),
    );
    _current = entry;
    overlay.insert(entry);
    _timer = Timer(Duration(milliseconds: actionLabel == null ? 2500 : 6000), () async {
      await key.currentState?.hide();
      if (_current == entry) _dismiss();
    });
  }

  /// A toast with an Undo button.
  static void undo(BuildContext context, String message, VoidCallback onUndo) => show(context, message, actionLabel: 'Undo', onAction: onUndo);

  static void _dismiss() {
    _timer?.cancel();
    _timer = null;
    _current?.remove();
    _current = null;
  }
}

class _Toast extends StatefulWidget {
  const _Toast({super.key, required this.message, required this.icon, this.actionLabel, this.onAction});

  final String message;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 300), reverseDuration: const Duration(milliseconds: 160));

  @override
  void initState() {
    super.initState();
    _c.forward();
  }

  Future<void> hide() async {
    if (mounted) await _c.reverse();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final reduced = TkMotion.reduced(context);
    final a = CurvedAnimation(parent: _c, curve: TkMotion.spring, reverseCurve: Curves.easeIn);
    return Positioned(
      left: 0,
      right: 0,
      bottom: 28,
      child: Center(
        child: AnimatedBuilder(
          animation: a,
          builder: (context, child) => Opacity(
            opacity: reduced ? 1 : _c.value,
            child: Transform.translate(offset: Offset(0, reduced ? 0 : 16 * (1 - a.value)), child: child),
          ),
          child: Semantics(
            liveRegion: true,
            child: Material(
              color: Colors.transparent,
              child: Container(
                constraints: const BoxConstraints(maxWidth: 560),
                padding: EdgeInsets.fromLTRB(16, 10, widget.actionLabel == null ? 16 : 10, 10),
                decoration: BoxDecoration(
                  color: tk.ink,
                  borderRadius: BorderRadius.circular(TkSize.radiusPill),
                  boxShadow: [BoxShadow(color: Tk.ink.withValues(alpha: .24), blurRadius: 28, offset: const Offset(0, 10))],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(widget.icon, size: 16, color: tk.mint),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        widget.message,
                        style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w500, color: tk.paper),
                      ),
                    ),
                    if (widget.actionLabel != null) ...[
                      const SizedBox(width: 10),
                      TkPressable(
                        onTap: widget.onAction,
                        semanticLabel: widget.actionLabel,
                        builder: (context, s) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: tk.paper.withValues(alpha: s.hovered ? .2 : .12),
                            borderRadius: BorderRadius.circular(TkSize.radiusPill),
                          ),
                          child: Text(
                            widget.actionLabel!,
                            style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.paper),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Drawer
// ---------------------------------------------------------------------------

/// Opens a right-hand drawer over a scrim. It slides in on a spring (380ms) and out
/// with ease-in (260ms). Escape or a scrim tap closes it.
Future<T?> showTkDrawer<T>(BuildContext context, {required WidgetBuilder builder, double width = 480}) {
  return Navigator.of(context, rootNavigator: true).push<T>(
    PageRouteBuilder<T>(
      opaque: false,
      barrierDismissible: true,
      barrierLabel: 'Close',
      barrierColor: Tk.ink.withValues(alpha: .28),
      transitionDuration: TkMotion.of(context, const Duration(milliseconds: 380)),
      reverseTransitionDuration: TkMotion.of(context, const Duration(milliseconds: 260)),
      pageBuilder: (context, animation, secondary) {
        final screen = MediaQuery.sizeOf(context).width;
        return Align(
          alignment: Alignment.centerRight,
          child: SizedBox(width: screen < width + 40 ? screen : width, height: double.infinity, child: builder(context)),
        );
      },
      transitionsBuilder: (context, animation, secondary, child) {
        final a = CurvedAnimation(parent: animation, curve: TkMotion.spring, reverseCurve: Curves.easeIn);
        return SlideTransition(
          position: Tween(begin: const Offset(1, 0), end: Offset.zero).animate(a),
          child: child,
        );
      },
    ),
  );
}

/// The drawer's layout: a header (optional [leading], e.g. Zuro on a marigold disc, a
/// title and a line under it, and Close), a scrolling body and an optional footer.
class TkDrawerScaffold extends StatelessWidget {
  const TkDrawerScaffold({super.key, required this.title, required this.body, this.subtitle, this.leading, this.footer, this.scrollBody = true});

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget body;
  final Widget? footer;
  final bool scrollBody;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return CallbackShortcuts(
      bindings: {const SingleActivator(LogicalKeyboardKey.escape): () => Navigator.of(context).maybePop()},
      child: Focus(
        autofocus: true,
        child: Material(
          // The paper is the decoration's fill, painted above its own shadow; a fill on the
          // Material would sit under the shadow and turn grey.
          color: Colors.transparent,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: tk.paper,
              border: Border(left: BorderSide(color: tk.rule)),
              boxShadow: [BoxShadow(color: Tk.ink.withValues(alpha: .16), blurRadius: 60, offset: const Offset(-20, 0))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(22, 20, 14, 20),
                  decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: tk.rule)),
                  ),
                  child: Row(
                    children: [
                      if (leading != null) ...[leading!, const SizedBox(width: 12)],
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(title, style: TkType.display(fontSize: 22, color: tk.ink)),
                            if (subtitle != null) ...[const SizedBox(height: 2), Text(subtitle!, style: TkType.sans(fontSize: 13, color: tk.inkMuted))],
                          ],
                        ),
                      ),
                      TkIconButton(icon: LucideIcons.x, label: 'Close', onPressed: () => Navigator.of(context).maybePop()),
                    ],
                  ),
                ),
                Expanded(
                  child: scrollBody ? SingleChildScrollView(padding: const EdgeInsets.fromLTRB(22, 20, 22, 20), child: body) : body,
                ),
                if (footer != null)
                  Container(
                    padding: const EdgeInsets.fromLTRB(22, 16, 22, 16),
                    decoration: BoxDecoration(
                      color: tk.paperRaised,
                      border: Border(top: BorderSide(color: tk.rule)),
                    ),
                    child: footer,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Menu
// ---------------------------------------------------------------------------

/// One row in a [TkMenu]. Use [header] for a non-interactive heading row, [divider] for a rule.
class TkMenuItem {
  const TkMenuItem({required this.label, this.icon, this.onTap, this.danger = false, this.checked = false, this.trailing, this.subtitle, this.leading, this.soon = false})
    : header = false,
      divider = false;

  const TkMenuItem.header(this.label, {this.subtitle})
    : header = true,
      divider = false,
      icon = null,
      onTap = null,
      danger = false,
      checked = false,
      trailing = null,
      soon = false,
      leading = null;

  const TkMenuItem.divider()
    : label = '',
      header = false,
      divider = true,
      icon = null,
      onTap = null,
      danger = false,
      checked = false,
      trailing = null,
      subtitle = null,
      soon = false,
      leading = null;

  final String label;
  final String? subtitle;
  final IconData? icon;
  final Widget? leading;
  final VoidCallback? onTap;
  final bool danger;
  final bool checked;
  final String? trailing;
  final bool header;
  final bool divider;

  /// Planned but not built: the row is muted and carries a dashed Soon tag. Its [onTap] should
  /// say so (a short note), not open anything.
  final bool soon;
}

/// A dropdown anchored to its button's corner. Opens with a fade, a 6px rise and scale from
/// 0.97 on a spring, items following 30ms apart; closes quickly with no stagger. Escape and
/// an outside click close it.
class TkMenu extends StatefulWidget {
  const TkMenu({super.key, required this.items, required this.builder, this.alignRight = true, this.width = 240, this.above = false});

  final List<TkMenuItem> items;

  /// Builds the anchor; call `open()` to show the menu. `isOpen` lets the anchor stay highlighted.
  final Widget Function(BuildContext context, VoidCallback open, bool isOpen) builder;
  final bool alignRight;
  final double width;

  /// Opens upward from the anchor (e.g. from a composer at the bottom of the screen).
  final bool above;

  @override
  State<TkMenu> createState() => _TkMenuState();
}

class _TkMenuState extends State<TkMenu> with SingleTickerProviderStateMixin {
  final _link = LayerLink();
  final _anchorKey = GlobalKey();
  final _portal = OverlayPortalController();
  final _menuFocus = FocusScopeNode(debugLabel: 'TkMenu');
  late final AnimationController _c = AnimationController(vsync: this, duration: TkMotion.menuOpen, reverseDuration: TkMotion.menuClose);

  bool get _open => _portal.isShowing;

  void _show() {
    if (_open) {
      _close();
      return;
    }
    _c.duration = TkMotion.of(context, TkMotion.menuOpen);
    _c.reverseDuration = TkMotion.of(context, TkMotion.menuClose);
    _portal.show();
    setState(() {});
    _c.forward(from: 0);
    // Take focus from whatever had it (often a text field), so Escape and arrow keys reach the menu.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _open) _menuFocus.requestFocus();
    });
  }

  Future<void> _close() async {
    if (!_open) return;
    await _c.reverse();
    if (mounted) {
      _portal.hide();
      setState(() {});
    }
  }

  @override
  void dispose() {
    _menuFocus.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _link,
      child: KeyedSubtree(
        key: _anchorKey,
        child: OverlayPortal(controller: _portal, overlayChildBuilder: (context) => _menuOverlay(context), child: widget.builder(context, _show, _open)),
      ),
    );
  }

  /// The room between the anchor and the screen edge it opens towards, so a long menu scrolls
  /// instead of running off the screen. Null until the anchor has a size.
  double? _roomForMenu(BuildContext context) {
    final box = _anchorKey.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize || !box.attached) return null;
    final top = box.localToGlobal(Offset.zero).dy;
    final screen = MediaQuery.sizeOf(context).height;
    final room = widget.above ? top - 8 : screen - (top + box.size.height) - 8;
    return (room - 16).clamp(160.0, screen).toDouble();
  }

  Widget _menuOverlay(BuildContext context) {
    final tk = context.tk;
    final maxHeight = _roomForMenu(context);
    final a = CurvedAnimation(parent: _c, curve: TkMotion.spring, reverseCurve: Curves.easeIn);
    var i = 0;
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(behavior: HitTestBehavior.translucent, onTap: _close),
        ),
        CompositedTransformFollower(
          link: _link,
          targetAnchor: widget.above ? (widget.alignRight ? Alignment.topRight : Alignment.topLeft) : (widget.alignRight ? Alignment.bottomRight : Alignment.bottomLeft),
          followerAnchor: widget.above ? (widget.alignRight ? Alignment.bottomRight : Alignment.bottomLeft) : (widget.alignRight ? Alignment.topRight : Alignment.topLeft),
          offset: Offset(0, widget.above ? -8 : 8),
          child: CallbackShortcuts(
            bindings: {const SingleActivator(LogicalKeyboardKey.escape): _close},
            child: FocusScope(
              node: _menuFocus,
              autofocus: true,
              child: AnimatedBuilder(
                animation: a,
                builder: (context, child) => Opacity(
                  opacity: _c.value.clamp(0, 1),
                  child: Transform.translate(
                    offset: Offset(0, (widget.above ? -6 : 6) * (1 - a.value)),
                    child: Transform.scale(
                      scale: .97 + .03 * a.value,
                      alignment: widget.above ? (widget.alignRight ? Alignment.bottomRight : Alignment.bottomLeft) : (widget.alignRight ? Alignment.topRight : Alignment.topLeft),
                      child: child,
                    ),
                  ),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: widget.width,
                    constraints: maxHeight == null ? null : BoxConstraints(maxHeight: maxHeight),
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: tk.paperRaised,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: tk.rule),
                      boxShadow: TkShadow.float(context),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [for (final item in widget.items) _stagger(i++, _row(context, item))],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _stagger(int index, Widget child) {
    final start = (40 + index * 30) / 400;
    final anim = CurvedAnimation(
      parent: _c,
      curve: Interval(start.clamp(0, .8), 1, curve: TkMotion.easeOut),
    );
    return AnimatedBuilder(
      animation: anim,
      builder: (context, c) => _c.status == AnimationStatus.reverse
          ? c!
          : Opacity(
              opacity: anim.value,
              child: Transform.translate(offset: Offset(0, 4 * (1 - anim.value)), child: c),
            ),
      child: child,
    );
  }

  Widget _row(BuildContext context, TkMenuItem item) {
    final tk = context.tk;
    if (item.divider) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
        child: Divider(height: 1, color: tk.rule),
      );
    }
    if (item.header) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.label,
              style: TkType.sans(fontSize: 14, fontWeight: FontWeight.w600, color: tk.ink),
            ),
            if (item.subtitle != null) Text(item.subtitle!, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
          ],
        ),
      );
    }
    final fg = item.danger ? tk.danger : (item.checked ? tk.cobalt : (item.soon ? tk.inkMuted : tk.ink));
    return TkPressable(
      onTap: item.onTap == null
          ? null
          : () async {
              await _close();
              item.onTap!();
            },
      semanticLabel: item.label,
      pressScale: .98,
      focusRadius: 9,
      builder: (context, s) => AnimatedContainer(
        duration: TkMotion.of(context, TkMotion.hover),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        decoration: BoxDecoration(color: s.hovered ? tk.paperSunk : Colors.transparent, borderRadius: BorderRadius.circular(9)),
        child: Row(
          children: [
            if (item.leading != null) ...[
              item.leading!,
              const SizedBox(width: 10),
            ] else if (item.icon != null) ...[
              Icon(item.icon, size: 18, color: item.danger ? tk.danger : (item.checked ? tk.cobalt : tk.inkMuted)),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.label,
                    style: TkType.sans(fontSize: 14, fontWeight: item.checked ? FontWeight.w600 : FontWeight.w400, color: fg),
                  ),
                  if (item.subtitle != null) Text(item.subtitle!, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
                ],
              ),
            ),
            if (item.soon) const TkSoonPill() else if (item.trailing != null) Text(item.trailing!, style: TkType.sans(fontSize: 12, color: tk.inkMuted)),
            if (item.checked) Icon(LucideIcons.check, size: 16, color: tk.cobalt),
          ],
        ),
      ),
    );
  }
}

/// A confirm step shown as a small dialog. Use sparingly: prefer Undo for deletions.
Future<bool> confirmTk(BuildContext context, {required String title, required String body, required String confirmLabel, bool danger = false}) async {
  final tk = context.tk;
  final ok = await showDialog<bool>(
    context: context,
    barrierColor: Tk.ink.withValues(alpha: .28),
    builder: (context) => Dialog(
      backgroundColor: tk.paperRaised,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(TkSize.radiusLg)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TkType.display(fontSize: 22, color: tk.ink)),
              const SizedBox(height: 8),
              Text(body, style: TkType.sans(fontSize: 15, color: tk.inkMuted)),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TkButton(label: 'Cancel', variant: TkButtonVariant.ghost, onPressed: () => Navigator.of(context).pop(false)),
                  const SizedBox(width: 8),
                  TkButton(label: confirmLabel, variant: danger ? TkButtonVariant.danger : TkButtonVariant.primary, onPressed: () => Navigator.of(context).pop(true)),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
  return ok ?? false;
}
