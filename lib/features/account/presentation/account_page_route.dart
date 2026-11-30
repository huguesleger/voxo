part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<AccountPageRoute>(path: accountPath)
class AccountPageRoute extends GoRouteData with $AccountPageRoute {
  const AccountPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => switch (context.read<SessionCubit>().state) {
    SignedIn(:final Account account) => BlocProvider<AccountCubit>(
      create: (_) => AccountCubit(teacher: account.id),
      child: const AccountScreen(),
    ),
    SessionUnknown() || SignedOut() => const LaunchScreen(),
  };
}
