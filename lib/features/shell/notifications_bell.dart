import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../api/api.dart';
import '../../ui/ui.dart';

/// The dock's bell: a coral dot while anything is unread, and a menu of the latest
/// notifications. Opening the menu marks them read; choosing one follows its link.
/// It refreshes every two minutes while the shell is on screen.
class NotificationsBell extends StatefulWidget {
  const NotificationsBell({super.key, this.api});

  final NotificationsApi? api;

  @override
  State<NotificationsBell> createState() => _NotificationsBellState();
}

class _NotificationsBellState extends State<NotificationsBell> {
  late final NotificationsApi _api = widget.api ?? TarkloApi.instance.notifications;
  NotificationFeed _feed = const NotificationFeed();
  bool _failed = false;
  Timer? _poll;

  @override
  void initState() {
    super.initState();
    _load();
    _poll = Timer.periodic(const Duration(minutes: 2), (_) => _load());
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final feed = await _api.listNotifications(limit: 8);
      if (mounted) setState(() => (_feed = feed, _failed = false));
    } catch (_) {
      // The bell stays quiet on failure; the menu says so when opened.
      if (mounted) setState(() => _failed = true);
    }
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
    final items = <TkMenuItem>[
      const TkMenuItem.header('Notifications'),
      if (_failed && _feed.items.isEmpty)
        const TkMenuItem(label: "Couldn't load notifications.", subtitle: 'Check your connection and try again.', icon: LucideIcons.circleAlert)
      else if (_feed.items.isEmpty)
        const TkMenuItem(label: 'Nothing new.', subtitle: 'Hand-ins and reminders show up here.')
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
        label: _feed.unread == 0 ? 'Notifications' : 'Notifications, ${_feed.unread} unread',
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
