import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:logger/logger.dart';
import 'package:lumen_slate/repositories/user_repository.dart';

import '../../models/lumen_user.dart';
import '../../models/students.dart';
import '../../models/teacher.dart';
import '../../repositories/student_repository.dart';
import '../../repositories/teacher_repository.dart';
import '../../services/email_auth_services.dart';
import '../../services/google_auth_services.dart';
import '../../services/phone_auth_services.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final GoogleAuthService googleAuthServices;
  final PhoneAuth phoneAuthServices;
  final EmailAuthService emailAuthService;
  final TeacherRepository teacherRepository;
  final UserRepository userRepository = UserRepository();
  final StudentRepository studentRepository = StudentRepository();
  final _logger = Logger();
  final GoogleSignIn _gs = GoogleSignIn.instance;

  AuthBloc({
    required this.googleAuthServices,
    required this.phoneAuthServices,
    required this.emailAuthService,
    required this.teacherRepository,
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

        await _handleUserAuthentication(response, emit);
      } catch (e) {
        Logger().e(e);
        emit(AuthNotSignedIn());
        return;
      }
    });

    on<AuthCheck>((event, emit) async {
      final userCompleter = Completer<User?>();

      googleAuthServices.firebaseUserStream().listen((user) {
        if (user != null && userCompleter.isCompleted == false) {
          userCompleter.complete(user);
        }
      });

      final user = await userCompleter.future.timeout(
        const Duration(seconds: 2),
        onTimeout: () => null,
      );

      if (user != null) {
        final users = await userRepository.getUsers(email: user.email, limit: 1, offset: 0);
        if (users.isEmpty) {
          emit(AuthNotSignedIn());
          return;
        }
        await _handleUserAuthentication({
          'email': user.email,
          'displayName': user.displayName,
          'photoUrl': user.photoURL,
        }, emit);
        event.onSuccess?.call();
      } else {
        emit(AuthNotSignedIn());
      }
    });

    on<ChooseTeacherRole>((event, emit) async {
      emit(Loading());
      try {
        final teachers = await teacherRepository.getTeachers(email: event.user.email, limit: 10, offset: 0);
        final teacher = teachers.isEmpty
            ? await teacherRepository.createTeacher(name: event.user.name, email: event.user.email)
            : teachers.first;

        await userRepository.updateUser(event.user.copyWith(role: 'teacher'));
        emit(AuthSignedInAsTeacher(user: event.user.copyWith(role: 'teacher'), teacher: teacher));
      } catch (e) {
        _logger.e('Error choosing teacher role: $e');
        emit(AuthNotSignedIn());
      }
    });

    on<ChooseStudentRole>((event, emit) async {
      emit(Loading());
      try {
        final students = await studentRepository.getStudents(
          email: event.user.email,
          limit: 10,
          offset: 0,
          extended: true,
        );
        final student = students.isEmpty
            ? await studentRepository.createStudent(name: event.user.name, email: event.user.email)
            : students.first;

        await userRepository.updateUser(event.user.copyWith(role: 'student'));
        emit(AuthSignedInAsStudent(user: event.user.copyWith(role: 'student'), student: student));
      } catch (e) {
        _logger.e('Error choosing student role: $e');
        emit(AuthNotSignedIn());
      }
    });

    on<AttemptEmailSignIn>((event, emit) async {
      emit(Loading());
      try {
        Map<String, dynamic>? response = await emailAuthService.signIn(
          email: event.email,
          password: event.password,
        );

        if (response == null) {
          emit(AuthNotSignedIn());
          return;
        }

        await _handleUserAuthentication(response, emit);
      } catch (e) {
        Logger().e('Email sign in error: $e');
        emit(AuthFailure(e.toString()));
        return;
      }
    });

    on<AttemptEmailSignUp>((event, emit) async {
      emit(Loading());
      try {
        Map<String, dynamic>? response = await emailAuthService.signUp(
          email: event.email,
          password: event.password,
          displayName: event.displayName,
        );

        await userRepository.createUser(
          name: response?['displayName'] ?? event.displayName,
          email: response?['email'] ?? event.email,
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
      await googleAuthServices.signOut();
      await emailAuthService.signOut();
      emit(AuthNotSignedIn());
    });
  }

  Future<void> _handleUserAuthentication(
    Map<String, dynamic> response,
    Emitter<AuthState> emit,
  ) async {
    final users = await userRepository.getUsers(email: response['email'], limit: 1, offset: 0);
    final photoUrl = response['photoUrl'] as String?;

    final LumenUser lumenUser = users.isEmpty
        ? (await userRepository.createUser(
            name: response['displayName'],
            email: response['email'],
          )).copyWith(photoUrl: photoUrl)
        : users.first.copyWith(photoUrl: photoUrl);

    if (lumenUser.role == null) {
      Logger().w('User role is null for user: ${lumenUser.id}');
      emit(AuthSignedInAsAnonymous(lumenUser));
      return;
    } else if (lumenUser.role == 'teacher') {
      final teachers = await teacherRepository.getTeachers(email: response['email'], limit: 10, offset: 0);
      final teacher = teachers.isEmpty
          ? await teacherRepository.createTeacher(
              name: response['displayName'],
              email: response['email'],
            )
          : teachers.first;
      emit(AuthSignedInAsTeacher(user: lumenUser, teacher: teacher));
      return;
    } else if (lumenUser.role == 'student') {
      final students = await studentRepository.getStudents(
        email: response['email'],
        limit: 10,
        offset: 0,
        extended: true,
      );
      final student = students.isEmpty
          ? await studentRepository.createStudent(
              name: response['displayName'],
              email: response['email'],
            )
          : students.first;
      emit(AuthSignedInAsStudent(user: lumenUser, student: student));
      return;
    } else {
      emit(AuthNotSignedIn());
      return;
    }
  }
}
