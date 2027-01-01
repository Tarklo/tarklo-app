// Plain logic for the Folio screen: thread items, chat grouping, greeting suggestions,
// card item parsing and document formatting. No widgets here, so it is easy to test.

import 'package:tarklo/api/api.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../../ui/tk_ai.dart' show MascotState;

/// What Folio is doing in the open chat. Drives the header mascot and the composer.
enum FolioPhase {
  /// Free. Mascot `ready`.
  idle,

  /// The teacher's message is on its way and Folio is reading. Mascot `processing`.
  processing,

  /// A reply is arriving. Mascot `working`.
  working,

  /// A reply landed. One shot, back to [idle] after 1.6 s. Mascot `done`.
  done,

  /// Folio can't answer (the AI service isn't reachable); the teacher decides what next. Mascot `waiting`.
  waiting;

  MascotState get mascot => switch (this) {
    idle => MascotState.ready,
    processing => MascotState.processing,
    working => MascotState.working,
    done => MascotState.done,
    waiting => MascotState.waiting,
  };

  /// The line under "Folio" in the header.
  String get label => switch (this) {
    idle => t.folio.status.ready,
    processing => t.folio.status.reading,
    working => t.folio.status.writing,
    done => t.folio.status.done,
    waiting => t.folio.status.notConnected,
  };

  /// Waiting on the server or on a reply: the send button becomes Stop.
  bool get busy => this == processing || this == working;
}

enum SendStatus { sending, sent, failed, stopped }

/// One row in the conversation.
sealed class ThreadItem {
  const ThreadItem(this.key);

  /// Stable across optimistic → saved, so the row keeps its state and doesn't re-animate.
  final String key;
}

/// The teacher's message: optimistic while [status] is [SendStatus.sending].
class TeacherItem extends ThreadItem {
  const TeacherItem({required String key, required this.text, this.message, this.status = SendStatus.sent, this.error}) : super(key);

  final String text;

  /// The saved message, once the server has it.
  final ChatMessage? message;
  final SendStatus status;
  final String? error;

  TeacherItem copyWith({ChatMessage? message, SendStatus? status, String? error}) =>
      TeacherItem(key: key, text: text, message: message ?? this.message, status: status ?? this.status, error: error);
}

/// A saved reply from Folio. [key] stays the streaming row's key when a streamed reply lands,
/// so the row doesn't re-animate.
class FolioItem extends ThreadItem {
  FolioItem(this.message, {String? key}) : super(key ?? 'm${message.id}');

  final ChatMessage message;
}

enum ReplyStatus {
  /// Tokens are arriving.
  streaming,

  /// The teacher pressed Stop.
  stopped,

  /// The connection dropped before the reply finished. The server still saves it.
  cutOff,

  /// Folio couldn't finish the reply.
  failed,
}

/// Folio's reply while it is being written: text grows token by token, steps and the card
/// arrive as Folio works. Replaced by a [FolioItem] when the saved reply lands.
class StreamingItem extends ThreadItem {
  const StreamingItem({required String key, this.text = '', this.steps = const [], this.card, this.status = ReplyStatus.streaming}) : super(key);

  final String text;
  final List<String> steps;
  final ChatCard? card;
  final ReplyStatus status;

  bool get isEmpty => text.trim().isEmpty && steps.isEmpty && card == null;

  StreamingItem copyWith({String? text, List<String>? steps, ChatCard? card, ReplyStatus? status}) =>
      StreamingItem(key: key, text: text ?? this.text, steps: steps ?? this.steps, card: card ?? this.card, status: status ?? this.status);
}

enum ConfirmStatus { pending, confirmed, cancelled }

/// A change Folio read back and is waiting on: nothing happens until the teacher says yes.
class ConfirmItem extends ThreadItem {
  const ConfirmItem({required String key, required this.actionId, required this.readBack, this.status = ConfirmStatus.pending}) : super(key);

  final String actionId;
  final String readBack;
  final ConfirmStatus status;

  ConfirmItem copyWith({ConfirmStatus? status}) => ConfirmItem(key: key, actionId: actionId, readBack: readBack, status: status ?? this.status);
}

/// "Folio isn't connected yet": shown in place of a reply, never saved.
class NoticeItem extends ThreadItem {
  const NoticeItem(super.key);
}

/// Builds the rows for a saved thread. A thread that ends on the teacher's message
/// (Folio never answered) ends with the not-connected notice.
List<ThreadItem> itemsFromMessages(List<ChatMessage> messages) {
  final items = <ThreadItem>[
    for (final m in messages)
      if (m.role == ChatRole.teacher) TeacherItem(key: 'm${m.id}', text: m.text, message: m) else FolioItem(m),
  ];
  if (messages.isNotEmpty && messages.last.role == ChatRole.teacher) items.add(NoticeItem('n${messages.last.id}'));
  return items;
}

// ---------------------------------------------------------------------------
// Chats
// ---------------------------------------------------------------------------

/// How long ago a chat was last active, in the order the list shows them.
enum ChatAge {
  today,
  yesterday,
  thisWeek,
  earlier;

  /// The heading over the group, in the language showing now.
  String get label => switch (this) {
    today => t.folio.chats.groups.today,
    yesterday => t.folio.chats.groups.yesterday,
    thisWeek => t.folio.chats.groups.thisWeek,
    earlier => t.folio.chats.groups.earlier,
  };
}

class ChatGroup {
  const ChatGroup(this.age, this.chats);

  final ChatAge age;
  final List<ChatSummary> chats;

  String get label => age.label;
}

/// Which group a chat last active at [at] falls in. Weeks start on Monday.
ChatAge chatGroupFor(DateTime at, DateTime now) {
  final today = DateTime.utc(now.year, now.month, now.day);
  final day = DateTime.utc(at.year, at.month, at.day);
  final diff = today.difference(day).inDays;
  if (diff <= 0) return ChatAge.today;
  if (diff == 1) return ChatAge.yesterday;
  final monday = today.subtract(Duration(days: today.weekday - 1));
  return day.isBefore(monday) ? ChatAge.earlier : ChatAge.thisWeek;
}

/// Groups chats (latest first) into Today / Yesterday / This week / Earlier, skipping empty groups.
List<ChatGroup> groupChats(List<ChatSummary> chats, {required DateTime now}) {
  final sorted = [...chats]..sort((a, b) => b.lastMessageAt.compareTo(a.lastMessageAt));
  final byAge = <ChatAge, List<ChatSummary>>{};
  for (final c in sorted) {
    byAge.putIfAbsent(chatGroupFor(c.lastMessageAt, now), () => []).add(c);
  }
  return [
    for (final age in ChatAge.values)
      if (byAge[age] != null) ChatGroup(age, byAge[age]!),
  ];
}

/// The title the server gives a chat that has no message yet (a wire value, not shown as is).
const newChatTitle = 'New chat'; // i18n-ignore

/// A chat's title as shown: the server's default "New chat" in the language showing now.
String chatTitleText(String title) => title == newChatTitle ? t.folio.chats.newChat : title;

/// The title the server gives a chat from its first message: the first 60 characters.
String titleFromMessage(String text) {
  final flat = text.trim().replaceAll(RegExp(r'\s+'), ' ');
  final runes = flat.runes.toList();
  return runes.length <= 60 ? flat : String.fromCharCodes(runes.take(60)).trimRight();
}

/// One line of a message for the chat list.
String previewOf(String text) => text.trim().replaceAll(RegExp(r'\s+'), ' ');

bool sameChip(ContextChip a, ContextChip b) => a.kind == b.kind && a.id == b.id;

// ---------------------------------------------------------------------------
// Documents
// ---------------------------------------------------------------------------

/// "820 B", "320 KB", "2.4 MB".
String formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  const kb = 1024, mb = 1024 * 1024, gb = 1024 * 1024 * 1024;
  if (bytes < mb) return '${(bytes / kb).round()} KB';
  if (bytes < gb) return '${_oneDecimal(bytes / mb)} MB';
  return '${_oneDecimal(bytes / gb)} GB';
}

String _oneDecimal(double v) {
  final s = v.toStringAsFixed(1);
  return s.endsWith('.0') ? s.substring(0, s.length - 2) : s;
}

const uploadExtensions = ['pdf', 'doc', 'docx', 'ppt', 'pptx', 'txt', 'md', 'csv', 'xls', 'xlsx', 'png', 'jpg', 'jpeg'];

/// The MIME type for a file name, from its extension.
String mimeTypeFor(String name) {
  final dot = name.lastIndexOf('.');
  final ext = dot < 0 ? '' : name.substring(dot + 1).toLowerCase();
  return switch (ext) {
    'pdf' => 'application/pdf',
    'doc' => 'application/msword',
    'docx' => 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'ppt' => 'application/vnd.ms-powerpoint',
    'pptx' => 'application/vnd.openxmlformats-officedocument.presentationml.presentation',
    'xls' => 'application/vnd.ms-excel',
    'xlsx' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    'csv' => 'text/csv',
    'txt' => 'text/plain',
    'md' => 'text/markdown',
    'png' => 'image/png',
    'jpg' || 'jpeg' => 'image/jpeg',
    _ => 'application/octet-stream',
  };
}

/// The document a source chip points at ("NCERT Physics Ch 10 · Light · p. 164"), if any.
FolioDocument? documentForSource(String source, List<FolioDocument> docs) {
  final name = source.split(' · p.').first.trim().toLowerCase();
  for (final d in docs) {
    if (d.name.trim().toLowerCase() == name) return d;
  }
  return null;
}

// ---------------------------------------------------------------------------
// Result cards. The Folio service fills `card.items`; read them leniently.
// ---------------------------------------------------------------------------

typedef JsonMap = Map<String, dynamic>;

String _str(JsonMap j, List<String> keys) {
  for (final k in keys) {
    final v = j[k];
    if (v != null && v.toString().trim().isNotEmpty) return v.toString().trim();
  }
  return '';
}

int? _int(JsonMap j, List<String> keys) {
  for (final k in keys) {
    final v = j[k];
    if (v is num) return v.toInt();
    if (v is String && int.tryParse(v) != null) return int.parse(v);
  }
  return null;
}

num? _num(JsonMap j, List<String> keys) {
  for (final k in keys) {
    final v = j[k];
    if (v is num) return v;
    if (v is String && num.tryParse(v) != null) return num.parse(v);
  }
  return null;
}

JsonMap _map(Object? v) => v is Map ? Map<String, dynamic>.from(v) : const {};

/// A question Folio drafted or picked: number, text, difficulty and marks.
class QuestionCardItem {
  const QuestionCardItem({required this.number, required this.text, this.points, this.difficulty = '', this.type = ''});

  factory QuestionCardItem.fromJson(JsonMap j, int index) => QuestionCardItem(
    number: _int(j, ['number', 'position']) ?? index + 1,
    text: _str(j, ['text', 'question', 'title']),
    points: _num(j, ['points', 'marks']),
    difficulty: Difficulty.fromWire(j['difficulty']).wire,
    type: _str(j, ['type']).toLowerCase(),
  );

  final int number;
  final String text;
  final num? points;

  /// easy, medium, hard or "".
  final String difficulty;

  /// mcq, msq, nat, subjective or "".
  final String type;
}

/// A student Folio points at, with the lines that say why.
class StudentCardItem {
  const StudentCardItem({required this.id, required this.name, required this.initials, this.classId, this.lines = const []});

  factory StudentCardItem.fromJson(JsonMap j) {
    final student = _map(j['student']);
    final name = _str(j, ['name']).isNotEmpty ? _str(j, ['name']) : _str(student, ['name']);
    final initials = _str(j, ['initials']).isNotEmpty ? _str(j, ['initials']) : _str(student, ['initials']);
    final lines = j['lines'] is List
        ? [
            for (final l in j['lines'] as List)
              if (l != null && l.toString().trim().isNotEmpty) l.toString().trim(),
          ]
        : [
            for (final k in ['summary', 'detail', 'note'])
              if (_str(j, [k]).isNotEmpty) _str(j, [k]),
          ];
    return StudentCardItem(
      id: _str(j, ['studentId', 'id']).isNotEmpty ? _str(j, ['studentId', 'id']) : _str(student, ['id']),
      name: name,
      initials: initials.isNotEmpty ? initials : initialsOf(name),
      classId: _int(j, ['classId']),
      lines: lines,
    );
  }

  final String id;
  final String name;
  final String initials;
  final int? classId;
  final List<String> lines;

  /// The student report route, when Folio said which class.
  String? get reportLink => id.isEmpty || classId == null ? null : '/reports?class=$classId&student=${Uri.encodeQueryComponent(id)}';
}

/// One step of a lesson plan: a time span and what happens.
class PlanCardItem {
  const PlanCardItem({required this.time, required this.text});

  factory PlanCardItem.fromJson(JsonMap j) => PlanCardItem(time: _str(j, ['time', 'at', 'when', 'minutes', 'label']), text: _str(j, ['text', 'title', 'activity', 'detail']));

  final String time;
  final String text;
}

/// "Kabir Mehta" → "KM"; one word → its first two letters.
String initialsOf(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
  return (parts.first[0] + parts.last[0]).toUpperCase();
}

// ---------------------------------------------------------------------------
// Greeting suggestions, from the teacher's own day
// ---------------------------------------------------------------------------

enum SuggestionKind { test, mark, plan, student }

/// A card on the new-chat greeting. Choosing it fills the composer and adds [chip] as context.
class FolioSuggestion {
  const FolioSuggestion({required this.kind, required this.text, required this.sub, this.chip});

  final SuggestionKind kind;
  final String text;
  final String sub;
  final ContextChip? chip;
}

/// Four starters built from Today (what's waiting, tomorrow's lessons, who needs help) and the
/// teacher's classes; each falls back to a general one when there's nothing to point at.
List<FolioSuggestion> buildSuggestions({HomeToday? today, List<ClassSummary> classes = const []}) {
  final needs = today?.needsYou;
  final next = today?.nextUp;
  final session = today == null || today.tomorrow.sessions.isEmpty ? null : today.tomorrow.sessions.first;
  final cls = classes.isEmpty ? null : classes.first;
  ContextChip classChip(int id, String name) => ContextChip(kind: ContextChipKind.classroom, id: '$id', label: name);

  final g = t.folio.greeting.suggest;
  final test = needs != null
      ? FolioSuggestion(
          kind: SuggestionKind.test,
          text: g.testChapter(chapter: needs.chapter, className: needs.className),
          sub: g.testSub,
          chip: classChip(needs.classId, needs.className),
        )
      : cls != null
      ? FolioSuggestion(
          kind: SuggestionKind.test,
          text: g.testClass(name: cls.name),
          sub: g.testSub,
          chip: classChip(cls.id, cls.name),
        )
      : FolioSuggestion(kind: SuggestionKind.test, text: g.testAny, sub: g.testSub);

  final mark = next != null
      ? FolioSuggestion(
          kind: SuggestionKind.mark,
          text: g.mark(title: next.title),
          sub: next.writtenToMark > 0 ? g.markWritten(n: next.writtenToMark) : g.markCount(n: next.toMark, className: next.className),
          chip: ContextChip(kind: ContextChipKind.assignment, id: '${next.assignmentId}', label: next.title),
        )
      : FolioSuggestion(kind: SuggestionKind.mark, text: g.markScheme, sub: g.markSchemeSub);

  final plan = session != null
      ? FolioSuggestion(
          kind: SuggestionKind.plan,
          text: g.plan(title: session.title),
          sub: g.planMinutes(minutes: session.durationMinutes),
          chip: classChip(session.classId, session.className),
        )
      : FolioSuggestion(kind: SuggestionKind.plan, text: g.planAny, sub: g.planAnySub);

  final student = needs != null && needs.students.isNotEmpty
      ? FolioSuggestion(
          kind: SuggestionKind.student,
          text: g.student(name: needs.students.first.name.split(' ').first, chapter: needs.chapter),
          sub: g.studentSub,
          chip: ContextChip(kind: ContextChipKind.student, id: needs.students.first.id, label: needs.students.first.name),
        )
      : FolioSuggestion(kind: SuggestionKind.student, text: g.studentAny, sub: g.studentAnySub);

  return [test, mark, plan, student];
}
