import 'dart:async';
import 'dart:typed_data';

import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// Where the student's answers are: shown as "Saving…", "Saved", or an inline problem.
enum SaveStatus { idle, saving, saved, failed }

/// Saves answers as the student goes: each change waits [delay] for the next keystroke, then every
/// changed question is PUT once. A failure keeps the answer queued for the next try.
class DraftSaver {
  DraftSaver({required this.save, required this.onStatus, this.delay = const Duration(milliseconds: 700)});

  /// PUTs one draft.
  final Future<void> Function(int questionId, Json response, bool flagged) save;

  /// [conflict] is true when the server says the work was already handed in (409).
  final void Function(SaveStatus status, {String? error, bool conflict}) onStatus;
  final Duration delay;

  final Map<int, (Json, bool)> _pending = {};
  Timer? _timer;
  Future<bool>? _running;
  bool _disposed = false;

  bool get hasPending => _pending.isNotEmpty;

  /// Queues [response] for [questionId] and says "Saving…" straight away.
  void queue(int questionId, Json response, {required bool flagged}) {
    if (_disposed) return;
    _pending[questionId] = (response, flagged);
    onStatus(SaveStatus.saving);
    _timer?.cancel();
    _timer = Timer(delay, flush);
  }

  /// Saves everything queued now. True when nothing is left unsaved.
  Future<bool> flush() async {
    _timer?.cancel();
    while (_running != null) {
      await _running;
    }
    if (_disposed) return false;
    if (_pending.isEmpty) return true;
    final run = _run();
    _running = run;
    try {
      return await run;
    } finally {
      _running = null;
    }
  }

  Future<bool> _run() async {
    final batch = Map.of(_pending);
    _pending.clear();
    onStatus(SaveStatus.saving);
    String? error;
    for (final entry in batch.entries) {
      try {
        await save(entry.key, entry.value.$1, entry.value.$2);
      } on ApiException catch (e) {
        // Keep it for the next try unless the student has changed it since.
        _pending.putIfAbsent(entry.key, () => entry.value);
        if (e.statusCode == 409) {
          if (!_disposed) onStatus(SaveStatus.failed, error: e.message, conflict: true);
          return false;
        }
        error = e.message;
      }
    }
    if (_disposed) return error == null;
    if (error != null) {
      onStatus(SaveStatus.failed, error: error);
      return false;
    }
    if (_pending.isEmpty) {
      onStatus(SaveStatus.saved);
      return true;
    }
    // More changes arrived while saving.
    _timer = Timer(delay, flush);
    return false;
  }

  void dispose() {
    _disposed = true;
    _timer?.cancel();
  }
}

/// Why a photo of the student's working can't be added, or null when it can.
String? workingFileProblem(String name, int sizeBytes) {
  if (UploadsApi.mimeTypeFor(name) == null) return t.student.work.errors.photoType;
  if (sizeBytes > UploadsApi.maxBytes) return t.student.work.errors.photoSize;
  return null;
}

/// Uploads a photo of the student's working, visible to the class's teachers only.
Future<Upload> uploadWorking(TarkloApi api, {required Uint8List bytes, required String name, required int classId}) =>
    api.uploads.upload(bytes, name, classId: classId, visibility: UploadVisibility.private);
