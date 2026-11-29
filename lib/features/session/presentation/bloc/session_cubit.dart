import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/features/auth/domain/auth_repository.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';

part 'package:voxo/features/session/presentation/bloc/session_state.dart';

final class SessionCubit extends SafeCubit<SessionState> {
  SessionCubit({AuthRepository? authRepository}) : super(const SessionUnknown()) {
    _accounts = (authRepository ?? getIt.get<AuthRepository>()).watchSession().listen(
      (Option<Account> account) => emit(account.match<SessionState>(() => const SignedOut(), SignedIn.new)),
    );
  }

  late final StreamSubscription<Option<Account>> _accounts;

  @override
  Future<void> close() async {
    await _accounts.cancel();
    return super.close();
  }
}
