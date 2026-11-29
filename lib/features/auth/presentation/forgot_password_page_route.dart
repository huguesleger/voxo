part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<ForgotPasswordPageRoute>(path: forgotPasswordPath)
class ForgotPasswordPageRoute extends GoRouteData with $ForgotPasswordPageRoute {
  const ForgotPasswordPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      BlocProvider<ForgotPasswordCubit>(create: (_) => ForgotPasswordCubit(), child: const ForgotPasswordScreen());
}
