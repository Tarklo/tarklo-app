import 'dart:async';

import '../../api/api.dart';

/// One live connection to the server's notification stream, shared by everything on screen
/// that wants to know when a notification arrives: the bell, and a Folio chat waiting for a
/// result Folio is building in the background.
///
/// It connects when the first listener subscribes and disconnects when the last one leaves.
/// When the stream ends (the server closes it every few minutes so a fresh token is used) or
/// fails, it reconnects: at once after a clean end, then backing off up to a minute while the
/// server can't be reached.
class NotificationsLive {
  NotificationsLive(this._watch, {this.maxBackoff = const Duration(minutes: 1)});

  static final NotificationsLive instance = NotificationsLive(() => TarkloApi.instance.notifications.watch());

  final Stream<NotificationSignal> Function() _watch;
  final Duration maxBackoff;

  late final StreamController<NotificationSignal> _out = StreamController<NotificationSignal>.broadcast(onListen: _connect, onCancel: _disconnect);
  StreamSubscription<NotificationSignal>? _sub;
  Timer? _retry;
  int _failures = 0;
  NotificationSignal? _last;

  /// Every change: the unread count or the newest notification. Not repeated when nothing changed.
  Stream<NotificationSignal> get changes => _out.stream;

  /// The last signal seen, if any.
  NotificationSignal? get last => _last;

  void _connect() {
    _retry?.cancel();
    _retry = null;
    if (!_out.hasListener || _sub != null) return;
    _sub = _watch().listen(
      (signal) {
        _failures = 0;
        if (signal == _last) return;
        _last = signal;
        _out.add(signal);
      },
      onError: (Object _) => _ended(failed: true),
      onDone: () => _ended(failed: false),
      cancelOnError: true,
    );
  }

  void _ended({required bool failed}) {
    _sub = null;
    if (!_out.hasListener) return;
    if (failed) _failures++;
    final wait = failed ? _backoff() : const Duration(seconds: 1);
    _retry?.cancel();
    _retry = Timer(wait, _connect);
  }

  Duration _backoff() {
    final seconds = 1 << (_failures.clamp(1, 6)); // 2, 4, 8 … 64
    final wait = Duration(seconds: seconds);
    return wait > maxBackoff ? maxBackoff : wait;
  }

  void _disconnect() {
    _retry?.cancel();
    _retry = null;
    final sub = _sub;
    _sub = null;
    unawaited(sub?.cancel());
  }
}
