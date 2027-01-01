import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../live/live_events.dart';
import '../live/live_session.dart';
import '../live/pcm_player.dart';

/// The languages Folio answers in (the teacher can speak any of them). The names are shown in
/// their own script and stay as they are in every language of the app.
enum VoiceLanguage {
  hindi('Hindi', 'हिन्दी'), // i18n-ignore
  hinglish('Hinglish', 'Hinglish'), // i18n-ignore
  english('English', 'English'), // i18n-ignore
  tamil('Tamil', 'தமிழ்'); // i18n-ignore

  const VoiceLanguage(this.label, this.native);

  /// Shown on the menu button.
  final String label;

  /// The menu row, in its own script.
  final String native;

  /// Beside the row.
  String? get note => switch (this) {
    hindi => 'Hindi', // i18n-ignore
    hinglish => t.folioVoice.page.mixed,
    english => null,
    tamil => 'Tamil', // i18n-ignore
  };
}

/// One "Try saying" line: what the teacher might say, and what Folio will do with it. These
/// explain the screen; they are never played back as a conversation.
class VoiceExample {
  const VoiceExample({required this.key, required this.phrase, required this.changes});

  final String key;

  /// A sample of speech, in Hinglish as the teacher would say it: shown as it is in every language.
  final String phrase;

  /// True when it changes something (and so gets a read-back card); false for read-only questions.
  final bool changes;

  /// What the sample means, in the language showing now.
  String get gloss {
    final e = t.folioVoice.examples;
    return switch (key) {
      'test' => e.test.gloss,
      'attendance' => e.attendance.gloss,
      'remind' => e.remind.gloss,
      'report' => e.report.gloss,
      _ => e.doubts.gloss,
    };
  }

  /// What Folio will do with it, in the language showing now.
  String get what {
    final e = t.folioVoice.examples;
    return switch (key) {
      'test' => e.test.what,
      'attendance' => e.attendance.what,
      'remind' => e.remind.what,
      'report' => e.report.what,
      _ => e.doubts.what,
    };
  }

  static const all = [
    VoiceExample(key: 'test', phrase: 'Kal ke liye electricity ka test bana do', changes: true), // i18n-ignore
    VoiceExample(key: 'attendance', phrase: 'Attendance le lo, sab present hain', changes: true), // i18n-ignore
    VoiceExample(key: 'remind', phrase: 'Jinhone submit nahi kiya, reminder bhej do', changes: true), // i18n-ignore
    VoiceExample(key: 'report', phrase: 'Meri class ka kya haal hai?', changes: false), // i18n-ignore
    VoiceExample(key: 'doubts', phrase: 'Log kahan atak rahe hain?', changes: false), // i18n-ignore
  ];

  static VoiceExample? byKey(String? key) {
    for (final e in all) {
      if (e.key == key) return e;
    }
    return null;
  }
}

enum VoicePhase {
  /// Not talking.
  idle,

  /// Opening the line to Folio and the mic.
  connecting,

  /// The mic is open; Folio is listening.
  listening,

  /// Folio is answering out loud.
  speaking,
}

/// Why voice isn't running.
enum VoiceProblem {
  /// Folio (the AI service or the server) couldn't be reached.
  unavailable,

  /// The browser or the student refused the mic.
  noMic,

  /// This build can't play Folio's voice yet (Android, desktop): use Chrome.
  unsupported,
}

/// One line of the transcript.
class VoiceLine {
  const VoiceLine({required this.you, required this.text, this.done = false});

  final bool you;
  final String text;

  /// The speaker finished this line.
  final bool done;
}

/// A step Folio took, with when it happened (for the log).
class VoiceStep {
  const VoiceStep(this.text, this.at);

  final String text;
  final DateTime at;
}

enum VoiceConfirmStatus { pending, confirmed, cancelled }

class VoiceConfirm {
  const VoiceConfirm({required this.actionId, required this.readBack, this.status = VoiceConfirmStatus.pending});

  final String actionId;
  final String readBack;
  final VoiceConfirmStatus status;

  VoiceConfirm copyWith(VoiceConfirmStatus status) => VoiceConfirm(actionId: actionId, readBack: readBack, status: status);
}

const _keep = Object();

class VoiceState {
  const VoiceState({
    this.language = VoiceLanguage.hinglish,
    this.example,
    this.phase = VoicePhase.idle,
    this.problem,
    this.lines = const [],
    this.steps = const [],
    this.card,
    this.confirm,
    this.latencies = const [],
    this.interrupted = false,
    this.working,
    this.proposals = const [],
  });

  final VoiceLanguage language;

  /// The "Try saying" line the teacher picked, explained in the transcript area.
  final String? example;
  final VoicePhase phase;
  final VoiceProblem? problem;
  final List<VoiceLine> lines;
  final List<VoiceStep> steps;
  final ChatCard? card;
  final VoiceConfirm? confirm;

  /// Measured response times: from the end of what the teacher said to Folio's first sound.
  final List<Duration> latencies;

  /// The teacher just spoke over Folio.
  final bool interrupted;

  /// The slow tool Folio is running ("make_practice_set"), or null. The voice is quiet meanwhile.
  final String? working;

  /// Changes Folio prepared in this call, to approve once it ends.
  final List<ApprovalProposal> proposals;

  bool get live => phase == VoicePhase.listening || phase == VoicePhase.speaking;

  VoiceState copyWith({
    VoiceLanguage? language,
    String? Function()? example,
    VoicePhase? phase,
    Object? problem = _keep,
    List<VoiceLine>? lines,
    List<VoiceStep>? steps,
    Object? card = _keep,
    Object? confirm = _keep,
    Object? working = _keep,
    List<ApprovalProposal>? proposals,
    List<Duration>? latencies,
    bool? interrupted,
  }) => VoiceState(
    language: language ?? this.language,
    example: example == null ? this.example : example(),
    phase: phase ?? this.phase,
    problem: problem == _keep ? this.problem : problem as VoiceProblem?,
    lines: lines ?? this.lines,
    steps: steps ?? this.steps,
    card: card == _keep ? this.card : card as ChatCard?,
    confirm: confirm == _keep ? this.confirm : confirm as VoiceConfirm?,
    latencies: latencies ?? this.latencies,
    interrupted: interrupted ?? this.interrupted,
    working: working == _keep ? this.working : working as String?,
    proposals: proposals ?? this.proposals,
  );
}

/// Talk to Folio over Gemini Live: the mic streams to Folio, Folio's voice plays as it arrives, the
/// transcript, steps and read-back cards follow along. Speaking over Folio stops it at once.
/// When Folio can't be reached the screen says so; nothing is ever made up.
class VoiceCubit extends Cubit<VoiceState> {
  VoiceCubit({TarkloApi? api, LiveDeps? deps, this.attach = const []}) : _api = api ?? TarkloApi.instance, _deps = deps ?? LiveDeps.real(), super(const VoiceState());

  final TarkloApi _api;
  final LiveDeps _deps;

  /// What the conversation is about, attached to its chat so Folio knows it without being told:
  /// the class, when voice is opened from a class's Attendance tab.
  final List<ContextChip> attach;

  LiveConnection? _conn;
  MicSource? _mic;
  PcmPlayer? _player;
  StreamSubscription<LiveEvent>? _events;
  StreamSubscription<Uint8List>? _micSub;
  Timer? _speakTimer, _interruptTimer;
  int? _chatId;
  int _session = 0;

  /// When the teacher's last line ended; cleared at Folio's first sound after it.
  DateTime? _heardAt;
  bool _folioSounded = false;

  void chooseLanguage(VoiceLanguage l) => emit(state.copyWith(language: l));

  /// Picks a "Try saying" line, or puts it away when picked again.
  void pickExample(String key) => emit(state.copyWith(example: () => state.example == key ? null : key));

  /// The mic button: starts talking, or ends the conversation when it's on.
  Future<void> pressMic() async {
    if (state.phase == VoicePhase.connecting) return;
    if (state.live) {
      await stop();
      return;
    }
    await start();
  }

  Future<void> start() async {
    final session = ++_session;
    final player = _player ??= _deps.player();
    if (!player.supported) {
      emit(state.copyWith(problem: VoiceProblem.unsupported));
      return;
    }
    // Inside the tap, so the browser lets audio play.
    player.prepare();
    emit(state.copyWith(phase: VoicePhase.connecting, problem: null, interrupted: false));
    try {
      _chatId ??= (await _api.folio.createChat(title: t.folioVoice.page.chatTitle, context: attach.isEmpty ? null : attach)).id;
      if (session != _session || isClosed) return;
      final conn = await _deps.connect(_chatId!);
      if (session != _session || isClosed) {
        await conn.close();
        return;
      }
      _conn = conn;
      _events = conn.events.listen(_onEvent, onError: (Object _) => _lost(), onDone: _lost);
      final mic = _mic ??= _deps.mic();
      final audio = await mic.start();
      if (session != _session || isClosed) return;
      if (audio == null) {
        await _teardown();
        emit(state.copyWith(phase: VoicePhase.idle, problem: VoiceProblem.noMic));
        return;
      }
      _micSub = audio.listen(conn.sendAudio);
      emit(state.copyWith(phase: VoicePhase.listening));
    } catch (_) {
      if (session != _session || isClosed) return;
      await _teardown();
      emit(state.copyWith(phase: VoicePhase.idle, problem: VoiceProblem.unavailable));
    }
  }

  /// Ends the conversation. What was said stays on screen.
  /// Approves or rejects a change prepared in this call (once the call is over). Returns why it
  /// didn't work, or null.
  Future<String?> decideProposal(String actionId, {required bool approve}) async {
    final chatId = _chatId;
    if (chatId == null) return null;
    try {
      final (message, _) = await _api.folio.decideApproval(chatId, actionId, approve: approve);
      final updated = ApprovalProposal.of(message.card);
      if (isClosed || updated == null) return null;
      emit(state.copyWith(proposals: [for (final p in state.proposals) p.actionId == actionId ? updated : p]));
      return null;
    } on ApiException catch (e) {
      return e.message;
    } catch (_) {
      return t.folio.approval.failed;
    }
  }

  /// The chat this call is saved in, once it has started.
  int? get chatId => _chatId;

  Future<void> stop() async {
    _session++;
    await _teardown();
    if (!isClosed) emit(state.copyWith(phase: VoicePhase.idle, interrupted: false, working: null));
  }

  void dismissProblem() => emit(state.copyWith(problem: null));

  /// Answers the read-back by sending "yes" or "no" as a typed turn (saying it works too).
  void answerConfirm({required bool yes}) {
    final c = state.confirm;
    final conn = _conn;
    if (c == null || c.status != VoiceConfirmStatus.pending || conn == null) return;
    conn.sendText(yes ? 'yes' : 'no');
    _heardAt = DateTime.now();
    _folioSounded = false;
    emit(state.copyWith(confirm: c.copyWith(yes ? VoiceConfirmStatus.confirmed : VoiceConfirmStatus.cancelled)));
  }

  void _onEvent(LiveEvent e) {
    if (isClosed) return;
    switch (e) {
      case LiveAudio(:final pcm):
        _player?.add(pcm);
        final heard = _heardAt;
        if (!_folioSounded && heard != null) {
          _folioSounded = true;
          emit(state.copyWith(latencies: [...state.latencies, DateTime.now().difference(heard)]));
        }
        if (state.phase != VoicePhase.speaking) emit(state.copyWith(phase: VoicePhase.speaking, interrupted: false));
        _watchPlayback();
      case LiveTranscript(:final you, :final text, :final isFinal):
        emit(
          state.copyWith(
            lines: _addLine(you: you, text: text, done: isFinal),
            working: you ? _keep : null,
          ),
        );
        if (you && isFinal) {
          _heardAt = DateTime.now();
          _folioSounded = false;
        }
      case LiveWorking(:final tool):
        emit(state.copyWith(working: tool));
      case LiveStep(:final text):
        emit(state.copyWith(steps: [...state.steps, VoiceStep(text, DateTime.now())], working: null));
      case LiveCard(:final card):
        emit(state.copyWith(card: card, working: null));
      case LiveConfirm(:final actionId, :final readBack):
        emit(
          state.copyWith(
            confirm: VoiceConfirm(actionId: actionId, readBack: readBack),
            working: null,
          ),
        );
      case LiveProposal(:final actionId, :final readBack):
        if (state.proposals.any((p) => p.actionId == actionId)) break;
        emit(
          state.copyWith(
            proposals: [
              ...state.proposals,
              ApprovalProposal(actionId: actionId, readBack: readBack),
            ],
            working: null,
          ),
        );
      case LiveInterrupted():
        _player?.stop();
        _interruptTimer?.cancel();
        emit(state.copyWith(phase: VoicePhase.listening, interrupted: true, lines: _closeFolioLine(), working: null));
        _interruptTimer = Timer(const Duration(milliseconds: 1500), () {
          if (!isClosed) emit(state.copyWith(interrupted: false));
        });
      case LiveTurnComplete():
        emit(state.copyWith(lines: _closeFolioLine(), working: null));
        _watchPlayback();
      case LiveError():
        unawaited(_teardown());
        emit(state.copyWith(phase: VoicePhase.idle, problem: VoiceProblem.unavailable, working: null));
    }
  }

  /// Back to "listening" once Folio's queued audio has played out.
  void _watchPlayback() {
    _speakTimer?.cancel();
    _speakTimer = Timer.periodic(const Duration(milliseconds: 150), (t) {
      if (isClosed || !(_player?.playing ?? false)) {
        t.cancel();
        if (!isClosed && state.phase == VoicePhase.speaking) emit(state.copyWith(phase: VoicePhase.listening));
      }
    });
  }

  /// Partial transcripts replace the open line of the same speaker; a final one closes it.
  List<VoiceLine> _addLine({required bool you, required String text, required bool done}) {
    final lines = [...state.lines];
    final open = lines.lastIndexWhere((l) => l.you == you && !l.done);
    if (open >= 0 && open == lines.length - 1) {
      // Gemini sends transcript fragments, then a final one that repeats the whole utterance:
      // a final that starts with what was built up replaces the line; anything else is appended.
      final built = lines[open].text;
      final whole = done && _norm(text).startsWith(_norm(built));
      lines[open] = VoiceLine(you: you, text: whole ? text.trim() : _join(built, text), done: done);
    } else if (text.trim().isNotEmpty) {
      if (open >= 0) lines[open] = VoiceLine(you: you, text: lines[open].text, done: true);
      lines.add(VoiceLine(you: you, text: text.trim(), done: done));
    }
    return lines;
  }

  static String _norm(String s) => s.replaceAll(RegExp(r'\s+'), ' ').trim();

  static String _join(String a, String b) {
    if (a.isEmpty) return b.trim();
    if (b.isEmpty) return a;
    final needsSpace = !a.endsWith(' ') && !b.startsWith(' ') && !RegExp(r'^[.,!?;:।]').hasMatch(b);
    return (a + (needsSpace ? ' ' : '') + b).replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  List<VoiceLine> _closeFolioLine() => [
    for (final l in state.lines)
      if (!l.you && !l.done) VoiceLine(you: false, text: l.text, done: true) else l,
  ];

  void _lost() {
    if (isClosed || !state.live) return;
    unawaited(_teardown());
    emit(state.copyWith(phase: VoicePhase.idle, problem: VoiceProblem.unavailable));
  }

  Future<void> _teardown() async {
    _speakTimer?.cancel();
    final micSub = _micSub, events = _events, conn = _conn;
    _micSub = null;
    _events = null;
    _conn = null;
    await micSub?.cancel();
    await _mic?.stop();
    await events?.cancel();
    _player?.stop();
    try {
      await conn?.close();
    } catch (_) {
      // Already closed.
    }
  }

  @override
  Future<void> close() async {
    _session++;
    _interruptTimer?.cancel();
    await _teardown();
    await _mic?.dispose();
    await _player?.dispose();
    return super.close();
  }
}
