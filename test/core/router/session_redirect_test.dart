import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/router/route_paths.dart';
import 'package:voxo/core/router/session_redirect.dart';
import 'package:voxo/features/auth/domain/entities/account.dart';
import 'package:voxo/features/session/presentation/bloc/session_cubit.dart';

void main() {
  const SignedIn signedIn = SignedIn(Account(id: AccountId('claire'), email: 'claire@example.test', name: None()));

  test('waits on the launch screen while the session is unknown', () {
    expect(sessionRedirect(const SessionUnknown(), welcomePath), some(launchPath));
    expect(sessionRedirect(const SessionUnknown(), launchPath), none<String>());
  });

  test('keeps a signed out teacher on the public screens', () {
    expect(sessionRedirect(const SignedOut(), signInPath), none<String>());
    expect(sessionRedirect(const SignedOut(), forgotPasswordPath), none<String>());
    expect(sessionRedirect(const SignedOut(), classesPath), some(welcomePath));
    expect(sessionRedirect(const SignedOut(), launchPath), some(welcomePath));
  });

  test('sends a signed in teacher to the classes', () {
    expect(sessionRedirect(signedIn, launchPath), some(classesPath));
    expect(sessionRedirect(signedIn, registerPath), some(classesPath));
    expect(sessionRedirect(signedIn, accountPath), none<String>());
  });
}
