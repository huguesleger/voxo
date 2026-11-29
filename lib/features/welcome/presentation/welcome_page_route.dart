part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<WelcomePageRoute>(path: welcomePath)
class WelcomePageRoute extends GoRouteData with $WelcomePageRoute {
  const WelcomePageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const WelcomeScreen();
}
