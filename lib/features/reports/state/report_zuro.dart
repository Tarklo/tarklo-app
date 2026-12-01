// What the reports page asks Zuro: a written read on a student or a chapter, a note to a
// student's parents, and a practice set. Reads and notes run Zuro's agents straight from the
// numbers the page already shows; a practice set goes through a Zuro chat, so it is built in the
// background and lands in that chat and the bell.

import 'dart:async';

import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_language.dart';
import 'package:tarklo/i18n/app_locale.dart';

/// Zuro's reading of a report.
class ZuroRead {
  const ZuroRead({required this.headline, this.points = const [], this.nextStep = ''});

  factory ZuroRead.fromJson(Json json) => ZuroRead(headline: readString(json['headline']), points: readStringList(json['points']), nextStep: readString(json['nextStep']));

  final String headline;
  final List<String> points;
  final String nextStep;
}

/// Zuro's answer to a practice-set request, in the chat it opened.
class ZuroAsk {
  const ZuroAsk({required this.chatId, required this.reply});

  final int chatId;
  final String reply;
}

/// Why Zuro couldn't help.
class ZuroFailure implements Exception {
  const ZuroFailure({required this.unavailable});

  /// No model could answer (the AI service is down or not set up), as opposed to another error.
  final bool unavailable;

  static ZuroFailure from(Object e) => ZuroFailure(unavailable: e is ApiException && (e.statusCode == 503 || e.statusCode == 502));
}

class ReportZuro {
  ReportZuro({TarkloApi? api}) : _api = api ?? TarkloApi.instance;

  final TarkloApi _api;

  static ReportZuro instance = ReportZuro();

  /// Reads already made this session, so going back to a student doesn't ask again.
  final Map<String, ZuroRead> _reads = {};

  ZuroRead? cachedRead(String key) => _reads[key];

  static String chapterKey(int bankId, String scopeName, int weeks) => 'chapter|$bankId|$scopeName|$weeks'; // i18n-ignore

  Future<ZuroRead> _read(String key, Json body) async {
    final hit = _reads[key];
    if (hit != null) return hit;
    try {
      final read = ZuroRead.fromJson(await _api.zuro.runAgent('report_narrator', body)); // i18n-ignore
      if (read.headline.trim().isEmpty) throw const ZuroFailure(unavailable: false);
      return _reads[key] = read;
    } on ZuroFailure {
      rethrow;
    } catch (e) {
      throw ZuroFailure.from(e);
    }
  }

  /// Zuro's read on one student: what's going well, the chapter to work on, what to do next.
  Future<ZuroRead> studentRead(StudentReport r, {required int weeks}) => _read('student|${r.student.id}|${r.classInfo.id}|$weeks' /* i18n-ignore */, {
    'scope': 'student', // i18n-ignore
    'name': r.student.name,
    'data': studentFacts(r, weeks: weeks),
  });

  /// Zuro's read on one chapter across the classes in view.
  Future<ZuroRead> chapterRead(ChapterAverage c, {required String scopeName, required int weeks, ChapterAverage? classAverage}) => _read(chapterKey(c.bankId, scopeName, weeks), {
    'scope': 'chapter', // i18n-ignore
    'name': c.name,
    'data': {'classes': scopeName, 'periodWeeks': weeks, 'averagePercent': ?c.average?.round(), 'answersMarked': c.answered},
  });

  /// A short note to the student's parents from the report's facts, in the UI language where
  /// Zuro can write it (Hindi), otherwise English. The teacher reads and copies it; nothing is sent.
  Future<String> parentNote(StudentReport r, {required int weeks, String teacherName = ''}) async {
    try {
      final out = await _api.zuro.runAgent('notes', {
        'kind': 'parent_note', // i18n-ignore
        'studentName': r.student.name,
        'className': r.classInfo.name,
        'teacherName': teacherName,
        'facts': parentFacts(r, weeks: weeks),
        'language': AppLanguage.current == AppLocale.hi ? 'hi' : 'en', // i18n-ignore
        'channel': 'app', // i18n-ignore
      });
      final text = readString(out['text']).trim();
      if (text.isEmpty) throw const ZuroFailure(unavailable: false);
      return text;
    } on ZuroFailure {
      rethrow;
    } catch (e) {
      throw ZuroFailure.from(e);
    }
  }

  /// Opens a Zuro chat with [context] attached and asks for a practice set. Zuro answers at once
  /// (it builds the set in the background), so this returns its reply and the chat to open.
  Future<ZuroAsk> askPractice({required String message, required List<ContextChip> context, required String title}) async {
    final int chatId;
    try {
      chatId = (await _api.zuro.createChat(title: title, context: context)).id;
    } catch (e) {
      throw ZuroFailure.from(e);
    }
    final reply = StringBuffer();
    try {
      await for (final e in _api.zuro.streamMessage(chatId, text: message, context: context)) {
        switch (e) {
          case StreamToken(:final text):
            reply.write(text);
          case StreamDone(:final message):
            return ZuroAsk(chatId: chatId, reply: message.text.trim().isNotEmpty ? message.text.trim() : reply.toString().trim());
          case StreamError(:final code):
            throw ZuroFailure(unavailable: code == StreamError.aiUnavailable);
          default:
            break;
        }
      }
    } on ZuroFailure {
      rethrow;
    } catch (e) {
      throw ZuroFailure.from(e);
    }
    return ZuroAsk(chatId: chatId, reply: reply.toString().trim());
  }
}

String _pct(double? v) => v == null ? 'none' : '${v.round()}%'; // i18n-ignore

/// The student's numbers, as the report shows them, for Zuro's read.
Json studentFacts(StudentReport r, {required int weeks}) => {
  'class': r.classInfo.name,
  'subject': r.classInfo.subject,
  'periodWeeks': weeks,
  'averagePercent': ?r.average?.round(),
  'classAveragePercent': ?r.classAverage?.round(),
  'averageChange': ?r.averageChange?.round(),
  'handIns': {'total': r.handIns.total, 'onTime': r.handIns.onTime, 'late': r.handIns.late, 'missing': r.handIns.missing},
  if (r.standing != null) 'standing': {'rank': r.standing!.rank, 'of': r.standing!.of},
  'chapters': [
    for (final c in r.chapters) {'name': c.name, 'percent': ?c.percent?.round(), 'classPercent': ?c.classAverage?.round()},
  ],
  'work': [
    for (final w in r.work.take(12)) {'title': w.title, 'status': w.status.name, 'percent': ?w.percent?.round(), 'classPercent': ?w.classAverage?.round()},
  ],
  'marksLostByType': [
    for (final m in r.lostMarks) {'type': m.type.name, 'lost': m.lost, 'possible': m.possible},
  ],
};

/// Plain facts for a parent note. Only what the report shows; the agent adds nothing else.
List<String> parentFacts(StudentReport r, {required int weeks}) {
  final subject = r.classInfo.subject.isEmpty ? '' : '${r.classInfo.subject} '; // i18n-ignore
  final handed = r.handIns.onTime + r.handIns.late;
  final out = <String>[
    'This note covers ${subject}work in ${r.classInfo.name} over the last $weeks weeks.', // i18n-ignore
    if (r.average != null) 'Average score: ${_pct(r.average)}; the class average is ${_pct(r.classAverage)}.', // i18n-ignore
    if (r.handIns.total > 0)
      'Handed in $handed of ${r.handIns.total} pieces of work, ${r.handIns.onTime} on time${r.handIns.missing > 0 ? ', ${r.handIns.missing} missing' : ''}.', // i18n-ignore
  ];
  final chapters = [...r.chapters.where((c) => c.percent != null)]..sort((a, b) => b.percent!.compareTo(a.percent!));
  if (chapters.length == 1) {
    out.add('Only one chapter marked so far: ${chapters.single.name} at ${_pct(chapters.single.percent)}.'); // i18n-ignore
  } else if (chapters.length > 1) {
    out.add('Best chapter: ${chapters.first.name} at ${_pct(chapters.first.percent)}.'); // i18n-ignore
    out.add('Chapter to work on: ${chapters.last.name} at ${_pct(chapters.last.percent)}.'); // i18n-ignore
  }
  return out;
}

/// What the teacher asks Zuro for a practice set. Saved in the chat, so it stays English (data).
String practiceMessage({required String chapter, String? student, String? className, double? average}) {
  final who = student != null ? ' for $student' : (className != null ? ' for $className' : ''); // i18n-ignore
  final how = average == null ? '' : ' (averaging ${_pct(average)})'; // i18n-ignore
  return 'Make a short practice set on $chapter$who$how, easiest questions first.'; // i18n-ignore
}
