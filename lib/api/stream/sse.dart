import 'dart:async';
import 'dart:convert';

/// One Server-Sent Event: `event: <name>` and its `data:` lines joined with newlines.
class SseEvent {
  const SseEvent(this.event, this.data);

  final String event;
  final String data;

  /// [data] decoded as a JSON object, or an empty map when it isn't one.
  Map<String, dynamic> get json {
    if (data.isEmpty) return const {};
    try {
      final decoded = jsonDecode(data);
      return decoded is Map<String, dynamic> ? decoded : const {};
    } on FormatException {
      return const {};
    }
  }

  @override
  String toString() => 'SseEvent($event, $data)'; // i18n-ignore
}

/// Parses an SSE text stream fed in arbitrary chunks (a line, or even a CRLF, may be split
/// across chunks). Comment lines (`: ping`) are skipped. Follows the WHATWG event-stream rules
/// for the fields Tarklo uses: `event` and `data`.
class SseParser {
  final StringBuffer _line = StringBuffer();
  final StringBuffer _data = StringBuffer();
  String _event = '';
  bool _hasData = false;
  bool _lastWasCR = false;

  /// Feeds one decoded chunk; returns the events it completed.
  List<SseEvent> add(String chunk) {
    final out = <SseEvent>[];
    for (var i = 0; i < chunk.length; i++) {
      final c = chunk.codeUnitAt(i);
      if (c == 0x0A) {
        // A \n straight after a \r is the second half of a CRLF.
        if (_lastWasCR) {
          _lastWasCR = false;
          continue;
        }
        _endLine(out);
      } else if (c == 0x0D) {
        _lastWasCR = true;
        _endLine(out);
        continue;
      } else {
        _line.writeCharCode(c);
      }
      _lastWasCR = false;
    }
    return out;
  }

  /// The stream ended. A trailing event without its blank line is dropped, as the spec says.
  void close() {
    _line.clear();
    _reset();
  }

  void _endLine(List<SseEvent> out) {
    final line = _line.toString();
    _line.clear();
    if (line.isEmpty) {
      if (_hasData) out.add(SseEvent(_event.isEmpty ? 'message' : _event, _data.toString()));
      _reset();
      return;
    }
    if (line.startsWith(':')) return;
    final colon = line.indexOf(':');
    final field = colon < 0 ? line : line.substring(0, colon);
    var value = colon < 0 ? '' : line.substring(colon + 1);
    if (value.startsWith(' ')) value = value.substring(1);
    switch (field) {
      case 'event':
        _event = value;
      case 'data':
        if (_hasData) _data.write('\n');
        _data.write(value);
        _hasData = true;
    }
  }

  void _reset() {
    _data.clear();
    _event = '';
    _hasData = false;
  }
}

/// Turns raw response bytes into events. UTF-8 is decoded chunk-safely, so a multi-byte
/// character split across network chunks still comes out whole.
Stream<SseEvent> sseEvents(Stream<List<int>> bytes) async* {
  final parser = SseParser();
  // `bind`, not `transform`: the stream may be a Stream<Uint8List> at runtime.
  await for (final text in utf8.decoder.bind(bytes)) {
    for (final e in parser.add(text)) {
      yield e;
    }
  }
  parser.close();
}
