import 'package:flutter_test/flutter_test.dart';
import 'package:voxo/core/core.dart';

class CounterCubit extends SafeCubit<int> {
  CounterCubit() : super(0);

  void increment() => emit(state + 1);
}

void main() {
  test('ignores states emitted after close', () async {
    final CounterCubit cubit = CounterCubit();
    await cubit.close();

    cubit.increment();

    expect(cubit.state, 0);
  });
}
