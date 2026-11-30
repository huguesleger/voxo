import 'dart:async';
import 'dart:developer';

/// How long a screen waits for the server to confirm a Firestore write before taking it as queued.
const Duration writePatience = Duration(seconds: 2);

/// Waits for the server to confirm a Firestore [write], at most [patience].
///
/// Firestore applies a write to the local cache at once and sends it as soon as the network is
/// back, but its future only completes on the server's confirmation: offline, a screen waiting for
/// it would spin forever. A rejection within [patience] fails the returned future; after it, the
/// write is taken as queued and a later rejection is only logged.
Future<void> confirmedOrQueued(Future<void> write, {Duration patience = writePatience}) {
  unawaited(
    write.catchError(
      (Object error, StackTrace stack) => log('queued write', name: 'voxo.firestore', stackTrace: stack),
    ),
  );
  return Future.any(<Future<void>>[write, Future<void>.delayed(patience)]);
}
