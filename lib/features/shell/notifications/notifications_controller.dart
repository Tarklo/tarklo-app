import 'package:flutter/foundation.dart';
import 'package:tarklo/api/api.dart';

/// The bell's notifications: what is loaded, and the changes the panel makes. Changes show at
/// once and go back if the server refuses them.
class NotificationsController extends ChangeNotifier {
  NotificationsController(this._api);

  final NotificationsApi _api;

  static const pageSize = 20;
  static const maxItems = 100;

  List<AppNotification> items = const [];
  int unread = 0;
  bool loaded = false;
  bool failed = false;
  bool loadingOlder = false;
  int _limit = pageSize;
  bool _disposed = false;

  /// Whether See older can bring more.
  bool get hasOlder => items.length >= _limit && _limit < maxItems;

  int get newest => items.isEmpty ? 0 : items.map((n) => n.id).reduce((a, b) => a > b ? a : b);

  Future<void> load() async {
    try {
      final feed = await _api.listNotifications(limit: _limit);
      items = feed.items;
      unread = feed.unread;
      loaded = true;
      failed = false;
    } catch (_) {
      failed = true;
    }
    _changed();
  }

  Future<void> loadOlder() async {
    if (!hasOlder || loadingOlder) return;
    loadingOlder = true;
    _limit = (_limit + pageSize).clamp(pageSize, maxItems);
    _changed();
    await load();
    loadingOlder = false;
    _changed();
  }

  /// Marks everything read. Reports whether the server took it.
  Future<bool> markAllRead() async {
    if (unread == 0) return true;
    final before = (items, unread);
    items = [for (final n in items) n.read ? n : n.copyWith(read: true)];
    unread = 0;
    _changed();
    try {
      await _api.markRead();
      return true;
    } catch (_) {
      _restore(before);
      _changed();
      return false;
    }
  }

  /// Marks one notification read or unread.
  Future<bool> setRead(int id, bool read) async {
    final i = items.indexWhere((n) => n.id == id);
    if (i < 0 || items[i].read == read) return true;
    final before = (items, unread);
    items = [...items]..[i] = items[i].copyWith(read: read);
    unread = (unread + (read ? -1 : 1)).clamp(0, 1 << 30);
    _changed();
    try {
      read ? await _api.markRead(ids: [id]) : await _api.markUnread([id]);
      return true;
    } catch (_) {
      _restore(before);
      _changed();
      return false;
    }
  }

  /// Removes one notification.
  Future<bool> remove(int id) async {
    final i = items.indexWhere((n) => n.id == id);
    if (i < 0) return true;
    final before = (items, unread);
    final gone = items[i];
    items = [...items]..removeAt(i);
    if (!gone.read) unread = (unread - 1).clamp(0, 1 << 30);
    _changed();
    try {
      await _api.remove(id);
      return true;
    } catch (_) {
      _restore(before);
      _changed();
      return false;
    }
  }

  void _restore((List<AppNotification>, int) before) {
    items = before.$1;
    unread = before.$2;
  }

  void _changed() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  // ---- Quiet until 7 am: no pop-ups (the list still fills), shared by every bell. ----

  static DateTime? _quietUntil;

  static bool get quiet => _quietUntil != null && DateTime.now().isBefore(_quietUntil!);

  /// Turns quiet on until the next 7 am, or off. Returns whether it is now on.
  static bool toggleQuiet({DateTime? now}) {
    if (quiet) {
      _quietUntil = null;
      return false;
    }
    final n = now ?? DateTime.now();
    var until = DateTime(n.year, n.month, n.day, 7);
    if (!until.isAfter(n)) until = until.add(const Duration(days: 1));
    _quietUntil = until;
    return true;
  }

  @visibleForTesting
  static void resetQuiet() => _quietUntil = null;
}
