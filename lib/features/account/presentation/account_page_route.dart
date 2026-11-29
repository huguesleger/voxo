part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<AccountPageRoute>(path: accountPath)
class AccountPageRoute extends GoRouteData with $AccountPageRoute {
  const AccountPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      BlocProvider<AccountCubit>(create: (_) => AccountCubit(), child: const AccountScreen());
}
