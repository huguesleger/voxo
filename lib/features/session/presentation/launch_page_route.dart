part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<LaunchPageRoute>(path: launchPath)
class LaunchPageRoute extends GoRouteData with $LaunchPageRoute {
  const LaunchPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const LaunchScreen();
}
