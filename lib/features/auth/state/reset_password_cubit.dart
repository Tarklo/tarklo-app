import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarklo/api/api.dart';

import 'auth_message.dart';
import 'auth_rules.dart';

enum ResetField { password, confirm, form }

/// Where the reset stands: choosing a password, the link is unusable, or done.
enum ResetStage { choose, badLink, changed }

/// An inline error on the reset page. It keeps the message, not its text, so the line is written in
/// whichever language is showing when it is drawn. [tick] changes with every failure so the field
/// shakes again even when the message is the same.
class ResetError extends Equatable {
  const ResetError(this.message, this.tick);

  final AuthMessage message;
  final int tick;

  @override
  List<Object?> get props => [message, tick];
}

class ResetPasswordState extends Equatable {
  const ResetPasswordState({this.stage = ResetStage.choose, this.busy = false, this.success = false, this.peek = false, this.errors = const {}, this.linkProblem = false});

  final ResetStage stage;
  final bool busy;

  /// The button is mint with a tick before the step moves on.
  final bool success;
  final bool peek;
  final Map<ResetField, ResetError> errors;

  /// The server turned the token down: offer a new link under the error.
  final bool linkProblem;

  ResetPasswordState copyWith({ResetStage? stage, bool? busy, bool? success, bool? peek, Map<ResetField, ResetError>? errors, bool? linkProblem}) => ResetPasswordState(
    stage: stage ?? this.stage,
    busy: busy ?? this.busy,
    success: success ?? this.success,
    peek: peek ?? this.peek,
    errors: errors ?? this.errors,
    linkProblem: linkProblem ?? this.linkProblem,
  );

  @override
  List<Object?> get props => [stage, busy, success, peek, errors, linkProblem];
}

/// Sets a new password with the token from the reset email (/reset-password?token=…).
class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit({required String? token, TarkloApi? api, Duration settle = const Duration(milliseconds: 900)})
    : _token = token?.trim() ?? '',
      _api = api,
      _settle = settle,
      super(ResetPasswordState(stage: (token?.trim() ?? '').isEmpty ? ResetStage.badLink : ResetStage.choose));

  final String _token;
  final TarkloApi? _api;
  final Duration _settle;
  int _tick = 0;
  Timer? _timer;

  void togglePeek() => emit(state.copyWith(peek: !state.peek));

  void clearError(ResetField f) {
    if (!state.errors.containsKey(f)) return;
    emit(state.copyWith(errors: {...state.errors}..remove(f)));
  }

  Future<void> submit({required String password, required String confirm}) async {
    if (state.busy || state.success || state.stage != ResetStage.choose) return;
    final errs = <ResetField, AuthMessage>{
      if (password.length < minPasswordLength) ResetField.password: AuthMessage.errPass,
      if (password.length >= minPasswordLength && confirm != password) ResetField.confirm: AuthMessage.errMismatch,
    };
    if (errs.isNotEmpty) {
      emit(state.copyWith(errors: {for (final e in errs.entries) e.key: ResetError(e.value, ++_tick)}, linkProblem: false));
      return;
    }
    emit(state.copyWith(busy: true, errors: const {}, linkProblem: false));
    try {
      await (_api ?? TarkloApi.instance).auth.resetPassword(token: _token, password: password);
    } on ApiException catch (e) {
      // 400 is a bad, expired or used token (the length rule was checked above).
      final bad = e.statusCode == 400 || e.statusCode == 404;
      final message = e.statusCode == null ? AuthMessage.errOffline : (bad ? AuthMessage.errResetExpired : AuthMessage.errResetFailed);
      emit(state.copyWith(busy: false, errors: {ResetField.form: ResetError(message, ++_tick)}, linkProblem: bad));
      return;
    } catch (_) {
      emit(state.copyWith(busy: false, errors: {ResetField.form: ResetError(AuthMessage.errResetFailed, ++_tick)}));
      return;
    }
    emit(state.copyWith(busy: false, success: true));
    _timer = Timer(_settle, () {
      if (!isClosed) emit(state.copyWith(stage: ResetStage.changed, success: false));
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
