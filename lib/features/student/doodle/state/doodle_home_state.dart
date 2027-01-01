import 'package:tarklo/api/api.dart';

import 'doodle_home_logic.dart';

enum DoodleLoad { loading, loaded, error }

/// Something the student asked for that needs the Doodle service.
enum DoodleNotice {
  /// A photo of their working.
  photo,

  /// Talking instead of typing.
  voice,
}

/// One line in the open chat. [pending] while the student's message is on its way;
/// [streaming] while Doodle's reply is still arriving.
class DoodleLine {
  const DoodleLine({required this.id, required this.role, required this.text, required this.at, this.hint, this.pending = false, this.streaming = false});

  factory DoodleLine.of(DoodleMessage m) => DoodleLine(id: m.id, role: m.role, text: m.text, at: m.createdAt, hint: m.hint);

  final int id;
  final DoodleRole role;
  final String text;
  final DateTime at;

  /// Which hint a Doodle line is (1, 2, …).
  final int? hint;
  final bool pending;
  final bool streaming;

  DoodleLine withText(String text) => DoodleLine(id: id, role: role, text: text, at: at, hint: hint, pending: pending, streaming: streaming);
}

/// Doodle suggested asking the teacher, and where that stands.
enum EscalationStatus { offered, sending, sent, failed }

class DoodleEscalation {
  const DoodleEscalation({required this.summary, required this.chatId, this.status = EscalationStatus.offered});

  final String summary;
  final int chatId;
  final EscalationStatus status;

  DoodleEscalation copyWith({EscalationStatus? status}) => DoodleEscalation(summary: summary, chatId: chatId, status: status ?? this.status);
}

const _keep = Object();

class DoodleHomeState {
  const DoodleHomeState({
    this.chatsStatus = DoodleLoad.loading,
    this.chats = const [],
    this.chatsError,
    this.selectedChatId,
    this.threadStatus = DoodleLoad.loaded,
    this.threadError,
    this.lines = const [],
    this.sending = false,
    this.sendError,
    this.notice,
    this.escalation,
    this.contextStatus = DoodleLoad.loading,
    this.today,
    this.assignments = const [],
  });

  final DoodleLoad chatsStatus;
  final List<DoodleChat> chats;
  final String? chatsError;

  /// The open chat; null is a new chat (the hello screen until the first message).
  final int? selectedChatId;
  final DoodleLoad threadStatus;
  final String? threadError;
  final List<DoodleLine> lines;

  final bool sending;
  final String? sendError;
  final DoodleNotice? notice;

  /// Doodle thinks the teacher should see this (the student decides).
  final DoodleEscalation? escalation;

  /// The student's day and homework, for suggestions and practice sets.
  final DoodleLoad contextStatus;
  final TodayStudent? today;
  final List<StudentAssignment> assignments;

  DoodleChat? get current {
    for (final c in chats) {
      if (c.id == selectedChatId) return c;
    }
    return null;
  }

  /// Doodle's turn is due: the last stored message is the student's and no reply came (Doodle
  /// couldn't answer), so the screen shows it waiting with the not-connected line.
  bool get doodleTurn => !sending && lines.isNotEmpty && lines.last.role == DoodleRole.student && !lines.last.pending;

  List<DoodleSuggestion> get suggestions => buildSuggestions(today: today, assignments: assignments);

  List<StudentAssignment> get practice => practiceSets(assignments);

  String get firstName => today?.firstName.trim() ?? '';

  DoodleHomeState copyWith({
    DoodleLoad? chatsStatus,
    List<DoodleChat>? chats,
    Object? chatsError = _keep,
    Object? selectedChatId = _keep,
    DoodleLoad? threadStatus,
    Object? threadError = _keep,
    List<DoodleLine>? lines,
    bool? sending,
    Object? sendError = _keep,
    Object? notice = _keep,
    Object? escalation = _keep,
    DoodleLoad? contextStatus,
    Object? today = _keep,
    List<StudentAssignment>? assignments,
  }) => DoodleHomeState(
    chatsStatus: chatsStatus ?? this.chatsStatus,
    chats: chats ?? this.chats,
    chatsError: chatsError == _keep ? this.chatsError : chatsError as String?,
    selectedChatId: selectedChatId == _keep ? this.selectedChatId : selectedChatId as int?,
    threadStatus: threadStatus ?? this.threadStatus,
    threadError: threadError == _keep ? this.threadError : threadError as String?,
    lines: lines ?? this.lines,
    sending: sending ?? this.sending,
    sendError: sendError == _keep ? this.sendError : sendError as String?,
    notice: notice == _keep ? this.notice : notice as DoodleNotice?,
    escalation: escalation == _keep ? this.escalation : escalation as DoodleEscalation?,
    contextStatus: contextStatus ?? this.contextStatus,
    today: today == _keep ? this.today : today as TodayStudent?,
    assignments: assignments ?? this.assignments,
  );
}
