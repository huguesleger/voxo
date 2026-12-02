import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';

part 'package:voxo/features/auth/presentation/bloc/forgot_password_state.dart';

const Duration _second = Duration(seconds: 1);

final class ForgotPasswordCubit extends SafeCubit<ForgotPasswordState> {
  ForgotPasswordCubit({AuthRepository? repository, Stream<void>? ticks, Duration? resendDelay})
    : _repository = repository ?? getIt.get<AuthRepository>(),
      _ticks = ticks ?? Stream<void>.periodic(_second),
      _resendDelay = resendDelay ?? const Duration(seconds: 60),
      super(const ForgotPasswordEditing(''));

  final AuthRepository _repository;
  final Stream<void> _ticks;
  final Duration _resendDelay;
  StreamSubscription<void>? _clock;

  void update(String email) => switch (state) {
    ForgotPasswordEditing() || ForgotPasswordFailed() => emit(ForgotPasswordEditing(email)),
    ForgotPasswordSending() || ForgotPasswordSent() => null,
  };

  bool canSubmit(String email) => email.trim().isNotEmpty;

  Future<void> submit(String email) {
    if (state is ForgotPasswordSending || !canSubmit(email)) {
      return Future.value();
    }
    final trimmed = email.trim();
    emit(ForgotPasswordSending(trimmed));
    return _repository
        .sendPasswordReset(trimmed)
        .match<ForgotPasswordState>(
          (failure) => ForgotPasswordFailed(trimmed, failure),
          (_) => ForgotPasswordSent(trimmed, _resendDelay),
        )
        .map(_show)
        .run();
  }

  Future<void> resend() => switch (state) {
    ForgotPasswordSent(:final String email, :final Duration resendIn) when resendIn == Duration.zero => submit(email),
    ForgotPasswordSent() ||
    ForgotPasswordEditing() ||
    ForgotPasswordSending() ||
    ForgotPasswordFailed() => Future<void>.value(),
  };

  void _show(ForgotPasswordState next) {
    emit(next);
    unawaited(_clock?.cancel());
    _clock = switch (next) {
      ForgotPasswordSent() => _ticks.listen((_) => _tick()),
      ForgotPasswordEditing() || ForgotPasswordSending() || ForgotPasswordFailed() => null,
    };
  }

  void _tick() => switch (state) {
    ForgotPasswordSent(:final String email, :final Duration resendIn) when resendIn > Duration.zero => emit(
      ForgotPasswordSent(email, resendIn - _second),
    ),
    ForgotPasswordSent() || ForgotPasswordEditing() || ForgotPasswordSending() || ForgotPasswordFailed() => null,
  };

  @override
  Future<void> close() async {
    await _clock?.cancel();
    return super.close();
  }
}
