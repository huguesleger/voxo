import 'package:flutter/material.dart';
import 'package:voxo/core_ui/core_ui.dart';

abstract final class VxTheme {
  static const ButtonStyle mintButton = ButtonStyle(
    backgroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
      WidgetState.disabled: VxColors.blueSurface,
      WidgetState.any: VxColors.mint,
    }),
    foregroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
      WidgetState.disabled: VxColors.onBlueFaint,
      WidgetState.any: VxColors.blue,
    }),
  );

  static const ButtonStyle onBlueOutlinedButton = ButtonStyle(
    backgroundColor: WidgetStatePropertyAll<Color>(Colors.transparent),
    foregroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
      WidgetState.disabled: VxColors.onBlueFaint,
      WidgetState.any: VxColors.onBlue,
    }),
    side: WidgetStatePropertyAll<BorderSide>(BorderSide(color: VxColors.blueSurface, width: 1.5)),
  );

  static const ButtonStyle onBlueTextButton = ButtonStyle(
    foregroundColor: WidgetStatePropertyAll<Color>(VxColors.onBlue),
  );

  static const ButtonStyle dangerButton = ButtonStyle(
    backgroundColor: WidgetStateProperty<Color>.fromMap(<WidgetStatesConstraint, Color>{
      WidgetState.disabled: VxColors.disabled,
      WidgetState.any: VxColors.error,
    }),
    foregroundColor: WidgetStatePropertyAll<Color>(VxColors.onBlue),
  );

  static const ButtonStyle dangerTextButton = ButtonStyle(
    foregroundColor: WidgetStatePropertyAll<Color>(VxColors.error),
  );

  static ThemeData light() => ThemeData(
    useMaterial3: true,
    fontFamily: FontFamily.inter,
    scaffoldBackgroundColor: VxColors.background,
    colorScheme: ColorScheme.fromSeed(seedColor: VxColors.blue).copyWith(
      primary: VxColors.blue,
      onPrimary: VxColors.onBlue,
      primaryContainer: VxColors.blueSoft,
      onPrimaryContainer: VxColors.blue,
      secondary: VxColors.mint,
      onSecondary: VxColors.blue,
      secondaryContainer: VxColors.mintSoft,
      onSecondaryContainer: VxColors.mintDeep,
      surface: VxColors.surface,
      onSurface: VxColors.ink,
      onSurfaceVariant: VxColors.secondaryText,
      outline: VxColors.line,
      error: VxColors.error,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: VxColors.blue,
        foregroundColor: VxColors.onBlue,
        disabledBackgroundColor: VxColors.disabled,
        disabledForegroundColor: VxColors.placeholder,
        textStyle: VxTextStyles.button,
        minimumSize: const Size.fromHeight(VxSpacing.buttonHeight),
        shape: const RoundedRectangleBorder(borderRadius: VxRadius.button),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: VxColors.blue,
        backgroundColor: VxColors.surface,
        side: const BorderSide(color: VxColors.line),
        textStyle: VxTextStyles.chip,
        minimumSize: const Size.fromHeight(VxSpacing.tapTarget),
        shape: const RoundedRectangleBorder(borderRadius: VxRadius.field),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: VxColors.blue,
        textStyle: VxTextStyles.chip,
        minimumSize: const Size.fromHeight(VxSpacing.tapTarget),
        shape: const RoundedRectangleBorder(borderRadius: VxRadius.pill),
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: VxColors.surface,
      hintStyle: TextStyle(color: VxColors.placeholder),
      prefixIconColor: VxColors.secondaryText,
      suffixIconColor: VxColors.placeholder,
      contentPadding: EdgeInsets.symmetric(horizontal: VxSpacing.medium, vertical: VxSpacing.fieldGap),
      border: OutlineInputBorder(
        borderRadius: VxRadius.field,
        borderSide: BorderSide(color: VxColors.line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: VxRadius.field,
        borderSide: BorderSide(color: VxColors.line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: VxRadius.field,
        borderSide: BorderSide(color: VxColors.blue, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: VxRadius.field,
        borderSide: BorderSide(color: VxColors.error, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: VxRadius.field,
        borderSide: BorderSide(color: VxColors.error, width: 1.5),
      ),
    ),
    textSelectionTheme: const TextSelectionThemeData(cursorColor: VxColors.blue),
  );
}
