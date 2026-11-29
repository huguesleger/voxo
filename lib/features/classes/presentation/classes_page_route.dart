part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<ClassesPageRoute>(path: classesPath)
class ClassesPageRoute extends GoRouteData with $ClassesPageRoute {
  const ClassesPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const ClassesScreen();
}
