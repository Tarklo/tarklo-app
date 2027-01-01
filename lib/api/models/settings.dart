import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/json.dart';

enum DoodleSpeed {
  slow('slow'),
  normal('normal'),
  fast('fast');

  const DoodleSpeed(this.wire);

  final String wire;

  static DoodleSpeed fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => normal);
}

class NotificationSettings {
  const NotificationSettings({this.newHomework = true, this.dueTomorrow = true, this.marks = true, this.doubtReplies = true, this.quietFrom = '21:00', this.quietTo = '07:00'});

  factory NotificationSettings.fromJson(Json json) => NotificationSettings(
    newHomework: readBool(json['newHomework'], fallback: true),
    dueTomorrow: readBool(json['dueTomorrow'], fallback: true),
    marks: readBool(json['marks'], fallback: true),
    doubtReplies: readBool(json['doubtReplies'], fallback: true),
    quietFrom: readStringOrNull(json['quietFrom']) ?? '21:00',
    quietTo: readStringOrNull(json['quietTo']) ?? '07:00',
  );

  final bool newHomework;
  final bool dueTomorrow;
  final bool marks;
  final bool doubtReplies;

  /// "HH:mm".
  final String quietFrom;
  final String quietTo;

  NotificationSettings copyWith({bool? newHomework, bool? dueTomorrow, bool? marks, bool? doubtReplies, String? quietFrom, String? quietTo}) => NotificationSettings(
    newHomework: newHomework ?? this.newHomework,
    dueTomorrow: dueTomorrow ?? this.dueTomorrow,
    marks: marks ?? this.marks,
    doubtReplies: doubtReplies ?? this.doubtReplies,
    quietFrom: quietFrom ?? this.quietFrom,
    quietTo: quietTo ?? this.quietTo,
  );

  Json toJson() => {'newHomework': newHomework, 'dueTomorrow': dueTomorrow, 'marks': marks, 'doubtReplies': doubtReplies, 'quietFrom': quietFrom, 'quietTo': quietTo};
}

class PrivacySettings {
  const PrivacySettings({this.teachersSeeDoodleChats = false, this.classmatesSeeFullName = false});

  factory PrivacySettings.fromJson(Json json) =>
      PrivacySettings(teachersSeeDoodleChats: readBool(json['teachersSeeDoodleChats']), classmatesSeeFullName: readBool(json['classmatesSeeFullName']));

  final bool teachersSeeDoodleChats;
  final bool classmatesSeeFullName;

  PrivacySettings copyWith({bool? teachersSeeDoodleChats, bool? classmatesSeeFullName}) =>
      PrivacySettings(teachersSeeDoodleChats: teachersSeeDoodleChats ?? this.teachersSeeDoodleChats, classmatesSeeFullName: classmatesSeeFullName ?? this.classmatesSeeFullName);

  Json toJson() => {'teachersSeeDoodleChats': teachersSeeDoodleChats, 'classmatesSeeFullName': classmatesSeeFullName};
}

class FamilySettings {
  const FamilySettings({this.weeklySummary = false});

  factory FamilySettings.fromJson(Json json) => FamilySettings(weeklySummary: readBool(json['weeklySummary']));

  final bool weeklySummary;

  Json toJson() => {'weeklySummary': weeklySummary};
}

// ---- Teacher preferences (the `teacher` part of the settings) ----

enum PaperFormat {
  sections('sections'),
  list('list');

  const PaperFormat(this.wire);

  final String wire;

  static PaperFormat fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => sections);
}

enum RoundMarks {
  whole('whole'),
  half('half');

  const RoundMarks(this.wire);

  final String wire;

  static RoundMarks fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => whole);
}

enum LateWork {
  sevenDays('seven_days'),
  untilClosed('until_closed'),
  none('none');

  const LateWork(this.wire);

  final String wire;

  static LateWork fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => sevenDays);
}

/// The language Folio replies in. The teacher can still speak any language.
enum FolioLanguage {
  en('en'),
  hinglish('hinglish'),
  hi('hi');

  const FolioLanguage(this.wire);

  final String wire;

  static FolioLanguage fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => en);
}

enum FolioVoiceSpeed {
  slower('slower'),
  normal('normal'),
  faster('faster');

  const FolioVoiceSpeed(this.wire);

  final String wire;

  static FolioVoiceSpeed fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => normal);
}

enum WeeklyDay {
  sunday('sunday'),
  saturday('saturday'),
  monday('monday');

  const WeeklyDay(this.wire);

  final String wire;

  static WeeklyDay fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => sunday);
}

/// The events a teacher can route, in the order the notifications table shows them. The id is the
/// key the server stores. Account and billing emails always come and are not here.
enum TeacherEvent {
  homeworkHandedIn('homeworkHandedIn'),
  studentsJoined('studentsJoined'),
  classComments('classComments'),
  folioDraftedMarks('folioDraftedMarks'),
  extensionRequests('extensionRequests'),
  markQuestions('markQuestions'),
  doubtsDigest('doubtsDigest'),
  urgentDoubts('urgentDoubts'),
  weeklySummary('weeklySummary'),
  productNews('productNews');

  const TeacherEvent(this.id);

  final String id;
}

/// Where one event reaches the teacher.
class NotificationRoute {
  const NotificationRoute({this.app = false, this.email = false});

  factory NotificationRoute.fromJson(Json json) => NotificationRoute(app: readBool(json['app']), email: readBool(json['email']));

  final bool app;
  final bool email;

  NotificationRoute copyWith({bool? app, bool? email}) => NotificationRoute(app: app ?? this.app, email: email ?? this.email);

  Json toJson() => {'app': app, 'email': email};

  @override
  bool operator ==(Object other) => other is NotificationRoute && other.app == app && other.email == email;

  @override
  int get hashCode => Object.hash(app, email);
}

class TeacherFolioSettings {
  const TeacherFolioSettings({this.language = FolioLanguage.en, this.voiceSpeed = FolioVoiceSpeed.normal, this.draftMarks = true, this.groupDoubts = true, this.readDocuments = true});

  factory TeacherFolioSettings.fromJson(Json json) => TeacherFolioSettings(
    language: FolioLanguage.fromWire(json['language']),
    voiceSpeed: FolioVoiceSpeed.fromWire(json['voiceSpeed']),
    draftMarks: readBool(json['draftMarks'], fallback: true),
    groupDoubts: readBool(json['groupDoubts'], fallback: true),
    readDocuments: readBool(json['readDocuments'], fallback: true),
  );

  final FolioLanguage language;
  final FolioVoiceSpeed voiceSpeed;

  /// Draft marks for written answers when they come in.
  final bool draftMarks;

  /// Group student doubts into themes.
  final bool groupDoubts;

  /// Let Folio read the teacher's uploaded documents.
  final bool readDocuments;

  TeacherFolioSettings copyWith({FolioLanguage? language, FolioVoiceSpeed? voiceSpeed, bool? draftMarks, bool? groupDoubts, bool? readDocuments}) => TeacherFolioSettings(
    language: language ?? this.language,
    voiceSpeed: voiceSpeed ?? this.voiceSpeed,
    draftMarks: draftMarks ?? this.draftMarks,
    groupDoubts: groupDoubts ?? this.groupDoubts,
    readDocuments: readDocuments ?? this.readDocuments,
  );
}

class TeacherNotifications {
  const TeacherNotifications({this.channels = const {}, this.digestTime = '17:00', this.weeklyDay = WeeklyDay.sunday, this.quietHours = true});

  factory TeacherNotifications.fromJson(Json json) {
    final raw = asJson(json['channels']);
    return TeacherNotifications(
      channels: {for (final e in raw.entries) e.key: NotificationRoute.fromJson(asJson(e.value))},
      digestTime: readStringOrNull(json['digestTime']) ?? '17:00',
      weeklyDay: WeeklyDay.fromWire(json['weeklyDay']),
      quietHours: readBool(json['quietHours'], fallback: true),
    );
  }

  /// By event id (see [TeacherEvent]).
  final Map<String, NotificationRoute> channels;

  /// "HH:mm": when the doubts digest is sent.
  final String digestTime;
  final WeeklyDay weeklyDay;

  /// No notifications or emails between the quiet hours.
  final bool quietHours;

  NotificationRoute routeOf(TeacherEvent e) => channels[e.id] ?? const NotificationRoute();

  TeacherNotifications copyWith({Map<String, NotificationRoute>? channels, String? digestTime, WeeklyDay? weeklyDay, bool? quietHours}) => TeacherNotifications(
    channels: channels ?? this.channels,
    digestTime: digestTime ?? this.digestTime,
    weeklyDay: weeklyDay ?? this.weeklyDay,
    quietHours: quietHours ?? this.quietHours,
  );
}

class TeacherSettings {
  const TeacherSettings({
    this.displayName = '',
    this.bio = '',
    this.paperFormat = PaperFormat.sections,
    this.roundMarks = RoundMarks.whole,
    this.lateWork = LateWork.sevenDays,
    this.folio = const TeacherFolioSettings(),
    this.notifications = const TeacherNotifications(),
    this.gstin = '',
    this.billingName = '',
  });

  factory TeacherSettings.fromJson(Json json) => TeacherSettings(
    displayName: readString(json['displayName']),
    bio: readString(json['bio']),
    paperFormat: PaperFormat.fromWire(json['paperFormat']),
    roundMarks: RoundMarks.fromWire(json['roundMarks']),
    lateWork: LateWork.fromWire(json['lateWork']),
    folio: TeacherFolioSettings.fromJson(asJson(json['folio'])),
    notifications: TeacherNotifications.fromJson(asJson(json['notifications'])),
    gstin: readString(json['gstin']),
    billingName: readString(json['billingName']),
  );

  /// The name students see ("" = the full name).
  final String displayName;

  /// A line for students and parents.
  final String bio;
  final PaperFormat paperFormat;
  final RoundMarks roundMarks;
  final LateWork lateWork;
  final TeacherFolioSettings folio;
  final TeacherNotifications notifications;
  final String gstin;
  final String billingName;

  TeacherSettings copyWith({
    String? displayName,
    String? bio,
    PaperFormat? paperFormat,
    RoundMarks? roundMarks,
    LateWork? lateWork,
    TeacherFolioSettings? folio,
    TeacherNotifications? notifications,
    String? gstin,
    String? billingName,
  }) => TeacherSettings(
    displayName: displayName ?? this.displayName,
    bio: bio ?? this.bio,
    paperFormat: paperFormat ?? this.paperFormat,
    roundMarks: roundMarks ?? this.roundMarks,
    lateWork: lateWork ?? this.lateWork,
    folio: folio ?? this.folio,
    notifications: notifications ?? this.notifications,
    gstin: gstin ?? this.gstin,
    billingName: billingName ?? this.billingName,
  );
}

/// `GET /me/settings`. Missing fields read as the defaults.
class UserSettings {
  const UserSettings({
    this.firstName = '',
    this.lastName = '',
    this.classmateName = '',
    this.phone = '',
    this.board = '',
    this.language = '',
    this.doodleSpeed = DoodleSpeed.normal,
    this.englishLines = false,
    this.notifications = const NotificationSettings(),
    this.privacy = const PrivacySettings(),
    this.goal,
    this.family = const FamilySettings(),
    this.teacher = const TeacherSettings(),
  });

  factory UserSettings.fromJson(Json json) => UserSettings(
    firstName: readString(json['firstName']),
    lastName: readString(json['lastName']),
    classmateName: readString(json['classmateName']),
    phone: readString(json['phone']),
    board: readString(json['board']),
    language: readString(json['language']),
    doodleSpeed: DoodleSpeed.fromWire(json['doodleSpeed']),
    englishLines: readBool(json['englishLines']),
    notifications: NotificationSettings.fromJson(asJson(json['notifications'])),
    privacy: PrivacySettings.fromJson(asJson(json['privacy'])),
    goal: readObjectOrNull(json['goal'], StudyGoal.fromJson),
    family: FamilySettings.fromJson(asJson(json['family'])),
    teacher: TeacherSettings.fromJson(asJson(json['teacher'])),
  );

  final String firstName;
  final String lastName;

  /// The name classmates see.
  final String classmateName;
  final String phone;
  final String board;
  final String language;
  final DoodleSpeed doodleSpeed;

  /// Show English lines alongside the chosen language.
  final bool englishLines;
  final NotificationSettings notifications;
  final PrivacySettings privacy;
  final StudyGoal? goal;
  final FamilySettings family;

  /// Only a teacher's page reads these.
  final TeacherSettings teacher;

  UserSettings copyWith({
    String? firstName,
    String? lastName,
    String? classmateName,
    String? phone,
    String? board,
    String? language,
    DoodleSpeed? doodleSpeed,
    bool? englishLines,
    NotificationSettings? notifications,
    PrivacySettings? privacy,
    StudyGoal? goal,
    bool clearGoal = false,
    FamilySettings? family,
    TeacherSettings? teacher,
  }) => UserSettings(
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    classmateName: classmateName ?? this.classmateName,
    phone: phone ?? this.phone,
    board: board ?? this.board,
    language: language ?? this.language,
    doodleSpeed: doodleSpeed ?? this.doodleSpeed,
    englishLines: englishLines ?? this.englishLines,
    notifications: notifications ?? this.notifications,
    privacy: privacy ?? this.privacy,
    goal: clearGoal ? null : (goal ?? this.goal),
    family: family ?? this.family,
    teacher: teacher ?? this.teacher,
  );

  Json toJson() => {
    'firstName': firstName,
    'lastName': lastName,
    'classmateName': classmateName,
    'phone': phone,
    'board': board,
    'language': language,
    'doodleSpeed': doodleSpeed.wire,
    'englishLines': englishLines,
    'notifications': notifications.toJson(),
    'privacy': privacy.toJson(),
    'goal': goal?.toJson(),
    'family': family.toJson(),
  };
}

/// Body of `PUT /me/settings`: only the set fields change. Nested groups are sent whole.
/// [clearGoal] sends `goal: null` to remove the goal.
class UserSettingsPatch {
  const UserSettingsPatch({
    this.firstName,
    this.lastName,
    this.classmateName,
    this.phone,
    this.board,
    this.language,
    this.doodleSpeed,
    this.englishLines,
    this.notifications,
    this.privacy,
    this.goal,
    this.clearGoal = false,
    this.family,
    this.teacher,
  });

  final String? firstName;
  final String? lastName;
  final String? classmateName;
  final String? phone;
  final String? board;
  final String? language;
  final DoodleSpeed? doodleSpeed;
  final bool? englishLines;
  final NotificationSettings? notifications;
  final PrivacySettings? privacy;
  final StudyGoal? goal;
  final bool clearGoal;
  final FamilySettings? family;

  /// The `teacher` part, holding only the keys to change (the server merges it, and an event
  /// in `notifications.channels` changes only the routes listed).
  final Json? teacher;

  Json toJson() => {
    'firstName': ?firstName,
    'lastName': ?lastName,
    'classmateName': ?classmateName,
    'phone': ?phone,
    'board': ?board,
    'language': ?language,
    'doodleSpeed': ?doodleSpeed?.wire,
    'englishLines': ?englishLines,
    'notifications': ?notifications?.toJson(),
    'privacy': ?privacy?.toJson(),
    if (clearGoal) 'goal': null else 'goal': ?goal?.toJson(),
    'family': ?family?.toJson(),
    'teacher': ?teacher,
  };
}

/// A family member who gets the student's weekly summary. They link with [code] (6 characters; sending
/// it isn't implemented yet, so the app shows it).
class Guardian {
  const Guardian({required this.id, this.name = '', this.relation = '', this.contact = '', this.code = '', this.linked = false, required this.createdAt});

  factory Guardian.fromJson(Json json) => Guardian(
    id: readInt(json['id']),
    name: readString(json['name']),
    relation: readString(json['relation']),
    contact: readString(json['contact']),
    code: readString(json['code']),
    linked: readBool(json['linked']),
    createdAt: readDateTime(json['createdAt']),
  );

  final int id;
  final String name;
  final String relation;
  final String contact;
  final String code;
  final bool linked;
  final DateTime createdAt;

  Json toJson() => {'id': id, 'name': name, 'relation': relation, 'contact': contact, 'code': code, 'linked': linked, 'createdAt': writeDateTime(createdAt)};
}
