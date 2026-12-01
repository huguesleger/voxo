import 'package:flutter/painting.dart';

abstract final class VxRadius {
  static const card = BorderRadius.all(Radius.circular(18));
  static const highlight = BorderRadius.all(Radius.circular(22));
  static const field = BorderRadius.all(Radius.circular(14));
  static const tile = BorderRadius.all(Radius.circular(12));
  static const tag = BorderRadius.all(Radius.circular(8));
  static const pill = BorderRadius.all(Radius.circular(99));
  static const button = BorderRadius.all(Radius.circular(16));
  static const sheet = BorderRadius.vertical(top: Radius.circular(28));
  static const navigation = BorderRadius.all(Radius.circular(34));
}
