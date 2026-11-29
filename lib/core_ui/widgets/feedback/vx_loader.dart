import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

class VxLoader extends StatelessWidget {
  const VxLoader({this.onBlue = false, super.key});

  final bool onBlue;

  static const Duration minDuration = Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context) => Center(
    child: CircularProgressIndicator.adaptive(
      valueColor: AlwaysStoppedAnimation<Color>(onBlue ? VxColors.mint : VxColors.blue),
    ),
  );
}
