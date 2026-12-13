import 'package:flutter/material.dart';

import 'fieldops_colors.dart';
import 'fieldops_typography.dart';

/// Bio-Industrial dark theme with oversized 48pt minimum tap targets
/// and 1px hairline borders over OLED Canvas Void.
abstract final class AppTheme {
  static ThemeData get bioIndustrialDark {
    const colorScheme = ColorScheme.dark(
      surface: FieldOpsColors.surfaceBase,
      primary: FieldOpsColors.industrialAmber,
      onPrimary: FieldOpsColors.canvasVoid,
      secondary: FieldOpsColors.tacticalTeal,
      onSecondary: FieldOpsColors.canvasVoid,
      error: FieldOpsColors.criticalCrimson,
      onError: FieldOpsColors.textPrimary,
      onSurface: FieldOpsColors.textPrimary,
      outline: FieldOpsColors.surfaceBorder,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: FieldOpsColors.canvasVoid,
      canvasColor: FieldOpsColors.canvasVoid,
      dividerColor: FieldOpsColors.surfaceBorder,
      appBarTheme: const AppBarTheme(
        backgroundColor: FieldOpsColors.surfaceBase,
        foregroundColor: FieldOpsColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: FieldOpsTypography.headline,
        shape: Border(
          bottom: BorderSide(color: FieldOpsColors.surfaceBorder, width: 1),
        ),
      ),
      cardTheme: CardThemeData(
        color: FieldOpsColors.surfaceBase,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: FieldOpsColors.surfaceBorder, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(48, 48),
          backgroundColor: FieldOpsColors.industrialAmber,
          foregroundColor: FieldOpsColors.canvasVoid,
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          foregroundColor: FieldOpsColors.textPrimary,
          side: const BorderSide(color: FieldOpsColors.surfaceBorder),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: FieldOpsColors.surfaceBase,
        hintStyle: const TextStyle(color: FieldOpsColors.textSecondary),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: FieldOpsColors.surfaceBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: FieldOpsColors.surfaceBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: FieldOpsColors.industrialAmber,
            width: 1.5,
          ),
        ),
      ),
      textTheme: const TextTheme(
        displaySmall: FieldOpsTypography.display,
        titleLarge: FieldOpsTypography.headline,
        bodyMedium: FieldOpsTypography.body,
        bodySmall: FieldOpsTypography.caption,
      ),
    );
  }
}
