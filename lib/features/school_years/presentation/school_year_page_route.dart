part of 'package:voxo/core/router/routes.dart';

@TypedGoRoute<SchoolYearPageRoute>(path: schoolYearPath)
class SchoolYearPageRoute extends GoRouteData with $SchoolYearPageRoute {
  const SchoolYearPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => switch (context.read<SessionCubit>().state) {
    SignedIn(:final Account account) => BlocProvider<SchoolYearCubit>(
      create: (_) => SchoolYearCubit(teacher: account.id),
      child: const SchoolYearScreen(),
    ),
    SessionUnknown() || SignedOut() => const LaunchScreen(),
  };
}
