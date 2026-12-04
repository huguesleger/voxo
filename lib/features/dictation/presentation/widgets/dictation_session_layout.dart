import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';
import 'package:voxo/features/dictation/presentation/dictation_request.dart';
import 'package:voxo/features/dictation/presentation/widgets/dictation_header.dart';

class DictationSessionLayout extends StatelessWidget {
  const DictationSessionLayout({required this.request, required this.body, super.key});

  final DictationRequest request;
  final Widget body;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      DictationHeader(request: request),
      const SizedBox(height: VxSpacing.large),
      Expanded(child: body),
    ],
  );
}
