import 'dart:async';

/// Where a list is in its life.
enum LoadStatus { loading, error, loaded }

/// Removals that wait out the Undo window before they reach the server. [cancel] is Undo;
/// [flush] sends everything still waiting (when the screen closes).
class UndoQueue {
  UndoQueue({this.window = const Duration(seconds: 6)});

  /// Matches how long an Undo toast stays up.
  final Duration window;
  final Map<String, (Timer, Future<void> Function())> _pending = {};

  bool isPending(String key) => _pending.containsKey(key);

  void schedule(String key, Future<void> Function() commit) {
    _pending.remove(key)?.$1.cancel();
    final timer = Timer(window, () {
      final entry = _pending.remove(key);
      if (entry != null) entry.$2();
    });
    _pending[key] = (timer, commit);
  }

  /// Returns true when there was something to undo.
  bool cancel(String key) {
    final entry = _pending.remove(key);
    entry?.$1.cancel();
    return entry != null;
  }

  void flush() {
    final entries = _pending.values.toList();
    _pending.clear();
    for (final e in entries) {
      e.$1.cancel();
      e.$2();
    }
  }
}
