import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class AppConstants {
  static const String appName = 'Lumen Slate';
  static const double desktopScaleWidth = 1960;
  static const double mobileScaleWidth = 450;

  static const bool isDebug = true;

  static String get backendDomain {
    if (isDebug) {
      if (kIsWeb) {
        return 'http://localhost:8080/api/v1';
      } else if (Platform.isAndroid) {
        return 'http://10.0.2.2:8080/api/v1';
      } else {
        return 'http://localhost:8080/api/v1';
      }
    } else {
      return 'https://lumenslate-backend-656295791473.asia-south1.run.app/api/v1';
    }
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
