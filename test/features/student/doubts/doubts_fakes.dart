import 'package:dio/dio.dart';

import '../pilo_home/pilo_fakes.dart';

export '../pilo_home/pilo_fakes.dart' show FakeFailure, PiloFakeServer, fakeApi, iso;

Map<String, Object?> doubtJson(
  int id, {
  String status = 'open',
  String kind = 'doubt',
  String text = 'Why is it 2 A?',
  Map<String, Object?>? where,
  List<String> piloNote = const [],
  int? piloChatId,
  DateTime? at,
  DateTime? answeredAt,
  List<Map<String, Object?>>? thread,
  int classId = 7,
}) => {
  'id': id,
  'kind': kind,
  'status': status,
  'student': {'id': 'u1', 'name': 'Aarav Shah', 'initials': 'AS'},
  'class': {'id': classId, 'name': '10 B', 'subject': 'Physics'},
  'where': where,
  'text': text,
  'language': 'en',
  'textEnglish': null,
  'piloNote': piloNote,
  'shareChat': false,
  'piloChatId': piloChatId,
  'messages': thread?.length ?? 0,
  'createdAt': iso(at ?? DateTime.now()),
  'lastMessageAt': iso(at ?? DateTime.now()),
  'answeredAt': answeredAt == null ? null : iso(answeredAt),
  'thread': ?thread,
  if (thread != null) 'chat': <Object?>[],
};

Map<String, Object?> whereJson({int assignmentId = 11, int questionId = 31, int position = 3, String title = "Ohm's law practice", String question = 'Find the current.'}) => {
  'assignmentId': assignmentId,
  'assignmentTitle': title,
  'questionId': questionId,
  'position': position,
  'questionText': question,
};

Map<String, Object?> messageJson(int id, String text, {String role = 'teacher', String name = 'Ms Meera Iyer', String initials = 'MI'}) => {
  'id': id,
  'author': {'id': role == 'teacher' ? 't1' : 'u1', 'name': name, 'initials': initials},
  'role': role,
  'text': text,
  'createdAt': iso(DateTime.now()),
};

/// Four doubts: answered (from a question, with Pilo's note), waiting (no reply), in class, and solved.
PiloFakeServer standardDoubtsServer() {
  final now = DateTime.now();
  final server = PiloFakeServer();
  final reply = messageJson(50, 'Divide both sides by R: I = V / R.');
  final detail = <int, Map<String, Object?>>{
    1: doubtJson(
      1,
      status: 'answered',
      text: 'I got 0.5 A but the key says 2 A.',
      where: whereJson(),
      piloNote: ['Found the total resistance correctly', 'Divides R by V'],
      piloChatId: 9,
      at: now,
      answeredAt: now,
      thread: [reply],
    ),
    2: doubtJson(2, text: 'Why do birds on a wire not get a shock?', at: now.subtract(const Duration(hours: 2)), thread: []),
    3: doubtJson(3, status: 'in_class', text: 'Concave lens sign?', at: now.subtract(const Duration(days: 1)), thread: [messageJson(51, 'Going over this in class.')]),
    4: doubtJson(4, status: 'solved', text: 'How do I factorise?', at: now.subtract(const Duration(days: 3)), thread: []),
  };
  server.on(
    'GET /me/doubts',
    (_) => [
      for (final d in detail.values)
        {...d}
          ..remove('thread')
          ..remove('chat'),
    ],
  );
  for (final e in detail.entries) {
    server.on('GET /doubts/${e.key}', (_) => e.value);
    server.on('POST /doubts/${e.key}/solve', (_) => null);
    server.on('POST /doubts/${e.key}/withdraw', (_) => null);
    server.on('POST /doubts/${e.key}/messages', (o) => null);
  }
  server.on(
    'GET /classes',
    (_) => [
      {
        'id': 7,
        'name': '10 B',
        'subject': 'Physics',
        'teacherName': 'Ms Iyer',
        'teacher': {'id': 't1', 'name': 'Ms Meera Iyer', 'initials': 'MI'},
      },
    ],
  );
  return server;
}

/// The body sent with a request, as a map.
Map<String, Object?> body(RequestOptions o) => Map<String, Object?>.from(o.data as Map);
