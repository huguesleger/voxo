import 'package:flutter/widgets.dart';

class VxMessageAction {
  const VxMessageAction({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;
}
