import 'package:flutter/foundation.dart';

@immutable
final class VxToastAction {
  const VxToastAction({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;
}
