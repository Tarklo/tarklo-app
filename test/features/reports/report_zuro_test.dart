import 'dart:convert';

import 'package:dio/dio.dart' show RequestOptions;

import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarklo/api/api.dart';
import 'package:tarklo/features/reports/state/report_zuro.dart';
import 'package:tarklo/features/reports/widgets/zuro_block.dart';
import 'package:tarklo/ui/ui.dart';

import '../../ui/language_setup.dart';
import '../zuro/zuro_fakes.dart';
import 'fixtures.dart';

final _report = StudentReport.fromJson(studentJson('s-kabir', 1));

/// A server with Zuro's two screen agents and a chat that answers a practice-set request.
ZuroFakeServer _zuro() {
  final server = ZuroFakeServer();
  server
    ..on(
      'POST /zuro/agents/report_narrator',
      (_) => {
        'headline': 'Kabir is above the class in most chapters.',
        'points': ['Strong on Ohm\'s law'],
        'nextStep': 'Revisit ray diagrams.',
      },
    )
    ..on('POST /zuro/agents/notes', (_) => {'text': 'Dear Parent, Kabir is doing well.', 'subject': 'Kabir'})
    ..on('POST /zuro/chats', (o) => chatJson(41, title: (o.data as Map)['title'] as String))
    ..on(
      'POST /zuro/chats/41/messages/stream',
      (o) => sseBody([
        sse('message', messageJson(1, (o.data as Map)['text'] as String)),
        sse('token', {'text': 'Building it now. '}),
        sse('step', {'text': 'Building a practice set in the background'}),
        sse('done', messageJson(2, 'Building it now. It will show up here and in your bell.', role: 'zuro')),
      ]),
    );
  return server;
}

Map<String, dynamic> _body(RequestOptions o) => (o.data is String ? jsonDecode(o.data as String) : o.data) as Map<String, dynamic>;

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  useLanguages();

  group('ReportZuro', () {
    test('a student read sends the report numbers and is asked once', () async {
      final server = _zuro();
      final zuro = ReportZuro(api: zuroApi(server));
      final read = await zuro.studentRead(_report, weeks: 12);
      expect(read.headline, 'Kabir is above the class in most chapters.');
      expect(read.nextStep, 'Revisit ray diagrams.');
      final sent = _body(server.sent('POST /zuro/agents/report_narrator').single);
      expect(sent['scope'], 'student');
      expect(sent['name'], 'Kabir Mehta');
      final data = sent['data'] as Map;
      expect(data['averagePercent'], 71);
      expect((data['chapters'] as List).first, {'name': 'Ray diagrams', 'percent': 52, 'classPercent': 48});

      await zuro.studentRead(_report, weeks: 12);
      expect(server.sent('POST /zuro/agents/report_narrator'), hasLength(1), reason: 'cached');
    });

    test('a parent note carries only facts from the report', () async {
      final server = _zuro();
      final note = await ReportZuro(api: zuroApi(server)).parentNote(_report, weeks: 12);
      expect(note, 'Dear Parent, Kabir is doing well.');
      final sent = _body(server.sent('POST /zuro/agents/notes').single);
      expect(sent['kind'], 'parent_note');
      expect(sent['language'], 'en');
      expect(sent['facts'], [
        'This note covers Physics work in 10 B over the last 12 weeks.',
        'Average score: 71%; the class average is 64%.',
        'Handed in 5 of 6 pieces of work, 4 on time, 1 missing.',
        "Best chapter: Ohm's law at 84%.",
        'Chapter to work on: Ray diagrams at 52%.',
      ]);
    });

    test('a practice set opens a chat with the student attached and returns Zuro\'s answer', () async {
      final server = _zuro();
      final ask = await ReportZuro(api: zuroApi(server)).askPractice(
        title: 'Practice: Ray diagrams for Kabir Mehta',
        message: practiceMessage(chapter: 'Ray diagrams', student: 'Kabir Mehta', average: 52),
        context: const [ContextChip(kind: ContextChipKind.student, id: 's-kabir', label: 'Kabir Mehta')],
      );
      expect(ask.chatId, 41);
      expect(ask.reply, 'Building it now. It will show up here and in your bell.');
      final created = _body(server.sent('POST /zuro/chats').single);
      expect((created['context'] as List).single, {'kind': 'student', 'id': 's-kabir', 'label': 'Kabir Mehta'});
      expect(
        _body(server.sent('POST /zuro/chats/41/messages/stream').single)['text'],
        'Make a short practice set on Ray diagrams for Kabir Mehta (averaging 52%), easiest questions first.',
      );
    });

    test('Zuro being down is told apart from other failures', () async {
      final server = _zuro()..on('POST /zuro/agents/report_narrator', (_) => const FakeFailure(503));
      await expectLater(ReportZuro(api: zuroApi(server)).studentRead(_report, weeks: 12), throwsA(isA<ZuroFailure>().having((f) => f.unavailable, 'unavailable', isTrue)));
      server.on('POST /zuro/agents/notes', (_) => {'text': ' '});
      await expectLater(ReportZuro(api: zuroApi(server)).parentNote(_report, weeks: 12), throwsA(isA<ZuroFailure>().having((f) => f.unavailable, 'unavailable', isFalse)));
    });
  });

  group('the Zuro block', () {
    Future<void> pump(WidgetTester tester, Widget block) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: TarkloTheme.day,
          home: Scaffold(body: SingleChildScrollView(child: block)),
        ),
      );
      await tester.pump();
    }

    testWidgets('shows Zuro\'s read, then its answer to a practice set with a link to the chat', (tester) async {
      await pump(
        tester,
        ZuroBlock(
          overline: "Zuro's read on Kabir",
          text: "Zuro's read on Kabir goes here.",
          readingText: "Zuro is reading Kabir's report…",
          read: () async => const ZuroRead(headline: 'Kabir is steady.', nextStep: 'Revisit ray diagrams.'),
          onAction: () async => const ZuroAsk(chatId: 41, reply: 'Building it now.'),
        ),
      );
      await tester.pump();
      expect(find.text('Kabir is steady.'), findsOneWidget);
      expect(find.text('Next: Revisit ray diagrams.'), findsOneWidget);

      await tester.tap(find.text('Make a practice set'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Building it now.'), findsOneWidget);
      expect(find.text('Open in Zuro'), findsOneWidget);
    });

    testWidgets('says plainly when Zuro is down, keeping the report line', (tester) async {
      await pump(tester, ZuroBlock(overline: "Zuro's read on Kabir", text: "Zuro's read on Kabir goes here.", read: () async => throw const ZuroFailure(unavailable: true)));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text("Zuro's read on Kabir goes here."), findsOneWidget);
      expect(find.text("Zuro couldn't answer just now. Try again in a minute."), findsOneWidget);
    });
  });
}
