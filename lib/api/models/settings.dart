import 'package:tarklo/api/models/common.dart';
import 'package:tarklo/api/models/json.dart';

enum PiloSpeed {
  slow('slow'),
  normal('normal'),
  fast('fast');

  const PiloSpeed(this.wire);

  final String wire;

  static PiloSpeed fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => normal);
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
  const PrivacySettings({this.teachersSeePiloChats = false, this.classmatesSeeFullName = false});

  factory PrivacySettings.fromJson(Json json) =>
      PrivacySettings(teachersSeePiloChats: readBool(json['teachersSeePiloChats']), classmatesSeeFullName: readBool(json['classmatesSeeFullName']));

  final bool teachersSeePiloChats;
  final bool classmatesSeeFullName;

  PrivacySettings copyWith({bool? teachersSeePiloChats, bool? classmatesSeeFullName}) =>
      PrivacySettings(teachersSeePiloChats: teachersSeePiloChats ?? this.teachersSeePiloChats, classmatesSeeFullName: classmatesSeeFullName ?? this.classmatesSeeFullName);

  Json toJson() => {'teachersSeePiloChats': teachersSeePiloChats, 'classmatesSeeFullName': classmatesSeeFullName};
}

class FamilySettings {
  const FamilySettings({this.weeklySummary = false});

  factory FamilySettings.fromJson(Json json) => FamilySettings(weeklySummary: readBool(json['weeklySummary']));

  final bool weeklySummary;

  Json toJson() => {'weeklySummary': weeklySummary};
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
    this.piloSpeed = PiloSpeed.normal,
    this.englishLines = false,
    this.notifications = const NotificationSettings(),
    this.privacy = const PrivacySettings(),
    this.goal,
    this.family = const FamilySettings(),
  });

  factory UserSettings.fromJson(Json json) => UserSettings(
    firstName: readString(json['firstName']),
    lastName: readString(json['lastName']),
    classmateName: readString(json['classmateName']),
    phone: readString(json['phone']),
    board: readString(json['board']),
    language: readString(json['language']),
    piloSpeed: PiloSpeed.fromWire(json['piloSpeed']),
    englishLines: readBool(json['englishLines']),
    notifications: NotificationSettings.fromJson(asJson(json['notifications'])),
    privacy: PrivacySettings.fromJson(asJson(json['privacy'])),
    goal: readObjectOrNull(json['goal'], StudyGoal.fromJson),
    family: FamilySettings.fromJson(asJson(json['family'])),
  );

  final String firstName;
  final String lastName;

  /// The name classmates see.
  final String classmateName;
  final String phone;
  final String board;
  final String language;
  final PiloSpeed piloSpeed;

  /// Show English lines alongside the chosen language.
  final bool englishLines;
  final NotificationSettings notifications;
  final PrivacySettings privacy;
  final StudyGoal? goal;
  final FamilySettings family;

  UserSettings copyWith({
    String? firstName,
    String? lastName,
    String? classmateName,
    String? phone,
    String? board,
    String? language,
    PiloSpeed? piloSpeed,
    bool? englishLines,
    NotificationSettings? notifications,
    PrivacySettings? privacy,
    StudyGoal? goal,
    bool clearGoal = false,
    FamilySettings? family,
  }) => UserSettings(
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    classmateName: classmateName ?? this.classmateName,
    phone: phone ?? this.phone,
    board: board ?? this.board,
    language: language ?? this.language,
    piloSpeed: piloSpeed ?? this.piloSpeed,
    englishLines: englishLines ?? this.englishLines,
    notifications: notifications ?? this.notifications,
    privacy: privacy ?? this.privacy,
    goal: clearGoal ? null : (goal ?? this.goal),
    family: family ?? this.family,
  );

  Json toJson() => {
    'firstName': firstName,
    'lastName': lastName,
    'classmateName': classmateName,
    'phone': phone,
    'board': board,
    'language': language,
    'piloSpeed': piloSpeed.wire,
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
    this.piloSpeed,
    this.englishLines,
    this.notifications,
    this.privacy,
    this.goal,
    this.clearGoal = false,
    this.family,
  });

  final String? firstName;
  final String? lastName;
  final String? classmateName;
  final String? phone;
  final String? board;
  final String? language;
  final PiloSpeed? piloSpeed;
  final bool? englishLines;
  final NotificationSettings? notifications;
  final PrivacySettings? privacy;
  final StudyGoal? goal;
  final bool clearGoal;
  final FamilySettings? family;

  Json toJson() => {
    'firstName': ?firstName,
    'lastName': ?lastName,
    'classmateName': ?classmateName,
    'phone': ?phone,
    'board': ?board,
    'language': ?language,
    'piloSpeed': ?piloSpeed?.wire,
    'englishLines': ?englishLines,
    'notifications': ?notifications?.toJson(),
    'privacy': ?privacy?.toJson(),
    if (clearGoal) 'goal': null else 'goal': ?goal?.toJson(),
    'family': ?family?.toJson(),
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
