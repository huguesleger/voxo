import 'package:flutter/foundation.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';

part 'package:voxo/features/account/presentation/bloc/account_state.dart';

final class AccountCubit extends SafeCubit<AccountState> {
  AccountCubit({AuthRepository? repository, Duration? minimalLoading})
    : _repository = repository ?? getIt.get<AuthRepository>(),
      _minimalLoading = minimalLoading ?? VxLoader.minDuration,
      super(const AccountIdle());

  final AuthRepository _repository;
  final Duration _minimalLoading;

  Future<void> signOut() {
    if (state is AccountSigningOut) return Future<void>.value();
    emit(const AccountSigningOut());
    return _repository
        .signOut()
        .withMinimalDelay(_minimalLoading)
        .match<AccountState>(AccountFailed.new, (_) => const AccountIdle())
        .map(emit)
        .run();
  }
}
