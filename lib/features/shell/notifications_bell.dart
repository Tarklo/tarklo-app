import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../api/api.dart';
import '../../i18n/app_locale.dart';
import '../../ui/ui.dart';
import 'notifications_live.dart';

/// The dock's bell: a coral dot while anything is unread, and a menu of the latest
/// notifications. Opening the menu marks them read; choosing one follows its link.
/// It follows the server's live stream ([NotificationsLive]), so a new notification shows up
/// without a reload, with a toast to open it. A slow poll covers a stream that can't connect.
class NotificationsBell extends StatefulWidget {
  const NotificationsBell({super.key, this.api, this.live});

  final NotificationsApi? api;
  final NotificationsLive? live;

  @override
  State<NotificationsBell> createState() => _NotificationsBellState();
}

class _NotificationsBellState extends State<NotificationsBell> {
  late final NotificationsApi _api = widget.api ?? TarkloApi.instance.notifications;
  NotificationFeed _feed = const NotificationFeed();
  bool _failed = false;
  Timer? _poll;
  StreamSubscription<NotificationSignal>? _live;

  /// The newest notification id the bell has shown; a signal past it means something arrived.
  int? _newest;

  @override
  void initState() {
    super.initState();
    _load();
    _poll = Timer.periodic(const Duration(minutes: 2), (_) => _load());
    _live = (widget.live ?? NotificationsLive.instance).changes.listen(_changed);
  }

  @override
  void dispose() {
    _poll?.cancel();
    _live?.cancel();
    super.dispose();
  }

  void _changed(NotificationSignal signal) {
    final before = _newest;
    final arrived = before != null && signal.latestId > before;
    if (signal.latestId == before && signal.unread == _feed.unread) return;
    _load(announceAfter: arrived ? before : null);
  }

  /// Reloads the menu. With [announceAfter], a toast offers to open the newest notification
  /// past that id.
  Future<void> _load({int? announceAfter}) async {
    try {
      final feed = await _api.listNotifications(limit: 8);
      if (!mounted) return;
      final newest = feed.items.isEmpty ? 0 : feed.items.map((n) => n.id).reduce((a, b) => a > b ? a : b);
      setState(() => (_feed = feed, _failed = false, _newest = newest));
      if (announceAfter != null) _announce(feed.items.where((n) => n.id > announceAfter && !n.read));
    } catch (_) {
      // The bell stays quiet on failure; the menu says so when opened.
      if (mounted) setState(() => _failed = true);
    }
  }

  void _announce(Iterable<AppNotification> arrived) {
    if (arrived.isEmpty) return;
    final n = arrived.first; // newest first
    final link = n.link.trim();
    final go = link.startsWith('/') ? () => _follow(n) : null;
    TkToast.show(
      context,
      n.title,
      icon: n.kind == NotificationKind.zuro ? LucideIcons.sparkles : LucideIcons.bell,
      actionLabel: go == null ? null : context.t.shell.notifications.open,
      onAction: go,
    );
  }

  Future<void> _markAllRead() async {
    if (_feed.unread == 0) return;
    // Clear the badge but keep the dots as loaded, so the open menu still shows what was new.
    final before = _feed;
    setState(() => _feed = NotificationFeed(unread: 0, items: _feed.items));
    try {
      await _api.markRead();
    } catch (_) {
      if (mounted) setState(() => _feed = before);
    }
  }

  void _follow(AppNotification n) {
    final link = n.link.trim();
    if (link.startsWith('/')) context.go(link);
  }

  @override
  Widget build(BuildContext context) {
    final tk = context.tk;
    final l = context.t.shell.notifications;
    final items = <TkMenuItem>[
      TkMenuItem.header(l.title),
      if (_failed && _feed.items.isEmpty)
        TkMenuItem(label: l.failedTitle, subtitle: l.failedBody, icon: LucideIcons.circleAlert)
      else if (_feed.items.isEmpty)
        TkMenuItem(label: l.emptyTitle, subtitle: l.emptyBody)
      else
        for (final n in _feed.items)
          TkMenuItem(
            label: n.title,
            subtitle: tkAgo(n.createdAt),
            leading: Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(left: 4, right: 2),
              decoration: BoxDecoration(color: n.kind == NotificationKind.zuro ? tk.marigold : (n.read ? tk.rule : tk.cobalt), shape: BoxShape.circle),
            ),
            onTap: () => _follow(n),
          ),
    ];
    return TkMenu(
      width: 320,
      items: items,
      builder: (context, open, isOpen) => TkIconButton(
        icon: LucideIcons.bell,
        label: _feed.unread == 0 ? l.title : l.unread(n: _feed.unread),
        style: TkIconButtonStyle.round,
        badge: _feed.unread > 0,
        active: isOpen,
        onPressed: () {
          open();
          _load().then((_) => _markAllRead());
        },
      ),
    );
  }
}
