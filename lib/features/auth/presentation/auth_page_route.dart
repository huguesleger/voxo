part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<SignInPageRoute>(path: signInPath)
class SignInPageRoute extends GoRouteData with $SignInPageRoute {
  const SignInPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider<AuthCubit>(
    create: (_) => AuthCubit(mode: const SignInMode()),
    child: const AuthScreen(),
  );
}

@TypedGoRoute<RegisterPageRoute>(path: registerPath)
class RegisterPageRoute extends GoRouteData with $RegisterPageRoute {
  const RegisterPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider<AuthCubit>(
    create: (_) => AuthCubit(mode: const RegisterMode()),
    child: const AuthScreen(),
  );
}
