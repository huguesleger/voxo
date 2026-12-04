import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/router/route_paths.dart';
import 'package:voxo/core/router/session_redirect.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/session/presentation/bloc/session_cubit.dart';

void main() {
  const SignedIn signedIn = SignedIn(Account(id: AccountId('claire'), email: 'claire@example.test', name: None()));

  Option<String> redirect(SessionState session, String location, {bool onboarded = true}) =>
      sessionRedirect(session, location, onboarded: onboarded);

  test('waits on the launch screen while the session is unknown', () {
    expect(redirect(const SessionUnknown(), welcomePath), some(launchPath));
    expect(redirect(const SessionUnknown(), launchPath), none<String>());
  });

  test('shows the onboarding to a signed out teacher on the first launch', () {
    expect(redirect(const SignedOut(), launchPath, onboarded: false), some(onboardingPath));
    expect(redirect(const SignedOut(), signInPath, onboarded: false), some(onboardingPath));
    expect(redirect(const SignedOut(), onboardingPath, onboarded: false), none<String>());
  });

  test('keeps a signed out teacher on the public screens once onboarded', () {
    expect(redirect(const SignedOut(), signInPath), none<String>());
    expect(redirect(const SignedOut(), forgotPasswordPath), none<String>());
    expect(redirect(const SignedOut(), classesPath), some(welcomePath));
    expect(redirect(const SignedOut(), launchPath), some(welcomePath));
    expect(redirect(const SignedOut(), onboardingPath), some(welcomePath));
  });

  test('sends a signed in teacher to the classes, onboarded or not', () {
    expect(redirect(signedIn, launchPath), some(classesPath));
    expect(redirect(signedIn, registerPath), some(classesPath));
    expect(redirect(signedIn, accountPath), none<String>());
    expect(redirect(signedIn, launchPath, onboarded: false), some(classesPath));
    expect(redirect(signedIn, onboardingPath, onboarded: false), some(classesPath));
  });
}
