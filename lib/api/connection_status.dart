import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:tarklo/constants/app_constants.dart';

/// Whether the app can reach Tarklo, as the last request saw it. The API client reports into
/// it: any answer from the server (even an error) means reachable, a request that never got
/// an answer means not. The offline banner and the offline page listen to [value].
class ConnectionStatus extends ValueNotifier<bool> {
  ConnectionStatus._() : super(true);

  static final ConnectionStatus instance = ConnectionStatus._();

  /// The server answered.
  void reached() {
    if (!value) value = true;
  }

  /// A request got no answer at all (no network, DNS, timeout).
  void lost() {
    if (value) value = false;
  }

  /// Asks the server for anything: any HTTP status counts as reachable. Returns the result.
  Future<bool> check() async {
    final probe = Dio(
      BaseOptions(
        baseUrl: AppConstants.backendDomain,
        connectTimeout: const Duration(seconds: 6),
        receiveTimeout: const Duration(seconds: 6),
        validateStatus: (_) => true,
      ),
    );
    try {
      await probe.get<dynamic>('/');
      reached();
      return true;
    } on DioException {
      lost();
      return false;
    } finally {
      probe.close();
    }
  }
}
