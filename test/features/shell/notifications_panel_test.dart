import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/shell/notifications/notification_look.dart';
import 'package:tarklo/features/shell/notifications/notifications_panel.dart';
import 'package:tarklo/features/shell/notifications/notifications_controller.dart';
import 'package:tarklo/features/shell/notifications_bell.dart';
import 'package:tarklo/features/shell/notifications_live.dart';
import 'package:tarklo/ui/ui.dart';

import '../../ui/language_setup.dart';
import '../folio/folio_fakes.dart';

Map<String, Object?> _note(int id, String kind, String title, {String body = '', String link = '/classes', bool read = false, Duration ago = const Duration(minutes: 5)}) => {
  'id': id,
  'kind': kind,
  'title': title,
  'body': body,
  'link': link,
  'read': read,
  'createdAt': DateTime.now().subtract(ago).toUtc().toIso8601String(),
};

/// A teacher's bell: Folio, a doubt, a hand-in, and a post from yesterday.
List<Map<String, Object?>> _teacherItems() => [
  _note(4, 'folio', 'Practice set ready: lens formula', body: '5 questions, ready to review and assign.', link: '/folio?chat=7'),
  _note(3, 'doubt', 'Riya asked about Q5', body: 'Doesn’t that mean the image is virtual?', link: '/doubts/3'),
  _note(2, 'submission', 'Kabir handed in Lens practice', read: true),
  _note(1, 'post', 'Staff meeting moved to 15:30', read: true, ago: const Duration(days: 1, hours: 1)),
];

class _Bell {
  _Bell(this.server, this.items);

  final FolioFakeServer server;
  List<Map<String, Object?>> items;
}

Future<_Bell> _pump(WidgetTester tester, {bool student = false, List<Map<String, Object?>>? items}) async {
  tester.view.physicalSize = const Size(1280, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final server = FolioFakeServer();
  final bell = _Bell(server, items ?? _teacherItems());
  server
    ..on('GET /notifications', (_) => {'unread': bell.items.where((n) => n['read'] != true).length, 'items': bell.items})
    ..on('POST /notifications/read', (o) {
      final ids = ((o.data is String ? jsonDecode(o.data as String) : o.data) as Map)['ids'] as List?;
      for (final n in bell.items) {
        if (ids == null || ids.contains(n['id'])) n['read'] = true;
      }
      return null;
    })
    ..on('POST /notifications/unread', (_) => null)
    ..on('DELETE /notifications/3', (_) => null);
  final api = NotificationsApi(dio: Dio(BaseOptions(baseUrl: 'http://test/api/v1'))..httpClientAdapter = server);
  await tester.pumpWidget(
    MaterialApp(
      theme: TarkloTheme.day,
      home: Scaffold(
        body: Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: NotificationsBell(api: api, student: student, live: NotificationsLive(() => const Stream.empty())),
          ),
        ),
      ),
    ),
  );
  await _settle(tester);
  return bell;
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> _leave(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 7));
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  useLanguages();
  tearDown(NotificationsController.resetQuiet);

  testWidgets('the panel shows what came in, grouped by day, with how many are new', (tester) async {
    await _pump(tester);
    expect(find.byTooltip('Notifications, 2 unread'), findsOneWidget);
    expect(find.text('2'), findsOneWidget, reason: 'the count badge');
    await tester.tap(find.byTooltip('Notifications, 2 unread'));
    await _settle(tester);
    expect(find.text('2 new'), findsOneWidget);
    expect(find.text('TODAY'), findsOneWidget);
    expect(find.text('YESTERDAY'), findsOneWidget);
    expect(find.text('Practice set ready: lens formula'), findsOneWidget);
    expect(find.text('Doesn’t that mean the image is virtual?'), findsOneWidget, reason: 'a doubt is quoted');
    expect(find.text('Review'), findsOneWidget);
    expect(find.text('Reply'), findsOneWidget);
    await _leave(tester);
  });

  testWidgets('the header and footer actions sit at the right edge of the panel', (tester) async {
    await _pump(tester);
    await tester.tap(find.byTooltip('Notifications, 2 unread'));
    await _settle(tester);
    final panel = tester.getRect(find.byType(NotificationsPanel));
    expect(panel.right - tester.getRect(find.byTooltip('Notification settings')).right, lessThan(16));
    expect(panel.right - tester.getRect(find.text('Quiet until 7 am')).right, lessThan(24));
    await _leave(tester);
  });

  testWidgets('the tabs narrow the list', (tester) async {
    await _pump(tester);
    await tester.tap(find.byTooltip('Notifications, 2 unread'));
    await _settle(tester);
    await tester.tap(find.text('Needs you'));
    await _settle(tester);
    expect(find.text('Riya asked about Q5'), findsOneWidget);
    expect(find.text('Kabir handed in Lens practice'), findsNothing);
    await tester.tap(find.text('From Folio'));
    await _settle(tester);
    expect(find.text('Practice set ready: lens formula'), findsOneWidget);
    expect(find.text('Riya asked about Q5'), findsNothing);
    await _leave(tester);
  });

  testWidgets('Mark all read clears the count', (tester) async {
    final bell = await _pump(tester);
    await tester.tap(find.byTooltip('Notifications, 2 unread'));
    await _settle(tester);
    await tester.tap(find.text('Mark all read'));
    await _settle(tester);
    expect(bell.server.sent('POST /notifications/read'), hasLength(1));
    expect(find.text('2 new'), findsNothing);
    expect(find.byTooltip('Notifications'), findsOneWidget);
    await _leave(tester);
  });

  testWidgets('the … menu marks one unread and removes one', (tester) async {
    final bell = await _pump(tester);
    await tester.tap(find.byTooltip('Notifications, 2 unread'));
    await _settle(tester);

    // The hand-in (read) becomes unread.
    await tester.tap(find.byTooltip('More').at(2));
    await _settle(tester);
    await tester.tap(find.text('Mark as unread'));
    await _settle(tester);
    expect(bell.server.sent('POST /notifications/unread'), hasLength(1));
    expect(find.text('3 new'), findsOneWidget);

    // The doubt goes.
    await tester.tap(find.byTooltip('More').at(1));
    await _settle(tester);
    await tester.tap(find.text('Remove this one'));
    await _settle(tester);
    expect(bell.server.sent('DELETE /notifications/3'), hasLength(1));
    expect(find.text('Riya asked about Q5'), findsNothing);
    expect(find.text('Removed'), findsOneWidget);
    await _leave(tester);
  });

  testWidgets('? explains the colours, and back returns to the list', (tester) async {
    await _pump(tester);
    await tester.tap(find.byTooltip('Notifications, 2 unread'));
    await _settle(tester);
    await tester.tap(find.byTooltip('What these mean'));
    await _settle(tester);
    expect(find.text('HANDY TO KNOW'), findsOneWidget);
    expect(find.text('Opening an item marks it read.'), findsOneWidget);
    await tester.tap(find.byTooltip('Back to notifications'));
    await _settle(tester);
    expect(find.text('Practice set ready: lens formula'), findsOneWidget);
    await _leave(tester);
  });

  testWidgets('a student sees To do and From Doodle, and an empty bell says all caught up', (tester) async {
    await _pump(tester, student: true, items: []);
    await tester.tap(find.byTooltip('Notifications'));
    await _settle(tester);
    expect(find.text('To do'), findsOneWidget);
    expect(find.text('From Doodle'), findsOneWidget);
    expect(find.text('All caught up'), findsOneWidget);
    expect(find.text('Nothing new. Doodle will tell you when your teacher replies or marks come back.'), findsOneWidget);
    await _leave(tester);
  });

  test('quiet lasts until the next 7 am', () {
    expect(NotificationsController.quiet, isFalse);
    expect(NotificationsController.toggleQuiet(now: DateTime.now()), isTrue);
    expect(NotificationsController.quiet, isTrue);
    expect(NotificationsController.toggleQuiet(), isFalse);
    expect(NotificationsController.quiet, isFalse);
  });

  test('students never get coral, and doubts need a teacher', () {
    expect(noteLook(NotificationKind.doubt, student: false).tone, NoteTone.needsYou);
    expect(noteLook(NotificationKind.doubt, student: false).needsYou, isTrue);
    for (final k in NotificationKind.values) {
      expect(noteLook(k, student: true).tone, isNot(NoteTone.needsYou), reason: k.name);
    }
    expect(noteDay(DateTime.now()), NoteDay.today);
    expect(noteDay(DateTime.now().subtract(const Duration(days: 1))), NoteDay.yesterday);
    expect(noteDay(DateTime.now().subtract(const Duration(days: 3))), NoteDay.earlier);
  });
}
