import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:logger/logger.dart';
import 'package:tarklo/i18n/strings.g.dart';

import '../../models/tarklo_user.dart';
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
      if (state is Loading) {
        return;
      }
      emit(Loading());
      try {
        final idToken = await _idTokenFromGoogle(event.account);
        if (idToken == null || idToken.isEmpty) {
          emit(AuthFailure(t.errors.auth.googleToken));
          return;
        }

        final session = await authRepository.loginWithGoogle(idToken);
        final user = await _hydrateUser(session.user);
        await _emitSignedIn(user, emit);
      } catch (e) {
        _logger.e(e);
        emit(AuthFailure(e.toString()));
      }
    });

    on<AuthCheck>((event, emit) async {
      try {
        if (AuthSession.instance.hasAccessToken) {
          final sessionUser = await _loadSessionUser();
          await _emitSignedIn(sessionUser, emit);
          event.onSuccess?.call();
          return;
        }
      } catch (e) {
        _logger.w('Session restore failed: $e');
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
        Logger().e('Email sign in error: $e'); // i18n-ignore
        emit(AuthFailure(e.toString()));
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
        Logger().d('User created successfully'); // i18n-ignore
        emit(EmailAccountCreationSuccess(event.email));
        emit(AuthNotSignedIn());
      } catch (e) {
        Logger().e('Email sign up error: $e'); // i18n-ignore
        emit(AuthFailure(e.toString()));
      }
    });

    on<SendPasswordResetEmail>((event, emit) async {
      try {
        await emailAuthService.sendPasswordResetEmail(email: event.email);
        emit(PasswordResetEmailSent(event.email));
      } catch (e) {
        Logger().e('Password reset error: $e'); // i18n-ignore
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

  Future<String?> _idTokenFromGoogle(GoogleSignInAccount? account) async {
    if (account != null) {
      final token = account.authentication.idToken;
      if (token != null && token.isNotEmpty) {
        return token;
      }
    }
    final result = await googleAuthServices.signIn();
    return result?.idToken;
  }

  Future<TarkloUser> _loadSessionUser() async {
    final me = await authRepository.me();
    return _hydrateUser(me);
  }

  Future<TarkloUser> _hydrateUser(TarkloUser user) async {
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

  Future<void> _emitSignedIn(TarkloUser user, Emitter<AuthState> emit) async {
    if (user.role == null) {
      Logger().w('User role is null for user: ${user.id}'); // i18n-ignore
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
