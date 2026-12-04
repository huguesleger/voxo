part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<ExportFilePageRoute>(path: exportFilePath)
class ExportFilePageRoute extends GoRouteData with $ExportFilePageRoute {
  const ExportFilePageRoute({required this.$extra});

  final ExportedFile $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider<ExportFileCubit>(
    create: (_) => ExportFileCubit(file: $extra.file),
    child: ExportFileScreen(exported: $extra),
  );
}
