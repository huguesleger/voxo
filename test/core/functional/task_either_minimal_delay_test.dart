import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:voxo/core/core.dart';

void main() {
  const Duration minimal = Duration(milliseconds: 50);

  test('withMinimalDelay waits at least the given duration', () async {
    final Stopwatch watch = Stopwatch()..start();
    final Either<AppFailure, int> result = await TaskEither<AppFailure, int>.right(1).withMinimalDelay(minimal).run();

    expect(result, right<AppFailure, int>(1));
    expect(watch.elapsed, greaterThanOrEqualTo(minimal));
  });

  test('withMinimalDelayOnRight returns a failure right away', () async {
    final Stopwatch watch = Stopwatch()..start();
    final Either<AppFailure, int> result = await TaskEither<AppFailure, int>.left(
      const UnknownFailure(),
    ).withMinimalDelayOnRight(const Duration(seconds: 5)).run();

    expect(result, left<AppFailure, int>(const UnknownFailure()));
    expect(watch.elapsed, lessThan(const Duration(seconds: 5)));
  });
}
