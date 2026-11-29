import 'package:flutter/material.dart';
import 'package:voxo/core/core.dart';
import 'package:voxo/core/presentation/failure_message.dart';
import 'package:voxo/core_ui/core_ui.dart';

class FailureView extends StatelessWidget {
  const FailureView({required this.failure, super.key});

  final AppFailure failure;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: VxMessageView(message: failureMessage(failure)),
  );
}
