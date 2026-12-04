part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<ClassCompletedPageRoute>(path: classCompletedPath)
class ClassCompletedPageRoute extends GoRouteData with $ClassCompletedPageRoute {
  const ClassCompletedPageRoute({required this.$extra});

  final ClassCompletion $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) => ClassCompletedScreen(completion: $extra);
}
