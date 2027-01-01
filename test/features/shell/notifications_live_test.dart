import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/shell/notifications_bell.dart';
import 'package:tarklo/features/shell/notifications_live.dart';
import 'package:tarklo/ui/ui.dart';

import '../../ui/language_setup.dart';
import '../folio/folio_fakes.dart';

/// A server stream per connection, controlled by the test.
class _Streams {
  final opened = <StreamController<NotificationSignal>>[];

  Stream<NotificationSignal> open() {
    final c = StreamController<NotificationSignal>();
    opened.add(c);
    return c.stream;
  }
}

Map<String, Object?> _note(int id, String title, {String kind = 'folio', String link = '/folio?chat=7', bool read = false}) => {
  'id': id,
  'kind': kind,
  'title': title,
  'link': link,
  'read': read,
  'createdAt': DateTime.now().toUtc().toIso8601String(),
};

/// Lets Dio's requests finish (a few hops on the test clock), then draws the result.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 10));
  }
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  useLanguages();

  group('NotificationsLive', () {
    test('connects for the first listener and lets go after the last', () async {
      final s = _Streams();
      final live = NotificationsLive(s.open);
      expect(s.opened, isEmpty);
      final a = live.changes.listen((_) {});
      final b = live.changes.listen((_) {});
      expect(s.opened, hasLength(1), reason: 'one connection, shared');
      await a.cancel();
      expect(s.opened.single.hasListener, isTrue);
      await b.cancel();
      expect(s.opened.single.hasListener, isFalse);
    });

    test('passes on changes only', () async {
      final s = _Streams();
      final live = NotificationsLive(s.open);
      final got = <NotificationSignal>[];
      final sub = live.changes.listen(got.add);
      s.opened.single
        ..add(const NotificationSignal(unread: 1, latestId: 4))
        ..add(const NotificationSignal(unread: 1, latestId: 4))
        ..add(const NotificationSignal(unread: 2, latestId: 5));
      await pumpEventQueue();
      expect(got, const [NotificationSignal(unread: 1, latestId: 4), NotificationSignal(unread: 2, latestId: 5)]);
      expect(live.last, const NotificationSignal(unread: 2, latestId: 5));
      await sub.cancel();
    });

    test('reconnects when the server ends the stream, and after a failure', () async {
      final s = _Streams();
      final live = NotificationsLive(s.open, maxBackoff: const Duration(milliseconds: 20));
      final sub = live.changes.listen((_) {});
      await s.opened.single.close(); // the server's ten-minute limit
      await Future<void>.delayed(const Duration(milliseconds: 1100));
      expect(s.opened, hasLength(2));
      s.opened.last.addError(Exception('offline'));
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(s.opened, hasLength(3));
      await sub.cancel();
      // Nobody listens: no more reconnects.
      await s.opened.last.close();
      await Future<void>.delayed(const Duration(milliseconds: 1100));
      expect(s.opened, hasLength(3));
    });
  });

  group('the bell', () {
    Future<(FolioFakeServer, _Streams)> pumpBell(WidgetTester tester) async {
      final server = FolioFakeServer();
      var feed = {
        'unread': 0,
        'items': [_note(4, 'Aarav handed in Ohm quiz', kind: 'submission', link: '/classes', read: true)],
      };
      server
        ..on('GET /notifications', (_) => feed)
        ..on('POST /notifications/read', (_) => null);
      final streams = _Streams();
      final api = NotificationsApi(dio: Dio(BaseOptions(baseUrl: 'http://test/api/v1'))..httpClientAdapter = server);
      await tester.pumpWidget(
        MaterialApp(
          theme: TarkloTheme.day,
          home: Scaffold(
            body: Align(
              alignment: Alignment.topRight,
              child: NotificationsBell(api: api, live: NotificationsLive(streams.open)),
            ),
          ),
        ),
      );
      await settle(tester);
      // A practice set finishes in the background.
      feed = {
        'unread': 1,
        'items': [_note(5, 'Practice set ready: lens formula'), ...(feed['items'] as List)],
      };
      return (server, streams);
    }

    testWidgets('a notification that arrives shows up without a reload, with a card to open it', (tester) async {
      final (server, streams) = await pumpBell(tester);
      expect(find.byTooltip('Notifications'), findsOneWidget);
      final loads = server.sent('GET /notifications').length;

      streams.opened.single.add(const NotificationSignal(unread: 1, latestId: 5));
      await tester.pump();
      await settle(tester);
      expect(server.sent('GET /notifications').length, loads + 1);
      expect(find.byTooltip('Notifications, 1 unread'), findsOneWidget);
      // The dark arrival card, with Folio's action.
      expect(find.text('Practice set ready: lens formula'), findsOneWidget);
      expect(find.text('Review'), findsOneWidget);
      expect(find.text('Dismiss'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 7));
    });

    testWidgets('the first signal only fills the bell, without a card', (tester) async {
      final (_, streams) = await pumpBell(tester);
      // The signal matches what the bell loaded: nothing to announce.
      streams.opened.single.add(const NotificationSignal(unread: 0, latestId: 4));
      await tester.pump();
      await settle(tester);
      expect(find.text('Dismiss'), findsNothing);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 7));
    });
  });
}
