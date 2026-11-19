import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../dto/rest/json_helpers.dart';
import '../dto/rest/teacher_dto.dart';
import '../dto/rest/teacher_profile_dto.dart';
import '../models/teacher.dart';
import '../models/user.dart';
import 'api_client.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';
import 'user_repository.dart';

class TeacherRepository {
  final Dio _client = ApiClient.instance.dio;
  final Logger _logger = Logger();
  final UserRepository _users;

  TeacherRepository({UserRepository? userRepository}) : _users = userRepository ?? UserRepository();

  Future<Teacher> getTeacher(String id) async {
    try {
      final user = await _users.getUser(id);
      if (!user.isTeacher) {
        throw ApiException('User is not a teacher.', statusCode: 404);
      }
      return Teacher.fromUser(user);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching teacher', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch teacher.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> deleteTeacher(String id) async {
    try {
      await _users.deleteUser(id);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting teacher', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete teacher.', statusCode: error.response?.statusCode);
    }
  }

  Future<List<Teacher>> getTeachers({String? email, int limit = 10, int offset = 0}) async {
    try {
      final users = await _users.getUsers(email: email, role: 'teacher', limit: limit, offset: offset);
      return users.map(Teacher.fromUser).toList();
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching teachers', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch teachers.', statusCode: error.response?.statusCode);
    }
  }

  Future<Teacher> updateTeacher(String id, Teacher teacher) async {
    try {
      await _users.updateUser(teacher.user);
      final response = requireSuccess(
        await _client.put('/users/$id/teacher-profile', data: TeacherDto.toProfileJson(teacher)),
        fallback: 'Failed to update teacher profile.',
      );
      final profile = TeacherProfileDto.fromJson(asJsonMap(response.data));
      return Teacher(user: teacher.user.copyWith(teacherProfile: profile), profile: profile);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error updating teacher', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update teacher.', statusCode: error.response?.statusCode);
    }
  }

  Future<TeacherProfile> upsertProfile(String userId, {String? employeeId, List<String>? subjects, Map<String, dynamic>? extra}) async {
    try {
      final response = requireSuccess(
        await _client.put(
          '/users/$userId/teacher-profile',
          data: {
            'employeeId': ?employeeId,
            'subjects': ?subjects,
            'extra': ?extra,
          },
        ),
        fallback: 'Failed to update teacher profile.',
      );
      return TeacherProfileDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error upserting teacher profile', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update teacher profile.', statusCode: error.response?.statusCode);
    }
  }
}
