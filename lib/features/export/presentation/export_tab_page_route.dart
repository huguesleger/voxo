part of 'package:voxo/core/router/routes.dart';

class ExportTabPageRoute extends GoRouteData with $ExportTabPageRoute {
  const ExportTabPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => switch (context.read<SessionCubit>().state) {
    SignedIn(:final Account account) => BlocProvider<ExportCubit>(
      create: (_) => ExportCubit(teacher: account.id, year: const None(), initialClass: const None())..watch(),
      child: const ExportScreen(),
    ),
    SessionUnknown() || SignedOut() => const LaunchScreen(),
  };
}
