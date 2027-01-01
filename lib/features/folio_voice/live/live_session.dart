import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:record/record.dart';
import 'package:tarklo/constants/app_constants.dart';
import 'package:tarklo/services/auth_session.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import 'live_events.dart';
import 'pcm.dart';
import 'pcm_player.dart';

/// The open voice line to Folio: frames in, mic audio and typed turns out.
abstract class LiveConnection {
  Stream<LiveEvent> get events;

  void sendAudio(Uint8List pcm16);

  /// A typed turn, e.g. "yes" from the Confirm button.
  void sendText(String text);

  /// Ends the session politely, then closes the socket.
  Future<void> close();
}

/// Captures the mic as PCM16 mono at [micSampleRate].
abstract class MicSource {
  /// Asks for permission when needed. Null when the mic can't be used.
  Future<Stream<Uint8List>?> start();

  Future<void> stop();

  Future<void> dispose();
}

/// What a voice session needs. Tests pass fakes.
class LiveDeps {
  const LiveDeps({required this.connect, required this.mic, required this.player});

  /// Opens the line for a Folio chat. Throws when it can't (no service, no network, refused).
  final Future<LiveConnection> Function(int chatId) connect;
  final MicSource Function() mic;
  final PcmPlayer Function() player;

  static LiveDeps real() => LiveDeps(connect: connectLive, mic: RecordMicSource.new, player: createPcmPlayer);
}

/// `GET /api/v1/folio/live?chatId=` upgraded to a WebSocket. Browsers can't set headers on a
/// WebSocket, so the JWT rides in the subprotocol list as `bearer.<jwt>`; the server answers
/// with `tarklo-live`. A refused upgrade (e.g. 502 when the AI service is down) throws.
Future<LiveConnection> connectLive(int chatId) async {
  final base = Uri.parse(AppConstants.backendDomain);
  final uri = base.replace(scheme: base.scheme == 'https' ? 'wss' : 'ws', path: '${base.path}/folio/live', queryParameters: {'chatId': '$chatId'});
  final token = AuthSession.instance.accessToken ?? '';
  final channel = WebSocketChannel.connect(uri, protocols: ['tarklo-live', if (token.isNotEmpty) 'bearer.$token']);
  await channel.ready.timeout(const Duration(seconds: 10));
  return _SocketConnection(channel);
}

class _SocketConnection implements LiveConnection {
  _SocketConnection(this._channel);

  final WebSocketChannel _channel;
  bool _closed = false;

  @override
  late final Stream<LiveEvent> events = _channel.stream.map(liveEventFrom).where((e) => e != null).cast<LiveEvent>().asBroadcastStream();

  @override
  void sendAudio(Uint8List pcm16) {
    if (!_closed) _channel.sink.add(pcm16);
  }

  @override
  void sendText(String text) {
    if (!_closed) _channel.sink.add(jsonEncode({'type': 'text', 'text': text}));
  }

  @override
  Future<void> close() async {
    if (_closed) return;
    try {
      _channel.sink.add(jsonEncode({'type': 'end'}));
    } catch (_) {
      // Already gone.
    }
    _closed = true;
    await _channel.sink.close();
  }
}

/// The `record` package: PCM16 at 16 kHz mono, with echo cancelling so Folio's own voice from the
/// speakers isn't heard as the teacher barging in. On the web the browser asks for the mic.
class RecordMicSource implements MicSource {
  final AudioRecorder _recorder = AudioRecorder();

  @override
  Future<Stream<Uint8List>?> start() async {
    if (!await _recorder.hasPermission()) return null;
    return _recorder.startStream(
      const RecordConfig(encoder: AudioEncoder.pcm16bits, sampleRate: micSampleRate, numChannels: 1, echoCancel: true, noiseSuppress: true, autoGain: true),
    );
  }

  @override
  Future<void> stop() async {
    if (await _recorder.isRecording()) await _recorder.stop();
  }

  @override
  Future<void> dispose() => _recorder.dispose();
}
