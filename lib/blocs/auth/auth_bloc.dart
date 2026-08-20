import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:logger/logger.dart';

import '../../models/lumen_user.dart';
import '../../models/students.dart';
import '../../models/teacher.dart';
import '../../repositories/auth_repository.dart';
import '../../repositories/user_repository.dart';
import '../../services/auth_session.dart';
import '../../services/email_auth_services.dart';
import '../../services/google_auth_services.dart';
import '../../services/phone_auth_services.dart';
import '../../dto/rest/user_dto.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final GoogleAuthService googleAuthServices;
  final PhoneAuth phoneAuthServices;
  final EmailAuthService emailAuthService;
  final AuthRepository authRepository;
  final UserRepository userRepository;
  final _logger = Logger();
  final GoogleSignIn _gs = GoogleSignIn.instance;

  AuthBloc({
    required this.googleAuthServices,
    required this.phoneAuthServices,
    required this.emailAuthService,
    required this.authRepository,
    required this.userRepository,
  }) : super(AuthInitial()) {
    _gs.authenticationEvents.listen((event) {
      if (event is GoogleSignInAuthenticationEventSignIn) {
        add(AttemptGoogleSignIn(account: event.user));
      }
    });

    on<AttemptGoogleSignIn>((event, emit) async {
      emit(Loading());
      try {
        Map<String, dynamic>? response;
        if (event.account == null) {
          Logger().d('No GoogleSignInAccount provided, initiating sign-in flow.');
          response = await googleAuthServices.signIn();
        } else {
          Logger().d('Using provided GoogleSignInAccount for sign-in. ${event.account}');
          response = {
            'id': event.account!.id,
            'email': event.account!.email,
            'displayName': event.account!.displayName,
            'photoUrl': event.account!.photoUrl,
          };
        }

        Logger().d('Google Sign-In response: $response');
        if (response == null) {
          emit(AuthNotSignedIn());
          return;
        }

        await _handleGoogleAuthentication(response, emit);
      } catch (e) {
        Logger().e(e);
        emit(AuthFailure(e.toString()));
        return;
      }
    });

    on<AuthCheck>((event, emit) async {
      try {
        if (AuthSession.instance.hasAccessToken) {
          final sessionUser = await _loadSessionUser();
          if (sessionUser != null) {
            await _emitSignedIn(sessionUser, emit);
            event.onSuccess?.call();
            return;
          }
        }
      } catch (e) {
        _logger.w('Session restore failed: $e');
      }

      final userCompleter = Completer<User?>();
      googleAuthServices.firebaseUserStream().listen((user) {
        if (user != null && userCompleter.isCompleted == false) {
          userCompleter.complete(user);
        }
      });

      final user = await userCompleter.future.timeout(const Duration(seconds: 2), onTimeout: () => null);
      if (user != null) {
        await _handleGoogleAuthentication({
          'email': user.email,
          'displayName': user.displayName,
          'photoUrl': user.photoURL,
        }, emit);
        event.onSuccess?.call();
        return;
      }
      emit(AuthNotSignedIn());
    });

    on<ChooseTeacherRole>((event, emit) async {
      emit(Loading());
      try {
        final user = await userRepository.updateUser(event.user, role: 'teacher');
        await _refreshSession();
        final teacherUser = await _hydrateUser(user);
        emit(AuthSignedInAsTeacher(user: teacherUser, teacher: Teacher.fromUser(teacherUser)));
      } catch (e) {
        _logger.e('Error choosing teacher role: $e');
        emit(AuthFailure(e.toString()));
      }
    });

    on<ChooseStudentRole>((event, emit) async {
      emit(Loading());
      try {
        final user = await userRepository.updateUser(event.user, role: 'student');
        await _refreshSession();
        final studentUser = await _hydrateUser(user);
        emit(AuthSignedInAsStudent(user: studentUser, student: Student.fromUser(studentUser)));
      } catch (e) {
        _logger.e('Error choosing student role: $e');
        emit(AuthFailure(e.toString()));
      }
    });

    on<AttemptEmailSignIn>((event, emit) async {
      emit(Loading());
      try {
        final session = await authRepository.login(email: event.email, password: event.password);
        final user = await _hydrateUser(session.user);
        await _emitSignedIn(user, emit);
      } catch (e) {
        Logger().e('Email sign in error: $e');
        emit(AuthFailure(e.toString()));
        return;
      }
    });

    on<AttemptEmailSignUp>((event, emit) async {
      emit(Loading());
      try {
        final names = UserDto.splitDisplayName(event.displayName);
        await authRepository.register(
          firstName: names.$1,
          lastName: names.$2,
          email: event.email,
          password: event.password,
        );
        Logger().d('User created successfully');
        emit(EmailAccountCreationSuccess(event.email));
        emit(AuthNotSignedIn());
      } catch (e) {
        Logger().e('Email sign up error: $e');
        emit(AuthFailure(e.toString()));
      }
    });

    on<SendPasswordResetEmail>((event, emit) async {
      try {
        await emailAuthService.sendPasswordResetEmail(email: event.email);
        emit(PasswordResetEmailSent(event.email));
      } catch (e) {
        Logger().e('Password reset error: $e');
        emit(AuthFailure(e.toString()));
      }
    });

    on<SignOut>((event, emit) async {
      await authRepository.logout();
      await googleAuthServices.signOut();
      await emailAuthService.signOut();
      emit(AuthNotSignedIn());
    });
  }

  Future<void> _handleGoogleAuthentication(Map<String, dynamic> response, Emitter<AuthState> emit) async {
    emit(
      AuthFailure(
        'Google sign-in is not linked to the backend yet. Sign in with email and password to manage your account.',
      ),
    );
  }

  Future<LumenUser?> _loadSessionUser() async {
    final me = await authRepository.me();
    return _hydrateUser(me);
  }

  Future<LumenUser> _hydrateUser(LumenUser user) async {
    try {
      return await userRepository.getUser(user.id);
    } catch (e) {
      _logger.w('Failed to hydrate user ${user.id}: $e');
      return user;
    }
  }

  Future<void> _refreshSession() async {
    try {
      await authRepository.refresh();
    } catch (e) {
      _logger.w('Failed to refresh tokens after role change: $e');
    }
  }

  Future<void> _emitSignedIn(LumenUser user, Emitter<AuthState> emit) async {
    if (user.role == null) {
      Logger().w('User role is null for user: ${user.id}');
      emit(AuthSignedInAsAnonymous(user));
      return;
    }
    if (user.isTeacher) {
      emit(AuthSignedInAsTeacher(user: user, teacher: Teacher.fromUser(user)));
      return;
    }
    if (user.isStudent) {
      emit(AuthSignedInAsStudent(user: user, student: Student.fromUser(user)));
      return;
    }
    emit(AuthNotSignedIn());
  }
}
