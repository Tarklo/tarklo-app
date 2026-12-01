import 'package:firebase_auth/firebase_auth.dart';
import 'package:logger/logger.dart';
import 'package:tarklo/i18n/strings.g.dart';

class EmailAuthService {
  FirebaseAuth get _auth => FirebaseAuth.instance;
  final Logger _logger = Logger();

  /// Sign up with email and password
  Future<Map<String, dynamic>?> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    try {
      final UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final User? user = result.user;
      if (user != null) {
        // Update display name
        await user.updateDisplayName(displayName);
        await user.reload();
        await _auth.signOut();

        return {
          'id': user.uid,
          'email': user.email ?? '',
          'displayName': displayName,
          'photoUrl': user.photoURL,
        };
      }
      return null;
    } on FirebaseAuthException catch (e) {
      _logger.e('Email sign up error: ${e.code} - ${e.message}');
      throw _handleAuthException(e);
    } catch (e) {
      _logger.e('Unexpected sign up error: $e');
      throw t.errors.auth.signUpUnexpected;
    }
  }

  /// Sign in with email and password
  Future<Map<String, dynamic>?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final User? user = result.user;
      if (user != null) {
        return {
          'id': user.uid,
          'email': user.email ?? '',
          'displayName': user.displayName ?? '',
          'photoUrl': user.photoURL,
        };
      }
      return null;
    } on FirebaseAuthException catch (e) {
      _logger.e('Email sign in error: ${e.code} - ${e.message}');
      throw _handleAuthException(e);
    } catch (e) {
      _logger.e('Unexpected sign in error: $e');
      throw t.errors.auth.signInUnexpected;
    }
  }

  /// Send password reset email
  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      _logger.e('Password reset error: ${e.code} - ${e.message}');
      throw _handleAuthException(e);
    } catch (e) {
      _logger.e('Unexpected password reset error: $e');
      throw t.errors.auth.resetUnexpected;
    }
  }

  /// Sign out
  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      _logger.e('Sign out error: $e');
      throw t.errors.auth.signOutFailed;
    }
  }

  /// Firebase user state stream
  Stream<User?> firebaseUserStream() => _auth.authStateChanges();

  /// Handle Firebase Auth exceptions and return user-friendly messages
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return t.errors.auth.weakPassword;
      case 'email-already-in-use':
        return t.errors.auth.emailInUse;
      case 'user-not-found':
        return t.errors.auth.userNotFound;
      case 'wrong-password':
        return t.errors.auth.wrongPassword;
      case 'invalid-email':
        return t.errors.auth.invalidEmail;
      case 'user-disabled':
        return t.errors.auth.userDisabled;
      case 'too-many-requests':
        return t.errors.auth.tooManyRequests;
      case 'operation-not-allowed':
        return t.errors.auth.notEnabled;
      case 'invalid-credential':
        return t.errors.auth.invalidCredential;
      default:
        return e.message ?? t.errors.auth.unknown;
    }
  }
}
