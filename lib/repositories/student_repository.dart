import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../dto/rest/json_helpers.dart';
import '../dto/rest/student_dto.dart';
import '../dto/rest/student_profile_dto.dart';
import '../models/students.dart';
import '../models/user.dart';
import 'api_client.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';
import 'user_repository.dart';

class StudentRepository {
  final Dio _client = ApiClient.instance.dio;
  final Logger _logger = Logger();
  final UserRepository _users;

  StudentRepository({UserRepository? userRepository}) : _users = userRepository ?? UserRepository();

  Future<List<Student>> getStudents({
    int limit = 10,
    int offset = 0,
    bool extended = false,
    String? classIds,
    String? email,
    String? rollNo,
    String? searchQuery,
  }) async {
    try {
      final users = await _users.getUsers(
        role: 'student',
        email: email,
        searchQuery: searchQuery,
        rollNo: rollNo,
        classIds: classIds,
        limit: limit,
        offset: offset,
      );
      return users.map(Student.fromUser).toList();
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching Students', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch students.', statusCode: error.response?.statusCode);
    }
  }

  Future<Student> getStudent({required String id}) async {
    try {
      final user = await _users.getUser(id);
      if (!user.isStudent) {
        throw ApiException('User is not a student.', statusCode: 404);
      }
      return Student.fromUser(user);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching Student', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch student.', statusCode: error.response?.statusCode);
    }
  }

  Future<Student> updateStudent(String id, Student student) async {
    try {
      await _users.updateUser(student.user);
      final response = requireSuccess(
        await _client.put('/users/$id/student-profile', data: StudentDto.toProfileJson(student)),
        fallback: 'Failed to update student profile.',
      );
      final profile = StudentProfileDto.fromJson(asJsonMap(response.data));
      return Student(user: student.user.copyWith(studentProfile: profile), profile: profile);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error updating Student', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update student.', statusCode: error.response?.statusCode);
    }
  }

  Future<StudentProfile> upsertProfile(String userId, {String? rollNo, List<String>? classIds, Map<String, dynamic>? extra}) async {
    try {
      final response = requireSuccess(
        await _client.put(
          '/users/$userId/student-profile',
          data: {
            'rollNo': ?rollNo,
            'classIds': ?classIds,
            'extra': ?extra,
          },
        ),
        fallback: 'Failed to update student profile.',
      );
      return StudentProfileDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error upserting student profile', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update student profile.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> deleteStudent(String id) async {
    try {
      await _users.deleteUser(id);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting Student', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete student.', statusCode: error.response?.statusCode);
    }
  }
}
