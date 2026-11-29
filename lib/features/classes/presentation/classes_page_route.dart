part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<ClassesPageRoute>(path: classesPath)
class ClassesPageRoute extends GoRouteData with $ClassesPageRoute {
  const ClassesPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => switch (context.read<SessionCubit>().state) {
    SignedIn(:final Account account) => BlocProvider<ClassesCubit>(
      create: (_) => ClassesCubit(teacher: account.id)..watch(),
      child: const ClassesScreen(),
    ),
    SessionUnknown() || SignedOut() => const LaunchScreen(),
  };
}
