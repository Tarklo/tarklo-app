import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../api/api.dart';
import '../../i18n/app_locale.dart';
import '../../ui/ui.dart';
import 'notifications/notification_look.dart';
import 'notifications/notifications_controller.dart';
import 'notifications/notifications_panel.dart';
import 'notifications_live.dart';

/// The dock's bell (tarklo-design wireframes/desktop/common/notifications.html): a count
/// badge (coral for teachers, cobalt for students), ink while its panel is open, and a short ring
/// when something arrives. It follows the server's live stream ([NotificationsLive]); with the
/// panel closed, a new notification also slides in as a dark card for six seconds, unless Quiet
/// until 7 am is on. A slow poll covers a stream that can't connect.
class NotificationsBell extends StatefulWidget {
  const NotificationsBell({super.key, this.api, this.live, this.student = false});

  final NotificationsApi? api;
  final NotificationsLive? live;

  /// The calm student side: a cobalt count, Doodle, To do.
  final bool student;

  @override
  State<NotificationsBell> createState() => _NotificationsBellState();
}

class _NotificationsBellState extends State<NotificationsBell> with TickerProviderStateMixin {
  late final NotificationsController _c = NotificationsController(widget.api ?? TarkloApi.instance.notifications);
  final _link = LayerLink();
  final _anchorKey = GlobalKey();
  final _portal = OverlayPortalController();
  final _panelFocus = FocusScopeNode(debugLabel: 'Notifications'); // i18n-ignore
  late final AnimationController _open = AnimationController(vsync: this, duration: const Duration(milliseconds: 320), reverseDuration: const Duration(milliseconds: 140));
  late final AnimationController _ring = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  Timer? _poll;
  StreamSubscription<NotificationSignal>? _live;
  OverlayEntry? _card;
  Timer? _cardTimer;

  bool get _isOpen => _portal.isShowing;

  @override
  void initState() {
    super.initState();
    _c.addListener(_redraw);
    _c.load();
    _poll = Timer.periodic(const Duration(minutes: 2), (_) => _c.load());
    _live = (widget.live ?? NotificationsLive.instance).changes.listen(_changed);
  }

  @override
  void dispose() {
    _poll?.cancel();
    _live?.cancel();
    _hideCard();
    _c.removeListener(_redraw);
    _c.dispose();
    _open.dispose();
    _ring.dispose();
    _panelFocus.dispose();
    super.dispose();
  }

  void _redraw() {
    if (mounted) setState(() {});
  }

  Future<void> _changed(NotificationSignal signal) async {
    final before = _c.loaded ? _c.newest : null;
    if (signal.latestId == before && signal.unread == _c.unread) return;
    await _c.load();
    if (!mounted || before == null || signal.latestId <= before) return;
    final arrived = _c.items.where((n) => n.id > before && !n.read).toList();
    if (arrived.isEmpty) return;
    _ring.forward(from: 0);
    if (!_isOpen && !NotificationsController.quiet) _showCard(arrived.first);
  }

  // ---- the panel ----

  void _toggle() {
    if (_isOpen) {
      _close();
      return;
    }
    _hideCard();
    _open.duration = TkMotion.of(context, const Duration(milliseconds: 320));
    _portal.show();
    setState(() {});
    _open.forward(from: 0);
    _c.load();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _isOpen) _panelFocus.requestFocus();
    });
  }

  Future<void> _close() async {
    if (!_isOpen) return;
    _open.reverseDuration = TkMotion.of(context, const Duration(milliseconds: 140));
    await _open.reverse();
    if (mounted) {
      _portal.hide();
      setState(() {});
    }
  }

  void _follow(AppNotification n) {
    _close();
    final link = n.link.trim();
    if (link.startsWith('/')) GoRouter.maybeOf(context)?.go(link);
  }

  void _settings() {
    _close();
    GoRouter.maybeOf(context)?.go(widget.student ? '/student/profile?section=notify' : '/profile?section=notify');
  }

  Widget _panelOverlay(BuildContext context) {
    final overlay = Overlay.maybeOf(context)?.context.findRenderObject();
    final screen = overlay is RenderBox && overlay.hasSize ? overlay.size : MediaQuery.sizeOf(context);
    final box = _anchorKey.currentContext?.findRenderObject();
    final anchor = box is RenderBox && box.hasSize && box.attached ? box.localToGlobal(Offset.zero, ancestor: overlay is RenderBox ? overlay : null) & box.size : null;
    final width = math.min(440.0, screen.width - 16);
    // The panel hangs from the bell's right edge (8px past it), sliding left to stay on screen.
    final right = anchor == null ? 8.0 : anchor.right + 8;
    final shift = anchor == null ? 0.0 : (math.min(right, screen.width - 8) - right);
    final maxHeight = anchor == null ? 640.0 : math.max(260.0, screen.height - anchor.bottom - 28);
    final a = CurvedAnimation(parent: _open, curve: TkMotion.spring, reverseCurve: Curves.easeIn);
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(behavior: HitTestBehavior.translucent, onTap: _close),
        ),
        CompositedTransformFollower(
          link: _link,
          targetAnchor: Alignment.bottomRight,
          followerAnchor: Alignment.topRight,
          offset: Offset(8 + shift, 12),
          child: CallbackShortcuts(
            bindings: {const SingleActivator(LogicalKeyboardKey.escape): _close},
            child: FocusScope(
              node: _panelFocus,
              child: AnimatedBuilder(
                animation: a,
                builder: (context, child) => Opacity(
                  opacity: _open.value.clamp(0, 1),
                  child: Transform.translate(
                    offset: Offset(0, -8 * (1 - a.value)),
                    child: Transform.scale(scale: .96 + .04 * a.value, alignment: Alignment.topRight, child: child),
                  ),
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: width, minWidth: width, maxHeight: math.min(maxHeight, 720)),
                  child: NotificationsPanel(controller: _c, student: widget.student, onFollow: _follow, onSettings: _settings),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ---- the arrival card ----

  void _showCard(AppNotification n) {
    _hideCard();
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;
    final box = _anchorKey.currentContext?.findRenderObject();
    final top = box is RenderBox && box.attached ? box.localToGlobal(Offset.zero).dy + box.size.height + 12 : 96.0;
    final themes = InheritedTheme.capture(from: context, to: overlay.context);
    final entry = OverlayEntry(
      builder: (_) => themes.wrap(_ArrivalCard(
        n: n,
        top: top,
        student: widget.student,
        onGo: () {
          _hideCard();
          if (!n.read) _c.setRead(n.id, true);
          _follow(n);
        },
        onDismiss: _hideCard,
      )),
    );
    _card = entry;
    overlay.insert(entry);
    _cardTimer = Timer(const Duration(seconds: 6), _hideCard);
  }

  void _hideCard() {
    _cardTimer?.cancel();
    _cardTimer = null;
    _card?.remove();
    _card = null;
  }

  // ---- the bell ----

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.shell.notifications;
    final unread = _c.unread;
    final open = _isOpen;
    final label = unread == 0 ? l.title : l.unread(n: unread);
    return CompositedTransformTarget(
      link: _link,
      child: KeyedSubtree(
        key: _anchorKey,
        child: OverlayPortal(
          controller: _portal,
          overlayChildBuilder: _panelOverlay,
          child: Tooltip(
            message: label,
            child: TkPressable(
              onTap: _toggle,
              semanticLabel: label,
              builder: (context, s) => SizedBox(
                width: 40,
                height: 40,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: open ? tk.ink : (s.hovered ? tk.paperSunk : tk.paperRaised),
                        shape: BoxShape.circle,
                        border: Border.all(color: open ? tk.ink : tk.rule),
                      ),
                      child: AnimatedBuilder(
                        animation: _ring,
                        builder: (context, child) => Transform.rotate(angle: _ringAngle(_ring.value), alignment: const Alignment(0, -.9), child: child),
                        child: Icon(LucideIcons.bell, size: 18, color: open ? tk.paper : tk.ink),
                      ),
                    ),
                    Positioned(
                      top: -4,
                      right: -6,
                      child: AnimatedScale(
                        scale: unread > 0 ? 1 : 0,
                        duration: TkMotion.of(context, const Duration(milliseconds: 300)),
                        curve: TkMotion.spring,
                        child: Container(
                          constraints: const BoxConstraints(minWidth: 20),
                          height: 20,
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: widget.student ? tk.action : tk.coral,
                            borderRadius: BorderRadius.circular(TkSize.radiusPill),
                            border: Border.all(color: tk.paper, width: 2),
                          ),
                          child: Text(
                            unread > 99 ? '99+' : '$unread', // i18n-ignore
                            style: TkType.mono(fontSize: 11, fontWeight: FontWeight.w700, color: widget.student ? tk.onAction : tk.onCoral).copyWith(height: 1),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The ring: a few swings that settle by 60% of the way through.
  static double _ringAngle(double t) {
    if (t <= 0 || t >= .6) return 0;
    const deg = math.pi / 180;
    if (t < .1) return 14 * deg * (t / .1);
    if (t < .2) return (14 - 26 * ((t - .1) / .1)) * deg;
    if (t < .3) return (-12 + 26 * ((t - .2) / .1)) * deg;
    if (t < .4) return (14 - 26 * ((t - .3) / .1)) * deg;
    if (t < .5) return (-12 + 18 * ((t - .4) / .1)) * deg;
    return 6 * (1 - (t - .5) / .1) * deg;
  }
}

/// A new notification, sliding in at the top right with its action, Dismiss and a 6-second bar.
class _ArrivalCard extends StatefulWidget {
  const _ArrivalCard({required this.n, required this.top, required this.student, required this.onGo, required this.onDismiss});

  final AppNotification n;
  final double top;
  final bool student;
  final VoidCallback onGo;
  final VoidCallback onDismiss;

  @override
  State<_ArrivalCard> createState() => _ArrivalCardState();
}

class _ArrivalCardState extends State<_ArrivalCard> with TickerProviderStateMixin {
  late final AnimationController _in = AnimationController(vsync: this, duration: const Duration(milliseconds: 420))..forward();
  late final AnimationController _timer = AnimationController(vsync: this, duration: const Duration(seconds: 6))..forward();

  @override
  void dispose() {
    _in.dispose();
    _timer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.shell.notifications;
    final n = widget.n;
    final look = noteLook(n.kind, student: widget.student);
    final action = noteAction(n, student: widget.student) ?? (n.link.trim().startsWith('/') ? l.open : null);
    final (bg, fg) = look.colours(tk);
    final screen = MediaQuery.sizeOf(context);
    final width = math.min(380.0, screen.width - 32);
    final a = CurvedAnimation(parent: _in, curve: TkMotion.spring);
    return Positioned(
      top: widget.top,
      right: screen.width < 720 ? 16 : 40,
      width: width,
      child: AnimatedBuilder(
        animation: a,
        builder: (context, child) => Opacity(
          opacity: _in.value.clamp(0, 1),
          child: Transform.translate(offset: Offset(30 * (1 - a.value), 0), child: child),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: Container(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
            decoration: BoxDecoration(
              color: tk.ink,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [BoxShadow(color: Color(0x4D1D2033), blurRadius: 50, offset: Offset(0, 20))],
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(color: look.tone == NoteTone.ai ? tk.folio : bg, borderRadius: BorderRadius.circular(14)),
                      child: Icon(look.icon ?? LucideIcons.sparkles, size: 20, color: look.tone == NoteTone.ai ? tk.onFolio : fg),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            n.title,
                            style: TkType.sans(fontSize: 14.5, fontWeight: FontWeight.w600, color: tk.paper).copyWith(height: 21 / 14.5),
                          ),
                          if (n.body.trim().isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: Text(
                                n.body.trim(),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TkType.sans(fontSize: 13, color: tk.paper.withValues(alpha: .7)).copyWith(height: 18 / 13),
                              ),
                            ),
                          const SizedBox(height: 4),
                          Text(l.justNow, style: TkType.mono(fontSize: 12, color: tk.paper.withValues(alpha: .7))),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              if (action != null) TkButton(label: action, size: TkButtonSize.sm, onPressed: widget.onGo),
                              _DarkButton(label: l.dismiss, onPressed: widget.onDismiss),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    _DarkButton(icon: LucideIcons.x, label: l.close, onPressed: widget.onDismiss),
                  ],
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: -10,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: Container(
                      height: 3,
                      color: tk.paper.withValues(alpha: .12),
                      alignment: Alignment.centerLeft,
                      child: AnimatedBuilder(
                        animation: _timer,
                        builder: (context, _) => FractionallySizedBox(
                          widthFactor: 1 - _timer.value,
                          child: Container(color: tk.marigold),
                        ),
                      ),
                    ),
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

/// A light-on-dark button for the arrival card: Dismiss, or the close cross.
class _DarkButton extends StatelessWidget {
  const _DarkButton({required this.label, required this.onPressed, this.icon});

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    return TkPressable(
      onTap: onPressed,
      semanticLabel: label,
      builder: (context, s) => AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: icon == null ? 32 : 28,
        width: icon == null ? null : 28,
        padding: icon == null ? const EdgeInsets.symmetric(horizontal: 12) : EdgeInsets.zero,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: icon == null ? Colors.transparent : tk.paper.withValues(alpha: s.hovered ? .2 : .1),
          borderRadius: BorderRadius.circular(icon == null ? TkSize.radiusPill : 8),
          border: icon == null ? Border.all(color: tk.paper.withValues(alpha: s.hovered ? .5 : .3), width: 1.5) : null,
        ),
        child: icon == null
            ? Text(
                label,
                style: TkType.sans(fontSize: 13, fontWeight: FontWeight.w600, color: tk.paper),
              )
            : Icon(icon, size: 15, color: tk.paper),
      ),
    );
  }
}
