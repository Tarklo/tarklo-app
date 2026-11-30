import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class AppConstants {
  static const String appName = 'Tarklo';
  static const double desktopScaleWidth = 1960;
  static const double mobileScaleWidth = 450;

  /// Set at build time with `--dart-define=API_BASE_URL=https://host/api/v1`.
  /// Empty means local development: the server on port 8080.
  static const String _apiBaseUrl = String.fromEnvironment('API_BASE_URL');

  static String get backendDomain {
    if (_apiBaseUrl.isNotEmpty) return _apiBaseUrl;
    if (!kIsWeb && Platform.isAndroid) return 'http://10.0.2.2:8080/api/v1';
    return 'http://localhost:8080/api/v1';
  }

  static const String googleWebClientId = String.fromEnvironment('GOOGLE_WEB_CLIENT_ID');
  static const String googleClientId = String.fromEnvironment('GOOGLE_CLIENT_ID');

  static String get googleSignInClientId {
    if (googleClientId.isNotEmpty) return googleClientId;
    return googleWebClientId;
  }

  static String get googleServerClientId {
    if (googleWebClientId.isNotEmpty) return googleWebClientId;
    return googleSignInClientId;
  }

  static Duration otpTimeOutDuration = const Duration(minutes: 2);
}
