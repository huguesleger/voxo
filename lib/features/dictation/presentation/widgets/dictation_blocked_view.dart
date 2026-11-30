import 'package:flutter/material.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/presentation/widgets/failure_view.dart';

class DictationBlockedView extends StatelessWidget {
  const DictationBlockedView({required this.failure, super.key});

  final AppFailure failure;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: FailureView(failure: failure),
  );
}
