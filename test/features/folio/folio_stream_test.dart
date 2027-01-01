import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/features/folio/state/folio_cubit.dart';
import 'package:tarklo/features/folio/state/folio_models.dart';

import 'folio_fakes.dart';

FolioCubit cubitOn(FolioFakeServer server) => FolioCubit(api: folioApi(server), processingHold: Duration.zero, undoWindow: const Duration(milliseconds: 30));

void main() {
  group('streamed replies', () {
    test('the reply grows token by token, with steps and the card, then lands as the saved message', () async {
      final server = standardServer()
        ..on(
          'POST /folio/chats/2/messages/stream',
          (o) => sseBody([
            sse('message', messageJson(500, (o.data as Map)['text'] as String)),
            sse('step', {'text': 'Looked at 10 B marks'}),
            sse('token', {'text': 'Most of '}),
            sse('token', {'text': '10 B did '}),
            sse('token', {'text': 'well.'}),
            sse('card', {
              'kind': 'plan',
              'items': [
                {'time': '0–5', 'text': 'Recap'},
              ],
            }),
            sse('done', messageJson(501, 'Most of 10 B did well.', role: 'folio', steps: ['Looked at 10 B marks'])),
          ], gap: const Duration(milliseconds: 2)),
        );
      final cubit = cubitOn(server);
      await cubit.load(chatId: 2);
      final texts = <String>[];
      final phases = <FolioPhase>[];
      final sub = cubit.stream.listen((s) {
        phases.add(s.phase);
        final r = s.items.whereType<StreamingItem>().firstOrNull;
        if (r != null && (texts.isEmpty || texts.last != r.text)) texts.add(r.text);
      });
      await cubit.send('How did 10 B do?');
      await sub.cancel();

      expect(texts, ['', 'Most of ', 'Most of 10 B did ', 'Most of 10 B did well.']);
      expect(phases, containsAllInOrder([FolioPhase.processing, FolioPhase.working]));
      final items = cubit.state.items;
      expect(items.map((i) => i.runtimeType), [TeacherItem, FolioItem]);
      final teacher = items.first as TeacherItem;
      expect((teacher.status, teacher.message?.id), (SendStatus.sent, 500));
      final reply = items.last as FolioItem;
      expect(reply.message.id, 501);
      expect(reply.key, startsWith('r'), reason: 'keeps the streaming row key so it does not re-animate');
      expect(server.sent('POST /folio/chats/2/messages/stream').single.data, {'text': 'How did 10 B do?'});
      expect(server.sent('POST /folio/chats/2/messages'), isEmpty);
      await cubit.close();
    });

    test('a read-back waits for the teacher; Confirm sends "yes"', () async {
      final server = standardServer();
      var turn = 0;
      server.on('POST /folio/chats/2/messages/stream', (o) {
        final text = (o.data as Map)['text'] as String;
        turn++;
        return sseBody([
          sse('message', messageJson(600 + turn, text)),
          if (turn == 1) ...[
            sse('token', {'text': 'I will make the test.'}),
            sse('needs_confirmation', {'actionId': 'a1', 'readBack': 'A 5 question test for 9B, due tomorrow.'}),
            sse('done', messageJson(700, 'I will make the test.', role: 'folio')),
          ] else ...[
            sse('token', {'text': 'Done, it is released.'}),
            sse('done', messageJson(701, 'Done, it is released.', role: 'folio')),
          ],
        ]);
      });
      final cubit = cubitOn(server);
      await cubit.load(chatId: 2);
      await cubit.send('Make a test for 9B');
      final confirm = cubit.state.items.whereType<ConfirmItem>().single;
      expect(confirm.readBack, 'A 5 question test for 9B, due tomorrow.');
      expect(confirm.status, ConfirmStatus.pending);
      await Future<void>.delayed(const Duration(milliseconds: 2300));
      await cubit.answerConfirmation(confirm.key, yes: true);
      expect(cubit.state.items.whereType<ConfirmItem>().single.status, ConfirmStatus.confirmed);
      expect(server.sent('POST /folio/chats/2/messages/stream').map((r) => (r.data as Map)['text']), ['Make a test for 9B', 'yes']);
      expect(cubit.state.items.last, isA<FolioItem>());
      await cubit.close();
    });

    test('ai_unavailable shows the not-connected notice, never a reply', () async {
      final server = standardServer()
        ..on(
          'POST /folio/chats/2/messages/stream',
          (o) => sseBody([
            sse('message', messageJson(800, 'hi')),
            sse('error', {'code': 'ai_unavailable', 'message': 'down'}),
          ]),
        );
      final cubit = cubitOn(server);
      await cubit.load(chatId: 2);
      await cubit.send('hi');
      expect(cubit.state.items.map((i) => i.runtimeType), [TeacherItem, NoticeItem]);
      expect(cubit.state.phase, FolioPhase.waiting);
      await cubit.close();
    });

    test('a connection dropped mid-reply keeps what arrived, marked cut off', () async {
      final server = standardServer()
        ..on(
          'POST /folio/chats/2/messages/stream',
          (o) => sseBody([
            sse('message', messageJson(900, 'hi')),
            sse('token', {'text': 'Half a'}),
          ]),
        );
      final cubit = cubitOn(server);
      await cubit.load(chatId: 2);
      await cubit.send('hi');
      final r = cubit.state.items.last as StreamingItem;
      expect((r.text, r.status), ('Half a', ReplyStatus.cutOff));
      expect(cubit.state.phase, FolioPhase.idle);
      await cubit.close();
    });

    test('Stop cancels the stream mid-reply and keeps what arrived', () async {
      final server = standardServer()
        ..on(
          'POST /folio/chats/2/messages/stream',
          (o) => sseBody([
            sse('message', messageJson(950, 'hi')),
            for (var i = 0; i < 50; i++) sse('token', {'text': 'w$i '}),
            sse('done', messageJson(951, 'never', role: 'folio')),
          ], gap: const Duration(milliseconds: 10)),
        );
      final cubit = cubitOn(server);
      await cubit.load(chatId: 2);
      final sending = cubit.send('hi');
      await Future<void>.delayed(const Duration(milliseconds: 80));
      expect(cubit.state.phase, FolioPhase.working);
      cubit.stop();
      await sending;
      final r = cubit.state.items.whereType<StreamingItem>().single;
      expect(r.status, ReplyStatus.stopped);
      expect(r.text, isNotEmpty);
      expect(cubit.state.items.whereType<FolioItem>(), isEmpty);
      expect(cubit.state.phase, FolioPhase.idle);
      await cubit.close();
    });

    test('a server without the stream route falls back to the stored message and the notice', () async {
      final server = standardServer();
      final cubit = cubitOn(server);
      await cubit.load(chatId: 2);
      await cubit.send('hi');
      expect(server.sent('POST /folio/chats/2/messages/stream'), hasLength(1));
      expect(server.sent('POST /folio/chats/2/messages'), hasLength(1));
      expect(cubit.state.items.last, isA<NoticeItem>());
      await cubit.close();
    });
  });
}
