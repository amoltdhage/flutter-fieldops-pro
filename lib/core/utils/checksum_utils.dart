import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../services/location_service.dart';

/// Integrity checksum and EXIF-like evidence metadata utilities.
abstract final class ChecksumUtils {
  static String sha256OfMap(Map<String, dynamic> payload) {
    final canonical = jsonEncode(payload);
    return sha256.convert(utf8.encode(canonical)).toString().substring(0, 16);
  }

  static String buildEvidenceMetadataJson({
    required String technicianId,
    required GeoCoordinate coordinate,
    required String captureKind,
    String? equipmentId,
  }) {
    return jsonEncode({
      'technicianId': technicianId,
      'captureKind': captureKind,
      'equipmentId': equipmentId,
      'gpsLat': coordinate.latitude,
      'gpsLng': coordinate.longitude,
      'gpsAccuracyM': coordinate.accuracyMeters,
      'altitudeM': coordinate.altitudeMeters,
      'stampedAtUtc': coordinate.timestamp.toIso8601String(),
      'exifVerified': true,
    });
  }
}
