import 'package:tarklo/api/models/assignments.dart';
import 'package:tarklo/api/models/classes.dart';
import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/doubts.dart';
import 'package:tarklo/api/models/json.dart';

// Percent values (pct) are 0–100 with one decimal, or null when there is no data.
// "Change" values are differences in percentage points between the last 4 weeks and the 4 before.

class ReportClass {
  const ReportClass({required this.id, required this.name, this.studentCount = 0});

  factory ReportClass.fromJson(Json json) => ReportClass(id: readInt(json['id']), name: readString(json['name']), studentCount: readInt(json['studentCount']));

  final int id;
  final String name;
  final int studentCount;

  Json toJson() => {'id': id, 'name': name, 'studentCount': studentCount};
}

class ClassAverage {
  const ClassAverage({required this.classId, this.average});

  factory ClassAverage.fromJson(Json json) => ClassAverage(classId: readInt(json['classId']), average: readDoubleOrNull(json['average']));

  final int classId;
  final double? average;

  Json toJson() => {'classId': classId, 'average': average};
}

class WeeklyAverage {
  const WeeklyAverage({required this.weekStart, this.overall, this.byClass = const []});

  factory WeeklyAverage.fromJson(Json json) =>
      WeeklyAverage(weekStart: readDate(json['weekStart']), overall: readDoubleOrNull(json['overall']), byClass: readList(json['byClass'], ClassAverage.fromJson));

  /// Monday of the week.
  final DateTime weekStart;
  final double? overall;
  final List<ClassAverage> byClass;

  Json toJson() => {
    'weekStart': writeDate(weekStart),
    'overall': overall,
    'byClass': [for (final c in byClass) c.toJson()],
  };
}

/// A chapter is the bank the question came from.
class ChapterAverage {
  const ChapterAverage({required this.bankId, required this.name, this.average, this.answered = 0});

  factory ChapterAverage.fromJson(Json json) =>
      ChapterAverage(bankId: readInt(json['bankId']), name: readString(json['name']), average: readDoubleOrNull(json['average']), answered: readInt(json['answered']));

  final int bankId;
  final String name;
  final double? average;
  final int answered;

  Json toJson() => {'bankId': bankId, 'name': name, 'average': average, 'answered': answered};
}

class WeakestChapter {
  const WeakestChapter({required this.bankId, required this.name, this.average, this.classId, this.className = ''});

  factory WeakestChapter.fromJson(Json json) => WeakestChapter(
    bankId: readInt(json['bankId']),
    name: readString(json['name']),
    average: readDoubleOrNull(json['average']),
    classId: readIntOrNull(json['classId']),
    className: readString(json['className']),
  );

  final int bankId;
  final String name;
  final double? average;
  final int? classId;
  final String className;

  Json toJson() => {'bankId': bankId, 'name': name, 'average': average, 'classId': classId, 'className': className};
}

/// Most recent due-passed assignment with at least one marked submission.
class LatestTest {
  const LatestTest({required this.assignmentId, required this.title, this.className = '', required this.dueAt, this.scores = const []});

  factory LatestTest.fromJson(Json json) => LatestTest(
    assignmentId: readInt(json['assignmentId']),
    title: readString(json['title']),
    className: readString(json['className']),
    dueAt: readDateTime(json['dueAt']),
    scores: readDoubleList(json['scores']),
  );

  final int assignmentId;
  final String title;
  final String className;
  final DateTime dueAt;

  /// Percent per marked submission.
  final List<double> scores;

  Json toJson() => {'assignmentId': assignmentId, 'title': title, 'className': className, 'dueAt': writeDateTime(dueAt), 'scores': scores};
}

class TypeAverages {
  const TypeAverages({this.mcq, this.msq, this.nat, this.subjective});

  factory TypeAverages.fromJson(Json json) =>
      TypeAverages(mcq: readDoubleOrNull(json['mcq']), msq: readDoubleOrNull(json['msq']), nat: readDoubleOrNull(json['nat']), subjective: readDoubleOrNull(json['subjective']));

  final double? mcq;
  final double? msq;
  final double? nat;
  final double? subjective;

  /// Null for types the report doesn't break out (fill_blank, match, ordering).
  double? of(QuestionType type) => switch (type) {
    QuestionType.mcq => mcq,
    QuestionType.msq => msq,
    QuestionType.nat => nat,
    QuestionType.subjective => subjective,
    QuestionType.fillBlank || QuestionType.match || QuestionType.ordering => null,
  };

  Json toJson() => {'mcq': mcq, 'msq': msq, 'nat': nat, 'subjective': subjective};
}

/// A student ≥10 points below their class average, or whose trend dropped ≥10 points. Worst first.
class WatchlistStudent {
  const WatchlistStudent({required this.student, required this.classId, this.className = '', this.average, this.drop = 0, this.trend = const [], this.weakestChapter = ''});

  factory WatchlistStudent.fromJson(Json json) => WatchlistStudent(
    student: UserRef.fromJson(asJson(json['student'])),
    classId: readInt(json['classId']),
    className: readString(json['className']),
    average: readDoubleOrNull(json['average']),
    drop: readDouble(json['drop']),
    trend: readDoubleList(json['trend']),
    weakestChapter: readString(json['weakestChapter']),
  );

  final UserRef student;
  final int classId;
  final String className;
  final double? average;

  /// Points below the class average (or the trend drop).
  final double drop;
  final List<double> trend;
  final String weakestChapter;

  Json toJson() => {'student': student.toJson(), 'classId': classId, 'className': className, 'average': average, 'drop': drop, 'trend': trend, 'weakestChapter': weakestChapter};
}

class ReportOverview {
  const ReportOverview({
    this.classes = const [],
    this.weeks = 12,
    required this.from,
    required this.to,
    this.average,
    this.averageChange,
    this.onTimeRate,
    this.onTimeChange,
    this.answersMarked = 0,
    this.autoMarked = 0,
    this.weekly = const [],
    this.chapters = const [],
    this.weakestChapter,
    this.latestTest,
    this.byType = const TypeAverages(),
    this.watchlist = const [],
  });

  factory ReportOverview.fromJson(Json json) => ReportOverview(
    classes: readList(json['classes'], ReportClass.fromJson),
    weeks: readInt(json['weeks'], 12),
    from: readDate(json['from']),
    to: readDate(json['to']),
    average: readDoubleOrNull(json['average']),
    averageChange: readDoubleOrNull(json['averageChange']),
    onTimeRate: readDoubleOrNull(json['onTimeRate']),
    onTimeChange: readDoubleOrNull(json['onTimeChange']),
    answersMarked: readInt(json['answersMarked']),
    autoMarked: readInt(json['autoMarked']),
    weekly: readList(json['weekly'], WeeklyAverage.fromJson),
    chapters: readList(json['chapters'], ChapterAverage.fromJson),
    weakestChapter: readObjectOrNull(json['weakestChapter'], WeakestChapter.fromJson),
    latestTest: readObjectOrNull(json['latestTest'], LatestTest.fromJson),
    byType: TypeAverages.fromJson(asJson(json['byType'])),
    watchlist: readList(json['watchlist'], WatchlistStudent.fromJson),
  );

  /// The classes in scope.
  final List<ReportClass> classes;
  final int weeks;
  final DateTime from;
  final DateTime to;
  final double? average;
  final double? averageChange;
  final double? onTimeRate;
  final double? onTimeChange;

  /// Answers marked in the period, and how many of those were auto-marked.
  final int answersMarked;
  final int autoMarked;

  /// One per week in the period, oldest first.
  final List<WeeklyAverage> weekly;

  /// Lowest average first.
  final List<ChapterAverage> chapters;
  final WeakestChapter? weakestChapter;
  final LatestTest? latestTest;
  final TypeAverages byType;
  final List<WatchlistStudent> watchlist;

  Json toJson() => {
    'classes': [for (final c in classes) c.toJson()],
    'weeks': weeks,
    'from': writeDate(from),
    'to': writeDate(to),
    'average': average,
    'averageChange': averageChange,
    'onTimeRate': onTimeRate,
    'onTimeChange': onTimeChange,
    'answersMarked': answersMarked,
    'autoMarked': autoMarked,
    'weekly': [for (final w in weekly) w.toJson()],
    'chapters': [for (final c in chapters) c.toJson()],
    'weakestChapter': weakestChapter?.toJson(),
    'latestTest': latestTest?.toJson(),
    'byType': byType.toJson(),
    'watchlist': [for (final w in watchlist) w.toJson()],
  };
}

// ---- Student report ----

class StudentReportClass {
  const StudentReportClass({required this.id, required this.name, this.subject = ''});

  factory StudentReportClass.fromJson(Json json) => StudentReportClass(id: readInt(json['id']), name: readString(json['name']), subject: readString(json['subject']));

  final int id;
  final String name;
  final String subject;

  Json toJson() => {'id': id, 'name': name, 'subject': subject};
}

class HandIns {
  const HandIns({this.total = 0, this.onTime = 0, this.late = 0, this.missing = 0});

  factory HandIns.fromJson(Json json) => HandIns(total: readInt(json['total']), onTime: readInt(json['onTime']), late: readInt(json['late']), missing: readInt(json['missing']));

  final int total;
  final int onTime;
  final int late;
  final int missing;

  Json toJson() => {'total': total, 'onTime': onTime, 'late': late, 'missing': missing};
}

class Standing {
  const Standing({required this.rank, required this.of});

  factory Standing.fromJson(Json json) => Standing(rank: readInt(json['rank']), of: readInt(json['of']));

  final int rank;
  final int of;

  Json toJson() => {'rank': rank, 'of': of};
}

class StudentWork {
  const StudentWork({required this.assignmentId, required this.title, this.dueAt, this.percent, this.classAverage, this.status = SubmissionStatus.none});

  factory StudentWork.fromJson(Json json) => StudentWork(
    assignmentId: readInt(json['assignmentId']),
    title: readString(json['title']),
    dueAt: readDateTimeOrNull(json['dueAt']),
    percent: readDoubleOrNull(json['percent']),
    classAverage: readDoubleOrNull(json['classAverage']),
    status: SubmissionStatus.fromWire(json['status']),
  );

  final int assignmentId;
  final String title;
  final DateTime? dueAt;
  final double? percent;
  final double? classAverage;
  final SubmissionStatus status;

  Json toJson() => {'assignmentId': assignmentId, 'title': title, 'dueAt': writeDateTimeOrNull(dueAt), 'percent': percent, 'classAverage': classAverage, 'status': status.wire};
}

class StudentChapter {
  const StudentChapter({required this.bankId, required this.name, this.percent, this.classAverage});

  factory StudentChapter.fromJson(Json json) => StudentChapter(
    bankId: readInt(json['bankId']),
    name: readString(json['name']),
    percent: readDoubleOrNull(json['percent']),
    classAverage: readDoubleOrNull(json['classAverage']),
  );

  final int bankId;
  final String name;
  final double? percent;
  final double? classAverage;

  Json toJson() => {'bankId': bankId, 'name': name, 'percent': percent, 'classAverage': classAverage};
}

class LostMarks {
  const LostMarks({required this.type, this.lost = 0, this.possible = 0});

  factory LostMarks.fromJson(Json json) => LostMarks(type: QuestionType.fromWire(json['type']), lost: readDouble(json['lost']), possible: readDouble(json['possible']));

  final QuestionType type;
  final double lost;
  final double possible;

  Json toJson() => {'type': type.wire, 'lost': lost, 'possible': possible};
}

class StudentReport {
  const StudentReport({
    required this.student,
    this.email = '',
    this.rollNo = '',
    required this.classInfo,
    this.average,
    this.classAverage,
    this.averageChange,
    this.handIns = const HandIns(),
    this.standing,
    this.work = const [],
    this.chapters = const [],
    this.lostMarks = const [],
    this.folioRead,
    this.practice,
  });

  factory StudentReport.fromJson(Json json) => StudentReport(
    student: UserRef.fromJson(asJson(json['student'])),
    email: readString(json['email']),
    rollNo: readString(json['rollNo']),
    classInfo: StudentReportClass.fromJson(asJson(json['class'])),
    average: readDoubleOrNull(json['average']),
    classAverage: readDoubleOrNull(json['classAverage']),
    averageChange: readDoubleOrNull(json['averageChange']),
    handIns: HandIns.fromJson(asJson(json['handIns'])),
    standing: readObjectOrNull(json['standing'], Standing.fromJson),
    work: readList(json['work'], StudentWork.fromJson),
    chapters: readList(json['chapters'], StudentChapter.fromJson),
    lostMarks: readList(json['lostMarks'], LostMarks.fromJson),
    folioRead: json['folioRead'],
    practice: json['practice'],
  );

  final UserRef student;
  final String email;
  final String rollNo;

  /// The `class` field on the wire.
  final StudentReportClass classInfo;
  final double? average;
  final double? classAverage;
  final double? averageChange;
  final HandIns handIns;
  final Standing? standing;

  /// Oldest first.
  final List<StudentWork> work;
  final List<StudentChapter> chapters;
  final List<LostMarks> lostMarks;

  /// Reserved for the Folio service; always null for now.
  final Object? folioRead;

  /// Reserved for the Folio service; always null for now.
  final Object? practice;

  Json toJson() => {
    'student': student.toJson(),
    'email': email,
    'rollNo': rollNo,
    'class': classInfo.toJson(),
    'average': average,
    'classAverage': classAverage,
    'averageChange': averageChange,
    'handIns': handIns.toJson(),
    'standing': standing?.toJson(),
    'work': [for (final w in work) w.toJson()],
    'chapters': [for (final c in chapters) c.toJson()],
    'lostMarks': [for (final l in lostMarks) l.toJson()],
    'folioRead': folioRead,
    'practice': practice,
  };
}

// ---- Teacher home ----

class HomeTeacher {
  const HomeTeacher({this.firstName = '', this.lastName = '', this.subjects = const []});

  factory HomeTeacher.fromJson(Json json) =>
      HomeTeacher(firstName: readString(json['firstName']), lastName: readString(json['lastName']), subjects: readStringList(json['subjects']));

  final String firstName;
  final String lastName;
  final List<String> subjects;

  Json toJson() => {'firstName': firstName, 'lastName': lastName, 'subjects': subjects};
}

/// Marking batches (due-passed assignments with work to mark) plus today's sessions.
class HomeTasks {
  const HomeTasks({this.done = 0, this.total = 0, this.minutesLeft = 0});

  factory HomeTasks.fromJson(Json json) => HomeTasks(done: readInt(json['done']), total: readInt(json['total']), minutesLeft: readInt(json['minutesLeft']));

  final int done;
  final int total;

  /// ceil(1.5 × unmarked written answers) + 10 × open sessions.
  final int minutesLeft;

  Json toJson() => {'done': done, 'total': total, 'minutesLeft': minutesLeft};
}

class NextUpSample {
  const NextUpSample({required this.studentName, required this.position, this.response = '', this.score, this.points = 0});

  factory NextUpSample.fromJson(Json json) => NextUpSample(
    studentName: readString(json['studentName']),
    position: readInt(json['position']),
    response: readString(json['response']),
    score: readDoubleOrNull(json['score']),
    points: readInt(json['points']),
  );

  final String studentName;
  final int position;
  final String response;
  final double? score;
  final int points;

  Json toJson() => {'studentName': studentName, 'position': position, 'response': response, 'score': score, 'points': points};
}

/// The to-mark assignment with the most unmarked written answers (ties: earliest due).
class NextUp {
  const NextUp({
    required this.assignmentId,
    required this.title,
    required this.classId,
    this.className = '',
    this.toMark = 0,
    this.writtenToMark = 0,
    this.estimateMinutes = 0,
    this.sample,
  });

  factory NextUp.fromJson(Json json) => NextUp(
    assignmentId: readInt(json['assignmentId']),
    title: readString(json['title']),
    classId: readInt(json['classId']),
    className: readString(json['className']),
    toMark: readInt(json['toMark']),
    writtenToMark: readInt(json['writtenToMark']),
    estimateMinutes: readInt(json['estimateMinutes']),
    sample: readObjectOrNull(json['sample'], NextUpSample.fromJson),
  );

  final int assignmentId;
  final String title;
  final int classId;
  final String className;
  final int toMark;
  final int writtenToMark;
  final int estimateMinutes;
  final NextUpSample? sample;

  Json toJson() => {
    'assignmentId': assignmentId,
    'title': title,
    'classId': classId,
    'className': className,
    'toMark': toMark,
    'writtenToMark': writtenToMark,
    'estimateMinutes': estimateMinutes,
    'sample': sample?.toJson(),
  };
}

class HomeTomorrow {
  const HomeTomorrow({required this.date, this.sessions = const []});

  factory HomeTomorrow.fromJson(Json json) => HomeTomorrow(date: readDate(json['date']), sessions: readList(json['sessions'], Session.fromJson));

  final DateTime date;
  final List<Session> sessions;

  Json toJson() => {
    'date': writeDate(date),
    'sessions': [for (final s in sessions) s.toJson()],
  };
}

/// The (class, chapter) with the lowest average in the last 4 weeks; [students] are up to 4 lowest on it.
class NeedsYou {
  const NeedsYou({required this.classId, this.className = '', required this.bankId, this.chapter = '', this.average, this.students = const []});

  factory NeedsYou.fromJson(Json json) => NeedsYou(
    classId: readInt(json['classId']),
    className: readString(json['className']),
    bankId: readInt(json['bankId']),
    chapter: readString(json['chapter']),
    average: readDoubleOrNull(json['average']),
    students: readList(json['students'], UserRef.fromJson),
  );

  final int classId;
  final String className;
  final int bankId;
  final String chapter;
  final double? average;
  final List<UserRef> students;

  Json toJson() => {
    'classId': classId,
    'className': className,
    'bankId': bankId,
    'chapter': chapter,
    'average': average,
    'students': [for (final s in students) s.toJson()],
  };
}

class HomeDay {
  const HomeDay({required this.date, this.marked = 0, this.autoMarked = 0});

  factory HomeDay.fromJson(Json json) => HomeDay(date: readDate(json['date']), marked: readInt(json['marked']), autoMarked: readInt(json['autoMarked']));

  final DateTime date;
  final int marked;
  final int autoMarked;

  Json toJson() => {'date': writeDate(date), 'marked': marked, 'autoMarked': autoMarked};
}

class HomeWeek {
  const HomeWeek({this.days = const [], this.estimatedMinutesSaved = 0});

  factory HomeWeek.fromJson(Json json) => HomeWeek(days: readList(json['days'], HomeDay.fromJson), estimatedMinutesSaved: readInt(json['estimatedMinutesSaved']));

  /// Monday to today.
  final List<HomeDay> days;

  /// round(autoMarked × 0.5).
  final int estimatedMinutesSaved;

  Json toJson() => {
    'days': [for (final d in days) d.toJson()],
    'estimatedMinutesSaved': estimatedMinutesSaved,
  };
}

class HomeCounts {
  const HomeCounts({this.classes = 0, this.students = 0, this.toMark = 0});

  factory HomeCounts.fromJson(Json json) => HomeCounts(classes: readInt(json['classes']), students: readInt(json['students']), toMark: readInt(json['toMark']));

  final int classes;
  final int students;
  final int toMark;

  Json toJson() => {'classes': classes, 'students': students, 'toMark': toMark};
}

/// Open doubts on the teacher home.
class HomeDoubts {
  const HomeDoubts({this.open = 0, this.students = const [], this.topGroup});

  factory HomeDoubts.fromJson(Json json) =>
      HomeDoubts(open: readInt(json['open']), students: readList(json['students'], UserRef.fromJson), topGroup: readObjectOrNull(json['topGroup'], DoubtGroup.fromJson));

  final int open;

  /// Everyone with an open doubt, most recent first.
  final List<UserRef> students;
  final DoubtGroup? topGroup;

  Json toJson() => {
    'open': open,
    'students': [for (final s in students) s.toJson()],
    'topGroup': topGroup?.toJson(),
  };
}

class HomeToday {
  const HomeToday({
    this.teacher = const HomeTeacher(),
    required this.date,
    this.tasks = const HomeTasks(),
    this.nextUp,
    required this.tomorrow,
    this.needsYou,
    this.week = const HomeWeek(),
    this.counts = const HomeCounts(),
    this.doubts = const HomeDoubts(),
  });

  factory HomeToday.fromJson(Json json) => HomeToday(
    teacher: HomeTeacher.fromJson(asJson(json['teacher'])),
    date: readDate(json['date']),
    tasks: HomeTasks.fromJson(asJson(json['tasks'])),
    nextUp: readObjectOrNull(json['nextUp'], NextUp.fromJson),
    tomorrow: HomeTomorrow.fromJson(asJson(json['tomorrow'])),
    needsYou: readObjectOrNull(json['needsYou'], NeedsYou.fromJson),
    week: HomeWeek.fromJson(asJson(json['week'])),
    counts: HomeCounts.fromJson(asJson(json['counts'])),
    doubts: HomeDoubts.fromJson(asJson(json['doubts'])),
  );

  final HomeTeacher teacher;
  final DateTime date;
  final HomeTasks tasks;
  final NextUp? nextUp;
  final HomeTomorrow tomorrow;
  final NeedsYou? needsYou;
  final HomeWeek week;
  final HomeCounts counts;
  final HomeDoubts doubts;

  Json toJson() => {
    'teacher': teacher.toJson(),
    'date': writeDate(date),
    'tasks': tasks.toJson(),
    'nextUp': nextUp?.toJson(),
    'tomorrow': tomorrow.toJson(),
    'needsYou': needsYou?.toJson(),
    'week': week.toJson(),
    'counts': counts.toJson(),
    'doubts': doubts.toJson(),
  };
}

// ---- Student overview (/me/today) ----

/// One homework card on the student overview; the same shape as `GET /me/assignments` rows.
typedef HomeworkItem = StudentAssignment;

/// A class post on the student overview. [post] has its `classId` filled from [classInfo].
class ClassPostItem {
  const ClassPostItem({required this.classInfo, required this.post});

  factory ClassPostItem.fromJson(Json json) {
    final classInfo = ClassRef.fromJson(asJson(json['class']));
    return ClassPostItem(classInfo: classInfo, post: Post.fromJson({...asJson(json['post']), 'classId': classInfo.id}));
  }

  /// The `class` field on the wire.
  final ClassRef classInfo;
  final Post post;

  Json toJson() => {
    'class': classInfo.toJson(),
    'post': {
      'id': post.id,
      'author': post.author.toJson(),
      'title': post.title,
      'body': post.body,
      'attachmentName': post.attachmentName,
      'pinned': post.pinned,
      'createdAt': writeDateTime(post.createdAt),
    },
  };
}

class TimetableEntry {
  const TimetableEntry({required this.session, this.attendance, this.now = false});

  factory TimetableEntry.fromJson(Json json) =>
      TimetableEntry(session: Session.fromJson(asJson(json['session'])), attendance: AttendanceStatus.fromWireOrNull(json['attendance']), now: readBool(json['now']));

  final Session session;

  /// Null until marked.
  final AttendanceStatus? attendance;

  /// Happening now.
  final bool now;

  Json toJson() => {'session': session.toJson(), 'attendance': attendance?.wire, 'now': now};
}

class TodayDoubts {
  const TodayDoubts({this.open = 0, this.answered = 0, this.latest = const []});

  factory TodayDoubts.fromJson(Json json) => TodayDoubts(open: readInt(json['open']), answered: readInt(json['answered']), latest: readList(json['latest'], Doubt.fromJson));

  final int open;
  final int answered;

  /// Up to 2.
  final List<Doubt> latest;

  Json toJson() => {
    'open': open,
    'answered': answered,
    'latest': [for (final d in latest) d.toJson()],
  };
}

class TodayWeek {
  const TodayWeek({this.handedIn = 0, this.due = 0, this.average});

  factory TodayWeek.fromJson(Json json) => TodayWeek(handedIn: readInt(json['handedIn']), due: readInt(json['due']), average: readDoubleOrNull(json['average']));

  final int handedIn;
  final int due;
  final double? average;

  Json toJson() => {'handedIn': handedIn, 'due': due, 'average': average};
}

/// `GET /me/today`: the student overview.
class TodayStudent {
  const TodayStudent({
    this.firstName = '',
    required this.date,
    this.streak = 0,
    this.homework = const [],
    this.justMarked,
    this.posts = const [],
    this.timetable = const [],
    this.doubts = const TodayDoubts(),
    this.week = const TodayWeek(),
  });

  factory TodayStudent.fromJson(Json json) => TodayStudent(
    firstName: readString(json['firstName']),
    date: readDate(json['date']),
    streak: readInt(json['streak']),
    homework: readList(json['homework'], StudentAssignment.fromJson),
    justMarked: readObjectOrNull(json['justMarked'], StudentAssignment.fromJson),
    posts: readList(json['posts'], ClassPostItem.fromJson),
    timetable: readList(json['timetable'], TimetableEntry.fromJson),
    doubts: TodayDoubts.fromJson(asJson(json['doubts'])),
    week: TodayWeek.fromJson(asJson(json['week'])),
  );

  final String firstName;
  final DateTime date;
  final int streak;

  /// Up to 3: in progress first, then to do by due date.
  final List<HomeworkItem> homework;

  /// Latest released in the last 7 days.
  final HomeworkItem? justMarked;

  /// Latest 3 across classes.
  final List<ClassPostItem> posts;

  /// Today's sessions.
  final List<TimetableEntry> timetable;
  final TodayDoubts doubts;
  final TodayWeek week;

  Json toJson() => {
    'firstName': firstName,
    'date': writeDate(date),
    'streak': streak,
    'homework': [for (final h in homework) h.toJson()],
    'justMarked': justMarked?.toJson(),
    'posts': [for (final p in posts) p.toJson()],
    'timetable': [for (final t in timetable) t.toJson()],
    'doubts': doubts.toJson(),
    'week': week.toJson(),
  };
}

// ---- Student progress (/me/progress) ----

class OnTimeStats {
  const OnTimeStats({this.onTime = 0, this.total = 0, this.missed = 0});

  factory OnTimeStats.fromJson(Json json) => OnTimeStats(onTime: readInt(json['onTime']), total: readInt(json['total']), missed: readInt(json['missed']));

  final int onTime;
  final int total;
  final int missed;

  Json toJson() => {'onTime': onTime, 'total': total, 'missed': missed};
}

/// Consecutive days with any activity (hand-in or saved answer), ending today or yesterday.
class Streak {
  const Streak({this.current = 0, this.best = 0});

  factory Streak.fromJson(Json json) => Streak(current: readInt(json['current']), best: readInt(json['best']));

  final int current;
  final int best;

  Json toJson() => {'current': current, 'best': best};
}

class ProgressMark {
  const ProgressMark({required this.assignmentId, this.title = '', this.dueAt, this.percent});

  factory ProgressMark.fromJson(Json json) => ProgressMark(
    assignmentId: readInt(json['assignmentId']),
    title: readString(json['title']),
    dueAt: readDateTimeOrNull(json['dueAt']),
    percent: readDoubleOrNull(json['percent']),
  );

  final int assignmentId;
  final String title;
  final DateTime? dueAt;
  final double? percent;

  Json toJson() => {'assignmentId': assignmentId, 'title': title, 'dueAt': writeDateTimeOrNull(dueAt), 'percent': percent};
}

class ProgressChapter {
  const ProgressChapter({required this.bankId, this.name = '', required this.classId, this.subject = '', this.percent});

  factory ProgressChapter.fromJson(Json json) => ProgressChapter(
    bankId: readInt(json['bankId']),
    name: readString(json['name']),
    classId: readInt(json['classId']),
    subject: readString(json['subject']),
    percent: readDoubleOrNull(json['percent']),
  );

  final int bankId;
  final String name;
  final int classId;
  final String subject;
  final double? percent;

  Json toJson() => {'bankId': bankId, 'name': name, 'classId': classId, 'subject': subject, 'percent': percent};
}

/// A marking point the student most often missed.
class MissedPoint {
  const MissedPoint({required this.text, this.count = 0});

  factory MissedPoint.fromJson(Json json) => MissedPoint(text: readString(json['text']), count: readInt(json['count']));

  final String text;
  final int count;

  Json toJson() => {'text': text, 'count': count};
}

class ActivityDay {
  const ActivityDay({required this.date, this.count = 0});

  factory ActivityDay.fromJson(Json json) => ActivityDay(date: readDate(json['date']), count: readInt(json['count']));

  final DateTime date;

  /// Hand-ins plus saved answers.
  final int count;

  Json toJson() => {'date': writeDate(date), 'count': count};
}

/// `GET /me/progress`.
class StudentProgress {
  const StudentProgress({
    this.classes = const [],
    this.average,
    this.averageChange,
    this.onTime = const OnTimeStats(),
    this.streak = const Streak(),
    this.marks = const [],
    this.ownAverage,
    this.chapters = const [],
    this.lostMarks = const [],
    this.missedPoints = const [],
    this.activity = const [],
    this.goal,
    this.doodleMinutes,
  });

  factory StudentProgress.fromJson(Json json) => StudentProgress(
    classes: readList(json['classes'], ClassRef.fromJson),
    average: readDoubleOrNull(json['average']),
    averageChange: readDoubleOrNull(json['averageChange']),
    onTime: OnTimeStats.fromJson(asJson(json['onTime'])),
    streak: Streak.fromJson(asJson(json['streak'])),
    marks: readList(json['marks'], ProgressMark.fromJson),
    ownAverage: readDoubleOrNull(json['ownAverage']),
    chapters: readList(json['chapters'], ProgressChapter.fromJson),
    lostMarks: readList(json['lostMarks'], LostMarks.fromJson),
    missedPoints: readList(json['missedPoints'], MissedPoint.fromJson),
    activity: readList(json['activity'], ActivityDay.fromJson),
    goal: readObjectOrNull(json['goal'], StudyGoal.fromJson),
    doodleMinutes: json['doodleMinutes'],
  );

  final List<ClassRef> classes;
  final double? average;

  /// Last 90 days vs the 90 before.
  final double? averageChange;
  final OnTimeStats onTime;
  final Streak streak;

  /// Last 8 marked, oldest first.
  final List<ProgressMark> marks;
  final double? ownAverage;

  /// Weakest first.
  final List<ProgressChapter> chapters;
  final List<LostMarks> lostMarks;

  /// Top 5.
  final List<MissedPoint> missedPoints;

  /// Last 56 days.
  final List<ActivityDay> activity;
  final StudyGoal? goal;

  /// Reserved for the Doodle service; always null for now.
  final Object? doodleMinutes;

  Json toJson() => {
    'classes': [for (final c in classes) c.toJson()],
    'average': average,
    'averageChange': averageChange,
    'onTime': onTime.toJson(),
    'streak': streak.toJson(),
    'marks': [for (final m in marks) m.toJson()],
    'ownAverage': ownAverage,
    'chapters': [for (final c in chapters) c.toJson()],
    'lostMarks': [for (final l in lostMarks) l.toJson()],
    'missedPoints': [for (final m in missedPoints) m.toJson()],
    'activity': [for (final a in activity) a.toJson()],
    'goal': goal?.toJson(),
    'doodleMinutes': doodleMinutes,
  };
}
