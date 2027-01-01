import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/folio_voice/live/live_events.dart';
import 'package:tarklo/features/folio_voice/live/live_session.dart';
import 'package:tarklo/features/folio_voice/live/pcm.dart';
import 'package:tarklo/features/folio_voice/live/pcm_player.dart';
import 'package:tarklo/features/folio_voice/state/voice_cubit.dart';
import 'package:tarklo/features/folio_voice/widgets/side_panel.dart';

import '../folio/folio_fakes.dart';

class FakeConnection implements LiveConnection {
  final controller = StreamController<LiveEvent>.broadcast();
  final audio = <Uint8List>[];
  final texts = <String>[];
  bool closed = false;

  @override
  Stream<LiveEvent> get events => controller.stream;

  @override
  void sendAudio(Uint8List pcm16) => audio.add(pcm16);

  @override
  void sendText(String text) => texts.add(text);

  @override
  Future<void> close() async => closed = true;

  void emit(LiveEvent e) => controller.add(e);
}

class FakeMic implements MicSource {
  FakeMic({this.allowed = true});

  final bool allowed;
  final controller = StreamController<Uint8List>();
  bool stopped = false;

  @override
  Future<Stream<Uint8List>?> start() async => allowed ? controller.stream : null;

  @override
  Future<void> stop() async => stopped = true;

  @override
  Future<void> dispose() async {}
}

class FakePlayer implements PcmPlayer {
  FakePlayer({this.supported = true});

  @override
  final bool supported;
  final chunks = <Uint8List>[];
  int stops = 0;
  bool prepared = false;

  @override
  bool get playing => false;

  @override
  void prepare() => prepared = true;

  @override
  void add(Uint8List pcm16) => chunks.add(pcm16);

  @override
  void stop() => stops++;

  @override
  Future<void> dispose() async {}
}

void main() {
  group('PCM', () {
    test('PCM16 little-endian becomes samples in [-1, 1]', () {
      final bytes = Uint8List.fromList([0x00, 0x00, 0xFF, 0x7F, 0x00, 0x80, 0x00, 0x40]);
      final s = pcm16ToFloat32(bytes);
      expect(s, hasLength(4));
      expect(s[0], 0);
      expect(s[1], closeTo(1, 1e-6));
      expect(s[2], -1);
      expect(s[3], closeTo(0.5, 1e-4));
    });

    test('a sample split across chunks is carried into the next one', () {
      final carry = PcmCarry();
      final a = pcm16ToFloat32(Uint8List.fromList([0x00, 0x40, 0x00]), carry);
      final b = pcm16ToFloat32(Uint8List.fromList([0x40]), carry);
      expect(a, hasLength(1));
      expect(b, hasLength(1));
      expect(b[0], closeTo(0.5, 1e-4));
      expect(carry.byte, isNull);
    });

    test('seconds of audio', () => expect(pcmSeconds(48000, speakerSampleRate), 1));
  });

  group('live frames', () {
    test('a proposal frame becomes a LiveProposal', () {
      final e = liveEventFrom(jsonEncode({'type': 'proposal', 'actionId': 'a1', 'action': 'remind_assignment', 'args': {}, 'readBack': 'Remind everyone.'}));
      expect(e, isA<LiveProposal>().having((p) => p.readBack, 'readBack', 'Remind everyone.'));
    });

    test('bytes are audio; JSON frames map to events; junk is ignored', () {
      expect(liveEventFrom(Uint8List(4)), isA<LiveAudio>());
      final t = liveEventFrom(jsonEncode({'type': 'transcript_in', 'text': 'haan', 'final': true})) as LiveTranscript;
      expect((t.you, t.text, t.isFinal), (true, 'haan', true));
      expect(liveEventFrom(jsonEncode({'type': 'interrupted'})), isA<LiveInterrupted>());
      expect(liveEventFrom(jsonEncode({'type': 'needs_confirmation', 'actionId': 'a', 'readBack': 'r'})), isA<LiveConfirm>());
      expect((liveEventFrom(jsonEncode({'type': 'working', 'tool': 'make_practice_set'})) as LiveWorking).tool, 'make_practice_set');
      expect(liveEventFrom('not json'), isNull);
      expect(liveEventFrom(jsonEncode({'type': 'new_thing'})), isNull);
    });
  });

  group('VoiceCubit', () {
    late FakeConnection conn;
    late FakeMic mic;
    late FakePlayer player;
    late FolioFakeServer server;

    VoiceCubit cubit({bool failConnect = false, bool micAllowed = true, bool supported = true}) {
      conn = FakeConnection();
      mic = FakeMic(allowed: micAllowed);
      player = FakePlayer(supported: supported);
      server = standardServer();
      return VoiceCubit(
        api: folioApi(server),
        deps: LiveDeps(
          connect: (chatId) async {
            if (failConnect) throw ApiException('502');
            return conn;
          },
          mic: () => mic,
          player: () => player,
        ),
      );
    }

    test('the mic opens a chat and the line, streams the mic, and shows the conversation live', () async {
      final c = cubit();
      await c.pressMic();
      expect(c.state.phase, VoicePhase.listening);
      expect(player.prepared, isTrue);
      expect(server.sent('POST /folio/chats'), hasLength(1));
      mic.controller.add(Uint8List(320));
      await Future<void>.delayed(Duration.zero);
      expect(conn.audio, hasLength(1));

      conn.emit(const LiveTranscript(you: true, text: 'Meri class', isFinal: false));
      conn.emit(const LiveTranscript(you: true, text: 'ka kya haal hai?', isFinal: true));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      conn.emit(const LiveStep('Read 10 B report'));
      conn.emit(LiveAudio(Uint8List(480)));
      conn.emit(const LiveTranscript(you: false, text: 'Average 68%.', isFinal: false));
      await Future<void>.delayed(Duration.zero);
      expect(c.state.phase, VoicePhase.speaking);
      expect(player.chunks, hasLength(1));
      expect(c.state.lines.map((l) => (l.you, l.text)), [(true, 'Meri class ka kya haal hai?'), (false, 'Average 68%.')]);
      expect(c.state.steps.single.text, 'Read 10 B report');
      expect(c.state.latencies.single.inMilliseconds, greaterThanOrEqualTo(15));

      // The teacher speaks over Folio: playback stops at once.
      conn.emit(const LiveInterrupted());
      await Future<void>.delayed(Duration.zero);
      expect(player.stops, 1);
      expect(c.state.phase, VoicePhase.listening);
      expect(c.state.interrupted, isTrue);

      await c.pressMic();
      expect(c.state.phase, VoicePhase.idle);
      expect(conn.closed, isTrue);
      expect(mic.stopped, isTrue);
      await c.close();
    });

    test('a final transcript that repeats the whole utterance replaces the line instead of doubling it', () async {
      final c = cubit();
      await c.pressMic();
      conn.emit(const LiveTranscript(you: false, text: 'Class 10 B ke liye', isFinal: false));
      conn.emit(const LiveTranscript(you: false, text: 'practice set banana hai.', isFinal: false));
      conn.emit(const LiveTranscript(you: false, text: 'Class 10 B ke liye practice set banana hai.', isFinal: true));
      await Future<void>.delayed(Duration.zero);
      expect(c.state.lines.single.text, 'Class 10 B ke liye practice set banana hai.');
      await c.close();
    });

    test('a slow tool shows Folio working until its step, card or a read-back arrives', () async {
      final c = cubit();
      await c.pressMic();
      conn.emit(const LiveWorking('make_practice_set'));
      await Future<void>.delayed(Duration.zero);
      expect(c.state.working, 'make_practice_set');
      conn.emit(const LiveStep('Built a practice set'));
      await Future<void>.delayed(Duration.zero);
      expect(c.state.working, isNull);
      expect(c.state.steps.single.text, 'Built a practice set');

      conn.emit(const LiveWorking('make_practice_set'));
      await Future<void>.delayed(Duration.zero);
      await c.stop();
      expect(c.state.working, isNull, reason: 'ending the call clears it');
      await c.close();
    });

    test('a read-back is confirmed by sending "yes"', () async {
      final c = cubit();
      await c.pressMic();
      conn.emit(const LiveConfirm(actionId: 'a1', readBack: 'Attendance for 9B: 31 present, 1 absent.'));
      await Future<void>.delayed(Duration.zero);
      expect(c.state.confirm!.status, VoiceConfirmStatus.pending);
      c.answerConfirm(yes: true);
      expect(conn.texts, ['yes']);
      expect(c.state.confirm!.status, VoiceConfirmStatus.confirmed);
      await c.close();
    });

    test('in a call a change is only proposed, and is approved after the call ends', () async {
      final c = cubit();
      server.on(
        'POST /folio/chats/100/approvals/a9',
        (o) => {
          'message': messageJson(
            7,
            'Save attendance for 10 B: 2 absent.',
            role: 'folio',
            card: {
              'kind': 'approval',
              'items': [
                {
                  'actionId': 'a9',
                  'action': 'save_attendance',
                  'args': <String, Object?>{},
                  'readBack': 'Save attendance for 10 B: 2 absent.',
                  'status': ((o.data as Map)['approve'] == true) ? 'approved' : 'rejected',
                },
              ],
            },
          ),
          'reply': messageJson(8, 'Done: Save attendance for 10 B: 2 absent.', role: 'folio'),
        },
      );
      await c.pressMic();
      conn.emit(const LiveProposal(actionId: 'a9', readBack: 'Save attendance for 10 B: 2 absent.'));
      conn.emit(const LiveProposal(actionId: 'a9', readBack: 'Save attendance for 10 B: 2 absent.'));
      await Future<void>.delayed(Duration.zero);
      expect(c.state.proposals.single.status, ApprovalStatus.pending, reason: 'one proposal, even if repeated');
      expect(conn.texts, isEmpty, reason: 'nothing is said yes to in the call');

      await c.stop();
      expect(c.state.proposals, hasLength(1), reason: 'they stay after the call');
      expect(await c.decideProposal('a9', approve: true), isNull);
      expect(c.state.proposals.single.status, ApprovalStatus.approved);
      expect((server.sent('POST /folio/chats/100/approvals/a9').single.data as Map)['approve'], isTrue);
      await c.close();
    });

    test('a refused connection says Folio is unavailable', () async {
      final c = cubit(failConnect: true);
      await c.pressMic();
      expect(c.state.phase, VoicePhase.idle);
      expect(c.state.problem, VoiceProblem.unavailable);
      await c.close();
    });

    test('no mic permission says so and closes the line', () async {
      final c = cubit(micAllowed: false);
      await c.pressMic();
      expect(c.state.problem, VoiceProblem.noMic);
      expect(conn.closed, isTrue);
      await c.close();
    });

    test('where streamed audio can’t play, voice points to Chrome', () async {
      final c = cubit(supported: false);
      await c.pressMic();
      expect(c.state.problem, VoiceProblem.unsupported);
      expect(server.sent('POST /folio/chats'), isEmpty);
      await c.close();
    });

    test('the line dropping mid-conversation says Folio is unavailable', () async {
      final c = cubit();
      await c.pressMic();
      await conn.controller.close();
      await Future<void>.delayed(Duration.zero);
      expect(c.state.problem, VoiceProblem.unavailable);
      expect(c.state.phase, VoicePhase.idle);
      await c.close();
    });
  });

  group('response times', () {
    test('format and percentiles', () {
      expect(formatLatency(null), '–');
      expect(formatLatency(const Duration(milliseconds: 840)), '840 ms');
      expect(formatLatency(const Duration(milliseconds: 1240)), '1.2 s');
      final values = [
        for (final ms in [100, 300, 200, 900, 400]) Duration(milliseconds: ms),
      ];
      expect(percentile(values, .5), const Duration(milliseconds: 300));
      expect(percentile(values, .9), const Duration(milliseconds: 900));
      expect(percentile(const [], .5), isNull);
    });
  });
}
