part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<GalleryPageRoute>(path: galleryPath)
class GalleryPageRoute extends GoRouteData with $GalleryPageRoute {
  const GalleryPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const GalleryScreen();
}
