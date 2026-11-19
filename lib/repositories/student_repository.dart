import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

import '../constants/app_constants.dart';
import '../dto/rest/json_helpers.dart';
import '../dto/rest/student_dto.dart';
import '../models/students.dart';
import 'api_exception.dart';
import 'dio_helpers.dart';

class StudentRepository {
  final Dio _client = Dio(BaseOptions(baseUrl: AppConstants.backendDomain));
  final Logger _logger = Logger();

  Future<Student> createStudent({required String name, required String email}) async {
    try {
      final response = requireSuccess(
        await _client.post('/students', data: {'name': name, 'email': email}),
        fallback: 'Failed to create student.',
      );
      return StudentDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error creating Student', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to create student.', statusCode: error.response?.statusCode);
    }
  }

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
      final filters = <String, String>{
        'limit': limit.toString(),
        'offset': offset.toString(),
        'extended': extended.toString(),
        if (classIds != null && classIds.isNotEmpty) 'classIds': classIds,
        if (email != null) 'email': email,
        if (rollNo != null) 'rollNo': rollNo,
        if (searchQuery != null) 'q': searchQuery,
      };
      final response = requireSuccess(
        await _client.get('/students', queryParameters: filters),
        fallback: 'Failed to fetch students.',
      );
      return mapJsonList(response.data, StudentDto.fromJson);
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching Students', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch students.', statusCode: error.response?.statusCode);
    }
  }

  Future<Student> getStudent({required String id}) async {
    try {
      final response = requireSuccess(
        await _client.get('/students/$id', queryParameters: {'extended': 'false'}),
        fallback: 'Failed to fetch student.',
      );
      return StudentDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error fetching Student', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to fetch student.', statusCode: error.response?.statusCode);
    }
  }

  Future<Student> updateStudent(String id, Student student) async {
    try {
      final response = requireSuccess(
        await _client.put('/students/$id', data: StudentDto.toJson(student)),
        fallback: 'Failed to update student.',
      );
      return StudentDto.fromJson(asJsonMap(response.data));
    } on DioException catch (error, stackTrace) {
      _logger.e('Error updating Student', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to update student.', statusCode: error.response?.statusCode);
    }
  }

  Future<void> deleteStudent(String id) async {
    try {
      requireSuccess(await _client.delete('/students/$id'), fallback: 'Failed to delete student.');
    } on DioException catch (error, stackTrace) {
      _logger.e('Error deleting Student', error: error, stackTrace: stackTrace);
      throw ApiException(error.message ?? 'Failed to delete student.', statusCode: error.response?.statusCode);
    }
  }
}
