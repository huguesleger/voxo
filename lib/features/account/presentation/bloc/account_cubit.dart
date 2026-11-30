import 'package:flutter/foundation.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/account/domain/teacher_data_repository.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';

part 'package:voxo/features/account/presentation/bloc/account_state.dart';

final class AccountCubit extends SafeCubit<AccountState> {
  AccountCubit({
    required AccountId teacher,
    AuthRepository? repository,
    TeacherDataRepository? teacherData,
    Duration? minimalLoading,
  }) : _teacher = teacher,
       _repository = repository ?? getIt.get<AuthRepository>(),
       _teacherData = teacherData ?? getIt.get<TeacherDataRepository>(),
       _minimalLoading = minimalLoading ?? VxLoader.minDuration,
       super(const AccountIdle());

  final AccountId _teacher;
  final AuthRepository _repository;
  final TeacherDataRepository _teacherData;
  final Duration _minimalLoading;

  bool get _busy => switch (state) {
    AccountSigningOut() || AccountDeleting() => true,
    AccountIdle() || AccountFailed() => false,
  };

  Future<void> signOut() {
    if (_busy) return Future<void>.value();
    emit(const AccountSigningOut());
    return _repository
        .signOut()
        .withMinimalDelay(_minimalLoading)
        .match<AccountState>(AccountFailed.new, (_) => const AccountIdle())
        .map(emit)
        .run();
  }

  Future<void> deleteAccount(String password) {
    if (_busy) return Future<void>.value();
    emit(const AccountDeleting());
    return _repository
        .reauthenticate(password)
        .flatMap((_) => _teacherData.deleteAll(_teacher))
        .flatMap((_) => _repository.deleteAccount())
        .withMinimalDelay(_minimalLoading)
        .match<AccountState>(AccountFailed.new, (_) => const AccountIdle())
        .map(emit)
        .run();
  }
}
