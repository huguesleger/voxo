import 'package:flutter/painting.dart';
import 'package:voxo/core_ui/foundation/vx_colors.dart';
import 'package:voxo/core_ui/gen/fonts.gen.dart';

abstract final class VxTextStyles {
  static const display = TextStyle(
    fontFamily: FontFamily.inter,
    color: VxColors.onBlue,
    fontSize: 28,
    height: 32 / 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
  );
  static const headline = TextStyle(
    fontFamily: FontFamily.inter,
    color: VxColors.ink,
    fontSize: 24,
    height: 30 / 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
  );
  static const title = TextStyle(
    fontFamily: FontFamily.inter,
    color: VxColors.ink,
    fontSize: 20,
    height: 26 / 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
  );
  static const stat = TextStyle(
    fontFamily: FontFamily.inter,
    color: VxColors.onBlue,
    fontSize: 36,
    height: 1,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
  );
  static const sectionTitle = TextStyle(
    fontFamily: FontFamily.inter,
    color: VxColors.ink,
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );
  static const itemTitle = TextStyle(
    fontFamily: FontFamily.inter,
    color: VxColors.ink,
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );
  static const body = TextStyle(
    fontFamily: FontFamily.inter,
    color: VxColors.secondaryText,
    fontSize: 15,
    height: 22 / 15,
  );
  static const reading = TextStyle(
    fontFamily: FontFamily.inter,
    color: VxColors.ink,
    fontSize: 16,
    height: 25 / 16,
  );
  static const transcript = TextStyle(
    fontFamily: FontFamily.inter,
    color: VxColors.onBlue,
    fontSize: 18,
    height: 28 / 18,
  );
  static const detail = TextStyle(
    fontFamily: FontFamily.inter,
    color: VxColors.secondaryText,
    fontSize: 13,
    height: 18 / 13,
  );
  static const caption = TextStyle(
    fontFamily: FontFamily.inter,
    color: VxColors.secondaryText,
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );
  static const overline = TextStyle(
    fontFamily: FontFamily.inter,
    fontSize: 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.8,
  );
  static const tag = TextStyle(fontFamily: FontFamily.inter, fontSize: 12, fontWeight: FontWeight.w600);
  static const chip = TextStyle(fontFamily: FontFamily.inter, fontSize: 13, fontWeight: FontWeight.w600);
  static const button = TextStyle(fontFamily: FontFamily.inter, fontSize: 16, fontWeight: FontWeight.w600);
  static const navigation = TextStyle(fontFamily: FontFamily.inter, fontSize: 12, fontWeight: FontWeight.w500);
}
