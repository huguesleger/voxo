part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<DictationPageRoute>(path: dictationPath)
class DictationPageRoute extends GoRouteData with $DictationPageRoute {
  const DictationPageRoute({required this.$extra});

  final DictationRequest $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider<DictationCubit>(
    create: (_) => DictationCubit(initialText: $extra.initialText)..start(),
    child: DictationScreen(request: $extra),
  );
}
