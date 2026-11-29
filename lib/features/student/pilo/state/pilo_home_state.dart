import 'package:tarklo/api/api.dart';

import 'pilo_home_logic.dart';

enum PiloLoad { loading, loaded, error }

/// Something the student asked for that needs the Pilo service.
enum PiloNotice {
  /// A photo of their working.
  photo,

  /// Talking instead of typing.
  voice,
}

/// One line in the open chat. [pending] while the student's message is on its way;
/// [streaming] while Pilo's reply is still arriving.
class PiloLine {
  const PiloLine({required this.id, required this.role, required this.text, required this.at, this.hint, this.pending = false, this.streaming = false});

  factory PiloLine.of(PiloMessage m) => PiloLine(id: m.id, role: m.role, text: m.text, at: m.createdAt, hint: m.hint);

  final int id;
  final PiloRole role;
  final String text;
  final DateTime at;

  /// Which hint a Pilo line is (1, 2, …).
  final int? hint;
  final bool pending;
  final bool streaming;

  PiloLine withText(String text) => PiloLine(id: id, role: role, text: text, at: at, hint: hint, pending: pending, streaming: streaming);
}

/// Pilo suggested asking the teacher, and where that stands.
enum EscalationStatus { offered, sending, sent, failed }

class PiloEscalation {
  const PiloEscalation({required this.summary, required this.chatId, this.status = EscalationStatus.offered});

  final String summary;
  final int chatId;
  final EscalationStatus status;

  PiloEscalation copyWith({EscalationStatus? status}) => PiloEscalation(summary: summary, chatId: chatId, status: status ?? this.status);
}

const _keep = Object();

class PiloHomeState {
  const PiloHomeState({
    this.chatsStatus = PiloLoad.loading,
    this.chats = const [],
    this.chatsError,
    this.selectedChatId,
    this.threadStatus = PiloLoad.loaded,
    this.threadError,
    this.lines = const [],
    this.sending = false,
    this.sendError,
    this.notice,
    this.escalation,
    this.contextStatus = PiloLoad.loading,
    this.today,
    this.assignments = const [],
  });

  final PiloLoad chatsStatus;
  final List<PiloChat> chats;
  final String? chatsError;

  /// The open chat; null is a new chat (the hello screen until the first message).
  final int? selectedChatId;
  final PiloLoad threadStatus;
  final String? threadError;
  final List<PiloLine> lines;

  final bool sending;
  final String? sendError;
  final PiloNotice? notice;

  /// Pilo thinks the teacher should see this (the student decides).
  final PiloEscalation? escalation;

  /// The student's day and homework, for suggestions and practice sets.
  final PiloLoad contextStatus;
  final TodayStudent? today;
  final List<StudentAssignment> assignments;

  PiloChat? get current {
    for (final c in chats) {
      if (c.id == selectedChatId) return c;
    }
    return null;
  }

  /// Pilo's turn is due: the last stored message is the student's and no reply came (Pilo
  /// couldn't answer), so the screen shows it waiting with the not-connected line.
  bool get piloTurn => !sending && lines.isNotEmpty && lines.last.role == PiloRole.student && !lines.last.pending;

  List<PiloSuggestion> get suggestions => buildSuggestions(today: today, assignments: assignments);

  List<StudentAssignment> get practice => practiceSets(assignments);

  String get firstName => today?.firstName.trim() ?? '';

  PiloHomeState copyWith({
    PiloLoad? chatsStatus,
    List<PiloChat>? chats,
    Object? chatsError = _keep,
    Object? selectedChatId = _keep,
    PiloLoad? threadStatus,
    Object? threadError = _keep,
    List<PiloLine>? lines,
    bool? sending,
    Object? sendError = _keep,
    Object? notice = _keep,
    Object? escalation = _keep,
    PiloLoad? contextStatus,
    Object? today = _keep,
    List<StudentAssignment>? assignments,
  }) => PiloHomeState(
    chatsStatus: chatsStatus ?? this.chatsStatus,
    chats: chats ?? this.chats,
    chatsError: chatsError == _keep ? this.chatsError : chatsError as String?,
    selectedChatId: selectedChatId == _keep ? this.selectedChatId : selectedChatId as int?,
    threadStatus: threadStatus ?? this.threadStatus,
    threadError: threadError == _keep ? this.threadError : threadError as String?,
    lines: lines ?? this.lines,
    sending: sending ?? this.sending,
    sendError: sendError == _keep ? this.sendError : sendError as String?,
    notice: notice == _keep ? this.notice : notice as PiloNotice?,
    escalation: escalation == _keep ? this.escalation : escalation as PiloEscalation?,
    contextStatus: contextStatus ?? this.contextStatus,
    today: today == _keep ? this.today : today as TodayStudent?,
    assignments: assignments ?? this.assignments,
  );
}
