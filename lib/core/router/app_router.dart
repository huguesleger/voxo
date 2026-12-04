import 'package:go_router/go_router.dart';
import 'package:voxo/config/setup_get_it.dart';
import 'package:voxo/core/router/route_paths.dart';
import 'package:voxo/core/router/routes.dart';
import 'package:voxo/core/router/session_redirect.dart';
import 'package:voxo/core/router/stream_listenable.dart';
import 'package:voxo/features/onboarding/domain/onboarding_repository.dart';
import 'package:voxo/features/session/presentation/bloc/session_cubit.dart';

GoRouter buildAppRouter(SessionCubit session, {OnboardingRepository? onboarding}) {
  final OnboardingRepository repository = onboarding ?? getIt.get<OnboardingRepository>();
  return GoRouter(
    initialLocation: launchPath,
    refreshListenable: StreamListenable(session.stream),
    redirect: (_, GoRouterState state) =>
        sessionRedirect(session.state, state.matchedLocation, onboarded: repository.completed).toNullable(),
    routes: $appRoutes,
  );
}
