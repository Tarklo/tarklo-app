import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:tarklo/api/client.dart';
import 'package:tarklo/api/models/json.dart';
import 'package:tarklo/api/models/settings.dart';
import 'package:tarklo/repositories/api_client.dart';

/// The caller's settings, guardians and data export (students and teachers).
class SettingsApi {
  SettingsApi({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  Future<UserSettings> getSettings() => getJson(_dio, '/me/settings', parse: _settings);

  /// Partial update; returns the whole settings.
  Future<UserSettings> updateSettings(UserSettingsPatch patch) => putJson(_dio, '/me/settings', body: patch.toJson(), parse: _settings);

  Future<List<Guardian>> listGuardians() => getJson(_dio, '/me/guardians', parse: (data) => readList(data, Guardian.fromJson));

  /// The new guardian carries the code they link with.
  Future<Guardian> addGuardian({required String name, String? relation, required String contact}) =>
      postJson(_dio, '/me/guardians', body: {'name': name, 'relation': relation ?? '', 'contact': contact}, parse: (data) => Guardian.fromJson(asJson(data)));

  Future<void> removeGuardian(int guardianId) => deleteJson(_dio, '/me/guardians/$guardianId');

  /// JSON of the caller's profile, settings, classes, assignments and answers, doubts and Doodle chats.
  Future<Uint8List> exportData() => getBytes(_dio, '/me/export');

  /// The teacher's subjects, which live on the teacher profile (only the teacher can change them).
  Future<List<String>> saveTeacherSubjects(String userId, List<String> subjects) =>
      putJson(_dio, '/users/$userId/teacher-profile', body: {'subjects': subjects}, parse: (data) => readStringList(asJson(data)['subjects']));

  static UserSettings _settings(dynamic data) => UserSettings.fromJson(asJson(data));
}
