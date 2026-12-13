import 'dart:async';
import 'dart:math' as math;

import 'package:geolocator/geolocator.dart';

/// Immutable GPS telemetry coordinate stamped onto field evidence and sector logs.
class GeoCoordinate {
  const GeoCoordinate({
    required this.latitude,
    required this.longitude,
    required this.accuracyMeters,
    required this.altitudeMeters,
    required this.speedMetersPerSecond,
    required this.timestamp,
  });

  final double latitude;
  final double longitude;
  final double accuracyMeters;
  final double altitudeMeters;
  final double speedMetersPerSecond;
  final DateTime timestamp;

  String get formattedLatLng =>
      '${latitude.toStringAsFixed(5)}, ${longitude.toStringAsFixed(5)}';
}

abstract class LocationService {
  Future<GeoCoordinate> getCurrentCoordinate();
  Stream<GeoCoordinate> watchTelemetryStream();
}

/// Hardware geolocation service backed by `geolocator` with safe fallback.
class GeolocatorLocationService implements LocationService {
  GeolocatorLocationService({LocationService? fallback})
    : _fallback = fallback ?? SimulatedLocationService();

  final LocationService _fallback;

  @override
  Future<GeoCoordinate> getCurrentCoordinate() async {
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) return await _fallback.getCurrentCoordinate();

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return await _fallback.getCurrentCoordinate();
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 4),
        ),
      );
      return GeoCoordinate(
        latitude: pos.latitude,
        longitude: pos.longitude,
        accuracyMeters: pos.accuracy,
        altitudeMeters: pos.altitude,
        speedMetersPerSecond: pos.speed,
        timestamp: pos.timestamp,
      );
    } catch (_) {
      return _fallback.getCurrentCoordinate();
    }
  }

  @override
  Stream<GeoCoordinate> watchTelemetryStream() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 5,
      ),
    ).map(
      (pos) => GeoCoordinate(
        latitude: pos.latitude,
        longitude: pos.longitude,
        accuracyMeters: pos.accuracy,
        altitudeMeters: pos.altitude,
        speedMetersPerSecond: pos.speed,
        timestamp: pos.timestamp,
      ),
    );
  }
}

/// Deterministic simulated field telemetry for Sector 7 Substation Alpha.
class SimulatedLocationService implements LocationService {
  int _step = 0;

  @override
  Future<GeoCoordinate> getCurrentCoordinate() async {
    _step++;
    final delta = math.sin(_step * 0.4) * 0.00018;
    return GeoCoordinate(
      latitude: 37.77492 + delta,
      longitude: -122.41941 + delta,
      accuracyMeters: 3.2,
      altitudeMeters: 42.5,
      speedMetersPerSecond: 0.8,
      timestamp: DateTime.now().toUtc(),
    );
  }

  @override
  Stream<GeoCoordinate> watchTelemetryStream() async* {
    yield await getCurrentCoordinate();
    yield* Stream.periodic(
      const Duration(seconds: 2),
      (_) {},
    ).asyncMap((_) => getCurrentCoordinate());
  }
}
