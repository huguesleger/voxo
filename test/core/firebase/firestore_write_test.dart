import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voxo/core/firebase/firestore_write.dart';

void main() {
  test('completes as soon as the server confirms the write', () async {
    await expectLater(confirmedOrQueued(Future<void>.value()), completes);
  });

  test('fails when the server rejects the write in time', () async {
    await expectLater(confirmedOrQueued(Future<void>.error(StateError('denied'))), throwsStateError);
  });

  test('takes an unconfirmed write as queued after the patience', () {
    fakeAsync((FakeAsync async) {
      bool done = false;
      confirmedOrQueued(Completer<void>().future).then((_) => done = true);
      async.elapse(writePatience - const Duration(milliseconds: 1));
      expect(done, isFalse);
      async.elapse(const Duration(milliseconds: 1));
      expect(done, isTrue);
    });
  });

  test('only logs a rejection that comes after the patience', () {
    fakeAsync((FakeAsync async) {
      final Completer<void> write = Completer<void>();
      bool done = false;
      confirmedOrQueued(write.future).then((_) => done = true);
      async.elapse(writePatience);
      write.completeError(StateError('denied'));
      async.flushMicrotasks();
      expect(done, isTrue);
    });
  });
}
