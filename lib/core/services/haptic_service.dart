import 'package:flutter/services.dart';

/// Tactile confirmation presets for gloved industrial field usage.
class HapticService {
  const HapticService();

  Future<void> checklistTick() => HapticFeedback.selectionClick();

  Future<void> scanVerified() => HapticFeedback.heavyImpact();

  Future<void> warningPulse() => HapticFeedback.mediumImpact();

  Future<void> proximityBeat(double distanceMeters) {
    if (distanceMeters <= 1.5) return HapticFeedback.heavyImpact();
    if (distanceMeters <= 3.5) return HapticFeedback.mediumImpact();
    return HapticFeedback.lightImpact();
  }
}
