import 'package:dio/dio.dart';

import '../constants/app_constants.dart';
import '../services/auth_session.dart';

class ApiClient {
  ApiClient._() {
    dio = Dio(BaseOptions(baseUrl: AppConstants.backendDomain, validateStatus: (status) => status != null && status < 500));
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = AuthSession.instance.accessToken;
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
    );
  }

  static final ApiClient instance = ApiClient._();

  late final Dio dio;
}
