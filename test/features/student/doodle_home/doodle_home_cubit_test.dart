import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/student/doodle/state/doodle_home_cubit.dart';
import 'package:tarklo/features/student/doodle/state/doodle_home_state.dart';

import 'doodle_fakes.dart';

void main() {
  test('load brings chats, the open chat, and the work behind suggestions and practice sets', () async {
    final cubit = DoodleHomeCubit(api: fakeApi(standardDoodleServer()));
    await cubit.load(chatId: 1);
    final s = cubit.state;
    expect(s.chatsStatus, DoodleLoad.loaded);
    expect(s.chats.map((c) => c.id), [1, 2]);
    expect(s.selectedChatId, 1);
    expect(s.lines.single.text, 'Is it 6 / 12?');
    // The student spoke last and no reply is stored: Doodle's turn shows as not connected.
    expect(s.doodleTurn, isTrue);
    expect(s.firstName, 'Aarav');
    expect(s.practice.single.title, 'I = V / R');
    expect(s.suggestions.first.title, 'Go over what I lost in Lens formula practice');
    await cubit.close();
  });

  test('the first message makes a chat, stores the message, and Doodle waits', () async {
    final server = standardDoodleServer();
    final cubit = DoodleHomeCubit(api: fakeApi(server));
    await cubit.load();
    expect(cubit.state.selectedChatId, isNull);
    final ok = await cubit.send('  Why do birds on a wire not get a shock?  ');
    expect(ok, isTrue);
    expect(server.sent('POST /doodle/chats').single.data, {'title': 'Why do birds on a wire not get a shock?', 'kind': 'text'});
    expect(server.sent('POST /doodle/chats/100/messages').single.data, {'text': 'Why do birds on a wire not get a shock?'});
    final s = cubit.state;
    expect(s.selectedChatId, 100);
    expect(s.chats.first.id, 100);
    expect(s.lines.single.pending, isFalse);
    expect(s.lines.single.role, DoodleRole.student);
    expect(s.doodleTurn, isTrue);
    await cubit.close();
  });

  test('a message in an open chat goes to that chat', () async {
    final server = standardDoodleServer();
    final cubit = DoodleHomeCubit(api: fakeApi(server));
    await cubit.load(chatId: 2);
    await cubit.send('What is the refractive index?');
    expect(server.sent('POST /doodle/chats'), isEmpty);
    expect(server.sent('POST /doodle/chats/2/messages'), hasLength(1));
    expect(cubit.state.lines.map((l) => l.text), ['What is the refractive index?']);
    await cubit.close();
  });

  test('a send that fails takes the message back and says so inline', () async {
    final server = standardDoodleServer();
    server.on('POST /doodle/chats/2/messages', (_) => const FakeFailure(0));
    final cubit = DoodleHomeCubit(api: fakeApi(server));
    await cubit.load(chatId: 2);
    final ok = await cubit.send('Hello');
    expect(ok, isFalse);
    expect(cubit.state.lines, isEmpty);
    expect(cubit.state.sendError, doodleSendError);
    expect(cubit.state.sending, isFalse);
    await cubit.close();
  });

  test('a stored reply from Doodle shows in place of the waiting turn', () async {
    final server = standardDoodleServer();
    server.on('POST /doodle/chats/2/messages', (o) => {'message': doodleMessageJson(5, 'Hi'), 'reply': doodleMessageJson(6, 'What did you try?', role: 'doodle', hint: 1)});
    final cubit = DoodleHomeCubit(api: fakeApi(server));
    await cubit.load(chatId: 2);
    await cubit.send('Hi');
    expect(cubit.state.lines.map((l) => l.role), [DoodleRole.student, DoodleRole.doodle]);
    expect(cubit.state.lines.last.hint, 1);
    expect(cubit.state.doodleTurn, isFalse);
    await cubit.close();
  });

  test('a missing chat says so; a failed list can be tried again', () async {
    final server = standardDoodleServer();
    final ok = server.routes['GET /doodle/chats']!;
    server.on('GET /doodle/chats', (_) => const FakeFailure(0));
    final cubit = DoodleHomeCubit(api: fakeApi(server));
    await cubit.load(chatId: 999);
    expect(cubit.state.threadStatus, DoodleLoad.error);
    expect(cubit.state.threadError, doodleChatMissing);
    expect(cubit.state.chatsStatus, DoodleLoad.error);
    server.on('GET /doodle/chats', ok);
    await cubit.loadChats();
    expect(cubit.state.chatsStatus, DoodleLoad.loaded);
    await cubit.close();
  });

  test('photo and voice show the not-connected notice, and it closes', () async {
    final cubit = DoodleHomeCubit(api: fakeApi(standardDoodleServer()));
    cubit.showNotice(DoodleNotice.voice);
    expect(cubit.state.notice, DoodleNotice.voice);
    cubit.dismissNotice();
    expect(cubit.state.notice, isNull);
    await cubit.close();
  });

  test('if homework fails to load, practice sets say so and suggestions still offer one', () async {
    final server = standardDoodleServer();
    server.on('GET /me/assignments', (_) => const FakeFailure(0));
    server.on('GET /me/today', (_) => const FakeFailure(0));
    final cubit = DoodleHomeCubit(api: fakeApi(server));
    await cubit.loadContext();
    expect(cubit.state.contextStatus, DoodleLoad.error);
    expect(cubit.state.suggestions, hasLength(1));
    await cubit.close();
  });
}
