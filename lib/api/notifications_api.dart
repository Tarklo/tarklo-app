import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/notifications.dart';
import 'package:tarklo/api/stream/sse_transport.dart';
import 'package:tarklo/repositories/api_client.dart';

class NotificationsApi {
  NotificationsApi({Dio? dio, SseTransport? sse}) : _dio = dio ?? ApiClient.instance.dio, _sse = sse ?? SseTransport.forDio(dio ?? ApiClient.instance.dio);

  final Dio _dio;
  final SseTransport _sse;

  /// Newest first (server default limit 20).
  Future<NotificationFeed> listNotifications({int? limit}) => getJson(_dio, '/notifications', query: {'limit': limit}, parse: (data) => NotificationFeed.fromJson(asJson(data)));

  /// Marks [ids] as read; null or empty marks every notification read.
  Future<void> markRead({List<int>? ids}) => postNoContent(_dio, '/notifications/read', body: {'ids': ?ids});

  /// Marks [ids] unread again.
  Future<void> markUnread(List<int> ids) => postNoContent(_dio, '/notifications/unread', body: {'ids': ids});

  /// Removes one notification.
  Future<void> remove(int id) => deleteJson(_dio, '/notifications/$id');

  /// The bell's live updates: one signal at once, then one whenever a notification arrives or
  /// the unread count changes. The server ends the stream every few minutes; reconnect then
  /// ([NotificationsLive] does).
  Stream<NotificationSignal> watch() => _sse.get('/notifications/stream').where((e) => e.event == 'notifications').map((e) => NotificationSignal.fromJson(e.json));
}
