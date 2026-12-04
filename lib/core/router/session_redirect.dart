import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/router/route_paths.dart';
import 'package:voxo/features/session/presentation/bloc/session_cubit.dart';

const Set<String> _publicPaths = <String>{welcomePath, signInPath, registerPath, forgotPasswordPath, galleryPath};

Option<String> sessionRedirect(SessionState session, String location, {required bool onboarded}) => switch (session) {
  SessionUnknown() => location == launchPath ? none() : some(launchPath),
  SignedOut() when !onboarded => location == onboardingPath ? none() : some(onboardingPath),
  SignedOut() => _publicPaths.contains(location) ? none() : some(welcomePath),
  SignedIn() =>
    _publicPaths.contains(location) || location == launchPath || location == onboardingPath
        ? some(classesPath)
        : none(),
};
