part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<OnboardingPageRoute>(path: onboardingPath)
class OnboardingPageRoute extends GoRouteData with $OnboardingPageRoute {
  const OnboardingPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      BlocProvider<OnboardingCubit>(create: (_) => OnboardingCubit(), child: const OnboardingScreen());
}
