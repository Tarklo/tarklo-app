import 'package:tarklo/api/models/json.dart';

enum NotificationKind {
  submission('submission'),
  reminder('reminder'),
  release('release'),
  post('post'),
  assignment('assignment'),
  folio('folio'),

  /// A student's doubt (for a teacher) or a reply to one (for a student).
  doubt('doubt'),
  system('system');

  const NotificationKind(this.wire);

  final String wire;

  static NotificationKind fromWire(Object? wire) => values.firstWhere((v) => v.wire == wire, orElse: () => system);
}

/// The contract's `Notification`, renamed to avoid clashing with Flutter's `Notification` widget class.
class AppNotification {
  const AppNotification({required this.id, this.kind = NotificationKind.system, this.title = '', this.body = '', this.link = '', this.read = false, required this.createdAt});

  factory AppNotification.fromJson(Json json) => AppNotification(
    id: readInt(json['id']),
    kind: NotificationKind.fromWire(json['kind']),
    title: readString(json['title']),
    body: readString(json['body']),
    link: readString(json['link']),
    read: readBool(json['read']),
    createdAt: readDateTime(json['createdAt']),
  );

  final int id;
  final NotificationKind kind;
  final String title;
  final String body;

  /// App route, e.g. `/classes/12?tab=assignments`.
  final String link;
  final bool read;
  final DateTime createdAt;

  AppNotification copyWith({NotificationKind? kind, String? title, String? body, String? link, bool? read}) =>
      AppNotification(id: id, kind: kind ?? this.kind, title: title ?? this.title, body: body ?? this.body, link: link ?? this.link, read: read ?? this.read, createdAt: createdAt);

  Json toJson() => {'id': id, 'kind': kind.wire, 'title': title, 'body': body, 'link': link, 'read': read, 'createdAt': writeDateTime(createdAt)};
}

class NotificationFeed {
  const NotificationFeed({this.unread = 0, this.items = const []});

  factory NotificationFeed.fromJson(Json json) => NotificationFeed(unread: readInt(json['unread']), items: readList(json['items'], AppNotification.fromJson));

  final int unread;

  /// Newest first.
  final List<AppNotification> items;

  Json toJson() => {
    'unread': unread,
    'items': [for (final n in items) n.toJson()],
  };
}

/// One event on the bell's live stream: what changed, not the notifications themselves.
class NotificationSignal {
  const NotificationSignal({this.unread = 0, this.latestId = 0});

  factory NotificationSignal.fromJson(Json json) => NotificationSignal(unread: readInt(json['unread']), latestId: readInt(json['latestId']));

  final int unread;

  /// The newest notification's id; it grows when one arrives.
  final int latestId;

  @override
  bool operator ==(Object other) => other is NotificationSignal && other.unread == unread && other.latestId == latestId;

  @override
  int get hashCode => Object.hash(unread, latestId);
}
