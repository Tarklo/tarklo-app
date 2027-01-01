import 'package:dio/dio.dart' show RequestOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/folio/state/folio_cubit.dart';
import 'package:tarklo/features/folio/state/folio_models.dart';
import 'package:tarklo/features/folio/state/folio_state.dart';

import 'folio_fakes.dart';

FolioCubit cubitOn(FolioFakeServer server, {Duration undo = const Duration(milliseconds: 30)}) =>
    FolioCubit(api: folioApi(server), processingHold: Duration.zero, undoWindow: undo, searchDebounce: const Duration(milliseconds: 5));

const classChip = ContextChip(kind: ContextChipKind.classroom, id: '7', label: '10 A');

void main() {
  test('load brings chats, documents, the greeting and the chat in the URL', () async {
    final server = standardServer();
    final cubit = cubitOn(server);
    await cubit.load(chatId: 1);
    final s = cubit.state;
    expect(s.chatsStatus, LoadStatus.loaded);
    expect(s.chats.map((c) => c.id), [1, 2]);
    expect(s.docs.single.name, 'NCERT Physics Ch 10 · Light');
    expect(s.firstName, 'Meera');
    expect(s.suggestions, hasLength(4));
    expect(s.selectedChatId, 1);
    expect(s.items.map((i) => i.runtimeType), [TeacherItem, FolioItem]);
    expect(s.context.single.label, '10 A');
    await cubit.close();
  });

  test('a result Folio saved in the background appears in the open chat', () async {
    final server = standardServer();
    final cubit = cubitOn(server);
    await cubit.load(chatId: 1);
    final before = server.routes['GET /folio/chats/1']!(RequestOptions()) as Map<String, Object?>;
    final shown = cubit.state.items.length;

    // Nothing new: nothing changes.
    await cubit.refreshThread();
    expect(cubit.state.items.length, shown);

    server.on(
      'GET /folio/chats/1',
      (_) => {
        'chat': before['chat'],
        'messages': [
          ...before['messages']! as List,
          messageJson(13, 'Your practice set on lenses is ready: 5 questions.', role: 'folio', steps: ['Built a practice set']),
        ],
      },
    );
    await cubit.refreshThread();
    expect(cubit.state.items.length, shown + 1);
    expect(cubit.state.threadStatus, LoadStatus.loaded);
    expect(cubit.state.chats.firstWhere((c) => c.id == 1).preview, startsWith('Your practice set'));
    await cubit.close();
  });

  test('an approval card from a voice call is approved in the chat, with Folio saying it is done', () async {
    final server = standardServer();
    Map<String, Object?> card(String status) => {
      'kind': 'approval',
      'items': [
        {'actionId': 'a1', 'action': 'remind_assignment', 'args': <String, Object?>{}, 'readBack': 'Remind everyone about Ohm quiz.', 'status': status},
      ],
    };
    server
      ..on(
        'GET /folio/chats/2',
        (_) => {
          'chat': chatJson(2),
          'messages': [messageJson(30, 'Remind everyone about Ohm quiz.', role: 'folio', card: card('pending'))],
        },
      )
      ..on(
        'POST /folio/chats/2/approvals/a1',
        (_) => {
          'message': messageJson(30, 'Remind everyone about Ohm quiz.', role: 'folio', card: card('approved')),
          'reply': messageJson(31, 'Done: Remind everyone about Ohm quiz.', role: 'folio'),
        },
      );
    final cubit = cubitOn(server);
    await cubit.load(chatId: 2);
    final m = (cubit.state.items.single as FolioItem).message;
    expect(ApprovalProposal.of(m.card)?.status, ApprovalStatus.pending);
    expect(await cubit.decideApproval(m, approve: true), isNull);
    final items = cubit.state.items.whereType<FolioItem>().toList();
    expect(ApprovalProposal.of(items.first.message.card)?.status, ApprovalStatus.approved);
    expect(items.last.message.text, 'Done: Remind everyone about Ohm quiz.');
    await cubit.close();
  });

  test('a failed chats load says so, and Try again recovers', () async {
    final server = standardServer();
    final ok = server.routes['GET /folio/chats']!;
    server.on('GET /folio/chats', (_) => const FakeFailure(0));
    final cubit = cubitOn(server);
    await cubit.loadChats();
    expect(cubit.state.chatsStatus, LoadStatus.error);
    expect(cubit.state.chatsError, chatsLoadError);
    server.on('GET /folio/chats', ok);
    await cubit.loadChats();
    expect(cubit.state.chatsStatus, LoadStatus.loaded);
    await cubit.close();
  });

  test('a missing chat says it may have been deleted', () async {
    final cubit = cubitOn(standardServer());
    await cubit.openChat(999);
    expect(cubit.state.threadStatus, LoadStatus.error);
    expect(cubit.state.threadError, chatMissingError);
    await cubit.close();
  });

  group('sending', () {
    test('in an open chat: stores the message, then Folio waits because it is not connected', () async {
      final server = standardServer();
      final cubit = cubitOn(server);
      await cubit.load(chatId: 2);
      final phases = <FolioPhase>[];
      final sub = cubit.stream.listen((s) => phases.add(s.phase));
      await cubit.send('  How did 10 B do?  ');
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();
      expect(cubit.state.phase, FolioPhase.waiting);
      expect(phases, containsAllInOrder([FolioPhase.processing, FolioPhase.waiting]));
      final items = cubit.state.items;
      expect(items.map((i) => i.runtimeType), [TeacherItem, NoticeItem]);
      expect((items.first as TeacherItem).status, SendStatus.sent);
      expect(server.sent('POST /folio/chats/2/messages').single.data, {'text': 'How did 10 B do?'});
      // The list moves the chat up, with the message as its preview and title.
      final chat = cubit.state.chats.first;
      expect((chat.id, chat.preview, chat.title), (2, 'How did 10 B do?', 'Marking the refraction worksheet'));
      // Typing again frees Folio.
      cubit.settle();
      expect(cubit.state.phase, FolioPhase.idle);
      await cubit.close();
    });

    test('the first message of a new chat creates it with the draft context and opens it', () async {
      final server = standardServer();
      final cubit = cubitOn(server);
      await cubit.load();
      await cubit.addContext(classChip);
      expect(cubit.state.draftContext.single.id, '7');
      expect(server.sent('PUT /folio/chats/1'), isEmpty);
      final view = cubit.state.threadView;
      await cubit.send('Plan a 40 minute lesson on the lens formula');
      final s = cubit.state;
      expect(s.selectedChatId, 100);
      expect(s.threadView, view, reason: 'the new chat keeps the view it was started in');
      expect(s.freshChatId, 100);
      expect(s.draftContext, isEmpty);
      expect(s.context.single.label, '10 A');
      expect(s.chats.first.id, 100);
      expect(s.chats.first.title, 'Plan a 40 minute lesson on the lens formula');
      expect((server.sent('POST /folio/chats').single.data as Map)['context'], [
        {'kind': 'class', 'id': '7', 'label': '10 A'},
      ]);
      expect((server.sent('POST /folio/chats/100/messages').single.data as Map)['context'], isNotEmpty);
      expect(s.items.last, isA<NoticeItem>());
      await cubit.close();
    });

    test('a failed send keeps the message with Try again, which sends it again', () async {
      final server = standardServer();
      final ok = server.routes['POST /folio/chats/2/messages']!;
      server.on('POST /folio/chats/2/messages', (_) => const FakeFailure(0));
      final cubit = cubitOn(server);
      await cubit.load(chatId: 2);
      await cubit.send('Summarise the class');
      final failed = cubit.state.items.single as TeacherItem;
      expect(failed.status, SendStatus.failed);
      expect(failed.error, sendError);
      expect(cubit.state.phase, FolioPhase.idle);
      server.on('POST /folio/chats/2/messages', ok);
      await cubit.retrySend(failed.key);
      expect(cubit.state.items.map((i) => i.runtimeType), [TeacherItem, NoticeItem]);
      expect((cubit.state.items.first as TeacherItem).status, SendStatus.sent);
      await cubit.close();
    });

    test('Stop drops Folio to ready and the late answer is marked stopped', () async {
      final server = standardServer();
      final cubit = FolioCubit(api: folioApi(server), processingHold: const Duration(milliseconds: 40));
      await cubit.load(chatId: 2);
      final sending = cubit.send('Explain refraction');
      await Future<void>.delayed(const Duration(milliseconds: 5));
      expect(cubit.state.phase, FolioPhase.processing);
      cubit.stop();
      expect(cubit.state.phase, FolioPhase.idle);
      await sending;
      expect((cubit.state.items.single as TeacherItem).status, SendStatus.stopped);
      expect(cubit.state.phase, FolioPhase.idle);
      await cubit.close();
    });
  });

  group('context', () {
    test('changes are saved on the chat and rolled back if saving fails', () async {
      final server = standardServer();
      final cubit = cubitOn(server);
      await cubit.load(chatId: 1);
      const doc = ContextChip(kind: ContextChipKind.document, id: '5', label: 'NCERT Physics Ch 10 · Light');
      await cubit.addContext(doc);
      expect(cubit.state.context.map((c) => c.id), ['7', '5']);
      expect((server.sent('PUT /folio/chats/1').last.data as Map)['context'], hasLength(2));

      final index = await cubit.removeContext(classChip);
      expect(index, 0);
      expect(cubit.state.context.map((c) => c.id), ['5']);
      await cubit.restoreContext(classChip, index);
      expect(cubit.state.context.map((c) => c.id), ['7', '5']);

      server.on('PUT /folio/chats/1', (_) => const FakeFailure(500));
      await cubit.removeContext(doc);
      expect(cubit.state.context.map((c) => c.id), ['7', '5']);
      expect(cubit.state.contextError, contextSaveError);
      await cubit.close();
    });

    test('adding the same chip twice is a no-op', () async {
      final cubit = cubitOn(standardServer());
      await cubit.load();
      await cubit.addContext(classChip);
      await cubit.addContext(classChip);
      expect(cubit.state.draftContext, hasLength(1));
      await cubit.close();
    });
  });

  group('chats', () {
    test('rename is instant, and rolls back with an inline error when it fails', () async {
      final server = standardServer();
      final cubit = cubitOn(server);
      await cubit.load(chatId: 1);
      cubit.startRename(1);
      expect(cubit.state.renamingChatId, 1);
      await cubit.renameChat(1, ' Ray diagrams ');
      expect(cubit.state.renamingChatId, isNull);
      expect(cubit.state.chats.first.title, 'Ray diagrams');
      expect(cubit.state.current?.title, 'Ray diagrams');
      expect(server.sent('PUT /folio/chats/1').single.data, {'title': 'Ray diagrams'});

      server.on('PUT /folio/chats/1', (_) => const FakeFailure(0));
      await cubit.renameChat(1, 'Something else');
      expect(cubit.state.chats.first.title, 'Ray diagrams');
      expect(cubit.state.listError, renameError);
      await cubit.close();
    });

    test('delete waits for Undo; Undo brings the chat back without calling the server', () async {
      final server = standardServer();
      final cubit = cubitOn(server);
      await cubit.load(chatId: 1);
      cubit.deleteChat(1);
      expect(cubit.state.chats.map((c) => c.id), [2]);
      expect(cubit.state.selectedChatId, isNull, reason: 'deleting the open chat starts a new one');
      cubit.undoDelete(1);
      expect(cubit.state.chats.map((c) => c.id), [1, 2]);
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(server.sent('DELETE /folio/chats/1'), isEmpty);
      await cubit.close();
    });

    test('without Undo the server deletes the chat; a failure puts it back', () async {
      final server = standardServer();
      final cubit = cubitOn(server);
      await cubit.load();
      cubit.deleteChat(1);
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(server.sent('DELETE /folio/chats/1'), hasLength(1));
      expect(cubit.state.chats.map((c) => c.id), [2]);

      server.on('DELETE /folio/chats/2', (_) => const FakeFailure(500));
      cubit.deleteChat(2);
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(cubit.state.chats.map((c) => c.id), [2]);
      expect(cubit.state.listError, deleteError);
      await cubit.close();
    });

    test('leaving the page during the Undo window deletes for real', () async {
      final server = standardServer();
      final cubit = cubitOn(server, undo: const Duration(seconds: 6));
      await cubit.load();
      cubit.deleteChat(1);
      await cubit.close();
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(server.sent('DELETE /folio/chats/1'), hasLength(1));
    });

    test('search asks the server after a pause and shows only the matches', () async {
      final server = standardServer();
      final cubit = cubitOn(server);
      await cubit.load();
      server.on('GET /folio/chats', (o) => o.queryParameters['q'] == 'ray' ? [chatJson(1, title: 'Ray diagrams practice for 10 A')] : <Object>[]);
      cubit.search('ray');
      expect(cubit.state.searching, isTrue);
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(cubit.state.chats.map((c) => c.id), [1]);
      expect(cubit.state.searching, isFalse);
      cubit.search('nothing');
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(cubit.state.chats, isEmpty);
      await cubit.close();
    });
  });

  group('documents', () {
    test('upload stores the details and flashes the new row', () async {
      final server = standardServer();
      final cubit = cubitOn(server);
      await cubit.load();
      final doc = await cubit.uploadDocument(name: 'Worksheet · Human eye.pdf', mimeType: 'application/pdf', sizeBytes: 120000);
      expect(doc?.status, DocumentStatus.uploaded);
      expect(cubit.state.docs.first.name, 'Worksheet · Human eye.pdf');
      expect(cubit.state.highlightDocId, doc?.id);
      expect(server.sent('POST /folio/documents').single.data, {'name': 'Worksheet · Human eye.pdf', 'mimeType': 'application/pdf', 'sizeBytes': 120000});
      await cubit.close();
    });

    test('a failed upload says which file', () async {
      final server = standardServer()..on('POST /folio/documents', (_) => const FakeFailure(0));
      final cubit = cubitOn(server);
      await cubit.load();
      expect(await cubit.uploadDocument(name: 'a.pdf', mimeType: 'application/pdf', sizeBytes: 1), isNull);
      expect(cubit.state.uploading, isFalse);
      expect(cubit.state.docActionError, "Couldn't upload a.pdf. Check your connection and try again.");
      await cubit.close();
    });

    test('delete is instant and comes back if the server refuses', () async {
      final server = standardServer();
      final cubit = cubitOn(server);
      await cubit.load();
      await cubit.deleteDocument(5);
      expect(cubit.state.docs, isEmpty);

      final again = cubitOn(standardServer()..on('DELETE /folio/documents/5', (_) => const FakeFailure(500)));
      await again.load();
      await again.deleteDocument(5);
      expect(again.state.docs.single.id, 5);
      expect(again.state.docActionError, contains("Couldn't delete NCERT Physics Ch 10 · Light"));
      await cubit.close();
      await again.close();
    });
  });

  test('the + menu sources load once', () async {
    final server = standardServer();
    final cubit = cubitOn(server);
    await cubit.classes();
    await cubit.classes();
    expect(server.sent('GET /classes'), hasLength(1));
    await cubit.close();
  });
}
