import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:logger/logger.dart';

class GoogleSignInResult {
  final String idToken;
  final String email;
  final String displayName;
  final String? photoUrl;

  GoogleSignInResult({
    required this.idToken,
    required this.email,
    required this.displayName,
    this.photoUrl,
  });
}

class GoogleAuthService {
  final GoogleSignIn _gs = GoogleSignIn.instance;
  final Logger _logger = Logger();
  bool _isInitialized = false;

  Future<void> initialize({String? clientId, String? serverClientId}) async {
    if (_isInitialized) return;
    try {
      String? orNull(String? v) => (v == null || v.isEmpty) ? null : v;
      // google_sign_in_web asserts serverClientId == null: on web the ID token
      // audience is the page's clientId, so only mobile gets a serverClientId.
      await _gs.initialize(
        clientId: kIsWeb ? orNull(clientId) : null,
        serverClientId: kIsWeb ? null : orNull(serverClientId ?? clientId),
      );
      _gs.attemptLightweightAuthentication();
      _isInitialized = true;
    } catch (e) {
      _logger.e('GoogleAuthService initialization failed: $e');
    }
  }

  Future<GoogleSignInResult?> signIn() async {
    try {
      final GoogleSignInAccount account;
      if (_gs.supportsAuthenticate()) {
        account = await _gs.authenticate(scopeHint: const ['email', 'profile']);
      } else if (kIsWeb) {
        final existing = await _gs.attemptLightweightAuthentication();
        if (existing == null) {
          _logger.e('Google Sign-In on web requires authenticate(); lightweight auth returned null.');
          return null;
        }
        account = existing;
      } else {
        return null;
      }

      final idToken = account.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        _logger.e('Google Sign-In did not return an ID token. Set GOOGLE_WEB_CLIENT_ID as serverClientId.');
        return null;
      }

      return GoogleSignInResult(
        idToken: idToken,
        email: account.email,
        displayName: account.displayName ?? '',
        photoUrl: account.photoUrl,
      );
    } on GoogleSignInException catch (e) {
      _logger.e('Google Sign-In error: ${e.code.name}, ${e.description}');
      return null;
    } catch (e) {
      _logger.e('Unexpected sign-in error: $e');
      return null;
    }
  }

  Future<void> signOut() async {
    await _gs.signOut();
  }
}
