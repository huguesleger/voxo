part of 'package:voxo/features/account/presentation/bloc/account_cubit.dart';

@immutable
sealed class AccountState {
  const AccountState();
}

final class AccountIdle extends AccountState {
  const AccountIdle();
}

final class AccountSigningOut extends AccountState {
  const AccountSigningOut();
}

final class AccountDeleting extends AccountState {
  const AccountDeleting();
}

final class AccountFailed extends AccountState {
  const AccountFailed(this.failure);
  final AppFailure failure;
}
