// What the reports page asks Folio: a written read on a student or a chapter, a note to a
// student's parents, and a practice set. Reads and notes run Folio's agents straight from the
// numbers the page already shows; a practice set goes through a Folio chat, so it is built in the
// background and lands in that chat and the bell.

import 'dart:async';

import 'package:tarklo/api/api.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/i18n/app_language.dart';
import 'package:tarklo/i18n/app_locale.dart';

import '../../folio/folio_help.dart';

export '../../folio/folio_help.dart' show FolioAsk, FolioFailure;

/// Folio's reading of a report.
class FolioRead {
  const FolioRead({required this.headline, this.points = const [], this.nextStep = ''});

  factory FolioRead.fromJson(Json json) => FolioRead(headline: readString(json['headline']), points: readStringList(json['points']), nextStep: readString(json['nextStep']));

  final String headline;
  final List<String> points;
  final String nextStep;
}

class ReportFolio {
  ReportFolio({TarkloApi? api}) : _api = api ?? TarkloApi.instance;

  final TarkloApi _api;

  static ReportFolio instance = ReportFolio();

  /// Reads already made this session, so going back to a student doesn't ask again.
  final Map<String, FolioRead> _reads = {};

  FolioRead? cachedRead(String key) => _reads[key];

  static String chapterKey(int bankId, String scopeName, int weeks) => 'chapter|$bankId|$scopeName|$weeks'; // i18n-ignore

  Future<FolioRead> _read(String key, Json body) async {
    final hit = _reads[key];
    if (hit != null) return hit;
    try {
      final read = FolioRead.fromJson(await _api.folio.runAgent('report_narrator', body)); // i18n-ignore
      if (read.headline.trim().isEmpty) throw const FolioFailure(unavailable: false);
      return _reads[key] = read;
    } on FolioFailure {
      rethrow;
    } catch (e) {
      throw FolioFailure.from(e);
    }
  }

  /// Folio's read on one student: what's going well, the chapter to work on, what to do next.
  Future<FolioRead> studentRead(StudentReport r, {required int weeks}) => _read('student|${r.student.id}|${r.classInfo.id}|$weeks' /* i18n-ignore */, {
    'scope': 'student', // i18n-ignore
    'name': r.student.name,
    'data': studentFacts(r, weeks: weeks),
  });

  /// Folio's read on one chapter across the classes in view.
  Future<FolioRead> chapterRead(ChapterAverage c, {required String scopeName, required int weeks, ChapterAverage? classAverage}) => _read(chapterKey(c.bankId, scopeName, weeks), {
    'scope': 'chapter', // i18n-ignore
    'name': c.name,
    'data': {'classes': scopeName, 'periodWeeks': weeks, 'averagePercent': ?c.average?.round(), 'answersMarked': c.answered},
  });

  /// A short note to the student's parents from the report's facts, in the UI language where
  /// Folio can write it (Hindi), otherwise English. The teacher reads and copies it; nothing is sent.
  Future<String> parentNote(StudentReport r, {required int weeks, String teacherName = ''}) async {
    try {
      final out = await _api.folio.runAgent('notes', {
        'kind': 'parent_note', // i18n-ignore
        'studentName': r.student.name,
        'className': r.classInfo.name,
        'teacherName': teacherName,
        'facts': parentFacts(r, weeks: weeks),
        'language': AppLanguage.current == AppLocale.hi ? 'hi' : 'en', // i18n-ignore
        'channel': 'app', // i18n-ignore
      });
      final text = readString(out['text']).trim();
      if (text.isEmpty) throw const FolioFailure(unavailable: false);
      return text;
    } on FolioFailure {
      rethrow;
    } catch (e) {
      throw FolioFailure.from(e);
    }
  }

  /// Opens a Folio chat with [context] attached and asks for a practice set. Folio answers at once
  /// (it builds the set in the background), so this returns its reply and the chat to open.
  Future<FolioAsk> askPractice({required String message, required List<ContextChip> context, required String title}) =>
      FolioHelp(api: _api).askInChat(message: message, context: context, title: title);
}

String _pct(double? v) => v == null ? 'none' : '${v.round()}%'; // i18n-ignore

/// The student's numbers, as the report shows them, for Folio's read.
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

/// What the teacher asks Folio for a practice set. Saved in the chat, so it stays English (data).
String practiceMessage({required String chapter, String? student, String? className, double? average}) {
  final who = student != null ? ' for $student' : (className != null ? ' for $className' : ''); // i18n-ignore
  final how = average == null ? '' : ' (averaging ${_pct(average)})'; // i18n-ignore
  return 'Make a short practice set on $chapter$who$how, easiest questions first.'; // i18n-ignore
}
