import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/notifications.dart';
import 'package:tarklo/repositories/api_client.dart';

class NotificationsApi {
  NotificationsApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  /// Newest first (server default limit 20).
  Future<NotificationFeed> listNotifications({int? limit}) => getJson(_dio, '/notifications', query: {'limit': limit}, parse: (data) => NotificationFeed.fromJson(asJson(data)));

  /// Marks [ids] as read; null or empty marks every notification read.
  Future<void> markRead({List<int>? ids}) => postNoContent(_dio, '/notifications/read', body: {'ids': ?ids});
}
