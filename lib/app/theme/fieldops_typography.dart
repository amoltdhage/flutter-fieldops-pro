import 'package:flutter/material.dart';

import 'fieldops_colors.dart';

/// Tactical Mono & Sans typographic scale for mission-critical legibility.
abstract final class FieldOpsTypography {
  static const String monoFamily = 'monospace';

  static const TextStyle display = TextStyle(
    fontSize: 28,
    height: 1.2,
    fontWeight: FontWeight.w700,
    color: FieldOpsColors.textPrimary,
    letterSpacing: -0.4,
  );

  static const TextStyle headline = TextStyle(
    fontSize: 18,
    height: 1.3,
    fontWeight: FontWeight.w600,
    color: FieldOpsColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontSize: 15,
    height: 1.45,
    fontWeight: FontWeight.w400,
    color: FieldOpsColors.textPrimary,
  );

  static const TextStyle mono = TextStyle(
    fontFamily: monoFamily,
    fontSize: 13,
    height: 1.35,
    fontWeight: FontWeight.w500,
    color: FieldOpsColors.textPrimary,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 11,
    height: 1.3,
    fontWeight: FontWeight.w500,
    color: FieldOpsColors.textSecondary,
    letterSpacing: 0.4,
  );

  static const TextStyle sectionLabel = TextStyle(
    fontSize: 12,
    height: 1.2,
    fontWeight: FontWeight.w700,
    color: FieldOpsColors.industrialAmber,
    letterSpacing: 1.2,
  );
}
