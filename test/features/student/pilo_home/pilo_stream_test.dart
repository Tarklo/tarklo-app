import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/features/student/pilo/state/pilo_home_cubit.dart';
import 'package:tarklo/features/student/pilo/state/pilo_home_state.dart';

import 'pilo_fakes.dart';

String sse(String event, Object data) => 'event: $event\ndata: ${jsonEncode(data)}\n\n';

ResponseBody sseBody(List<String> chunks) => ResponseBody(Stream.fromIterable([for (final c in chunks) Uint8List.fromList(utf8.encode(c))]), 200);

void main() {
  test('Pilo’s hint streams into the chat and lands as the saved message', () async {
    final server = standardPiloServer()
      ..on(
        'POST /pilo/chats/2/messages/stream',
        (o) => sseBody([
          sse('message', piloMessageJson(300, (o.data as Map)['text'] as String)),
          sse('token', {'text': 'Think about '}),
          sse('token', {'text': 'what bends.'}),
          sse('done', piloMessageJson(301, 'Think about what bends.', role: 'pilo', hint: 1)),
        ]),
      );
    final cubit = PiloHomeCubit(api: fakeApi(server));
    await cubit.load(chatId: 2);
    final drafts = <String>[];
    final sub = cubit.stream.listen((s) {
      final l = s.lines.where((l) => l.streaming).firstOrNull;
      if (l != null) drafts.add(l.text);
    });
    expect(await cubit.send('Why does light bend?'), isTrue);
    await sub.cancel();
    expect(drafts, ['Think about ', 'Think about what bends.']);
    final lines = cubit.state.lines;
    expect(lines.map((l) => (l.id, l.text)), [(300, 'Why does light bend?'), (301, 'Think about what bends.')]);
    expect(lines.last.hint, 1);
    expect(cubit.state.sending, isFalse);
    expect(cubit.state.piloTurn, isFalse);
    await cubit.close();
  });

  test('when Pilo can’t answer, its turn shows the not-connected line', () async {
    final server = standardPiloServer()
      ..on('POST /pilo/chats/2/messages/stream', (o) => sseBody([sse('message', piloMessageJson(310, 'hi')), sse('error', {'code': 'ai_unavailable'})]));
    final cubit = PiloHomeCubit(api: fakeApi(server));
    await cubit.load(chatId: 2);
    expect(await cubit.send('hi'), isTrue);
    expect(cubit.state.piloTurn, isTrue);
    await cubit.close();
  });

  test('an escalation is offered; sending it makes a doubt with the chat, in the only class', () async {
    final server = standardPiloServer()
      ..on(
        'POST /pilo/chats/2/messages/stream',
        (o) => sseBody([
          sse('message', piloMessageJson(320, 'still stuck')),
          sse('escalation', {'summary': 'Aarav is stuck on why light bends towards the normal.'}),
          sse('done', piloMessageJson(321, 'Your teacher can explain this best.', role: 'pilo')),
        ]),
      )
      ..on('POST /doubts', (o) => {'id': 55, 'kind': 'doubt', 'status': 'open', 'text': (o.data as Map)['text']});
    final cubit = PiloHomeCubit(api: fakeApi(server));
    await cubit.load(chatId: 2);
    await cubit.send('still stuck');
    final e = cubit.state.escalation!;
    expect(e.status, EscalationStatus.offered);
    expect(cubit.escalationClassId(2), 7);
    expect(await cubit.sendEscalation(), isTrue);
    expect(cubit.state.escalation!.status, EscalationStatus.sent);
    final body = server.sent('POST /doubts').single.data as Map;
    expect(body['classId'], 7);
    expect(body['piloChatId'], 2);
    expect(body['shareChat'], isTrue);
    expect(body['text'], 'Aarav is stuck on why light bends towards the normal.');
    await cubit.close();
  });
}
