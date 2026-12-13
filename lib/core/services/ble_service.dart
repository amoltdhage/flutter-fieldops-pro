import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_reactive_ble/flutter_reactive_ble.dart';

/// Live proximity reading from an industrial BLE asset beacon.
class BleBeaconReading {
  const BleBeaconReading({
    required this.deviceId,
    required this.beaconUuid,
    required this.assetName,
    required this.rssi,
    required this.distanceMeters,
    required this.observedAt,
    this.isTargetLocked = false,
  });

  final String deviceId;
  final String beaconUuid;
  final String assetName;
  final int rssi;
  final double distanceMeters;
  final DateTime observedAt;
  final bool isTargetLocked;

  bool get isImmediateProximity => distanceMeters <= 2.0;

  BleBeaconReading copyWith({
    int? rssi,
    double? distanceMeters,
    DateTime? observedAt,
    bool? isTargetLocked,
  }) {
    return BleBeaconReading(
      deviceId: deviceId,
      beaconUuid: beaconUuid,
      assetName: assetName,
      rssi: rssi ?? this.rssi,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      observedAt: observedAt ?? this.observedAt,
      isTargetLocked: isTargetLocked ?? this.isTargetLocked,
    );
  }
}

/// Abstract BLE proximity engine interface for hardware + simulated testing.
abstract class BleService {
  Stream<List<BleBeaconReading>> scanNearbyBeacons();
  Future<void> dispose();

  /// Log-distance path-loss model: d = 10 ^ ((txPower - rssi) / (10 * n)).
  static double estimateDistanceMeters(
    int rssi, {
    int txPowerAt1m = -54,
    double pathLossExponent = 2.4,
  }) {
    final exponent = (txPowerAt1m - rssi) / (10.0 * pathLossExponent);
    final raw = math.pow(10.0, exponent).toDouble();
    return double.parse(raw.clamp(0.2, 60.0).toStringAsFixed(2));
  }
}

/// Hardware BLE scanner backed by `flutter_reactive_ble`.
class ReactiveBleService implements BleService {
  ReactiveBleService({FlutterReactiveBle? ble})
    : _ble = ble ?? FlutterReactiveBle();

  final FlutterReactiveBle _ble;
  StreamSubscription<DiscoveredDevice>? _scanSub;
  final Map<String, BleBeaconReading> _cache = {};
  final StreamController<List<BleBeaconReading>> _controller =
      StreamController<List<BleBeaconReading>>.broadcast();

  static const Map<String, String> _knownBeaconNames = {
    'UUID-9821-BC01': 'Turbine Generator Unit #4',
    'UUID-4410-AX02': 'Hydraulic Valve Assembly B',
    'UUID-7731-TX09': 'Substation Transformer T-09',
    'UUID-1180-CM03': 'Cryo Coolant Manifold #3',
  };

  @override
  Stream<List<BleBeaconReading>> scanNearbyBeacons() {
    _scanSub?.cancel();
    _scanSub = _ble
        .scanForDevices(withServices: const [], scanMode: ScanMode.lowLatency)
        .listen(
          (device) {
            final label =
                _knownBeaconNames[device.id] ??
                (device.name.isNotEmpty
                    ? device.name
                    : 'Industrial Asset ${device.id}');
            final distance = BleService.estimateDistanceMeters(device.rssi);
            _cache[device.id] = BleBeaconReading(
              deviceId: device.id,
              beaconUuid: device.id,
              assetName: label,
              rssi: device.rssi,
              distanceMeters: distance,
              observedAt: DateTime.now().toUtc(),
              isTargetLocked: distance <= 2.0,
            );
            final sorted = _cache.values.toList()
              ..sort((a, b) => a.distanceMeters.compareTo(b.distanceMeters));
            _controller.add(sorted);
          },
          onError: (_) {
            // Fallback gracefully if platform BLE radio is unavailable.
          },
        );

    return _controller.stream;
  }

  @override
  Future<void> dispose() async {
    await _scanSub?.cancel();
    await _controller.close();
  }
}

/// Deterministic simulated BLE radar stream for macOS, emulators, and tests.
class SimulatedBleService implements BleService {
  SimulatedBleService({this.tickInterval = const Duration(milliseconds: 900)}) {
    _controller = StreamController<List<BleBeaconReading>>.broadcast(
      onListen: () {
        _emitSnapshot();
        _timer?.cancel();
        _timer = Timer.periodic(tickInterval, (_) => _emitSnapshot());
      },
      onCancel: () {
        _timer?.cancel();
        _timer = null;
      },
    );
  }

  final Duration tickInterval;
  Timer? _timer;
  int _tick = 0;
  late final StreamController<List<BleBeaconReading>> _controller;

  @override
  Stream<List<BleBeaconReading>> scanNearbyBeacons() {
    scheduleMicrotask(_emitSnapshot);
    return _controller.stream;
  }

  void _emitSnapshot() {
    if (_controller.isClosed) return;
    _tick++;
    final wave = math.sin(_tick * 0.65);
    final now = DateTime.now().toUtc();

    final turbineRssi = (-58 + (wave * 2).round());
    final valveRssi = (-75 + (wave * 3).round());
    final transformerRssi = (-82 + (wave * 2).round());
    final manifoldRssi = (-88 + (wave * 1).round());

    final readings = [
      BleBeaconReading(
        deviceId: 'ble-9821-bc01',
        beaconUuid: 'UUID-9821-BC01',
        assetName: 'Turbine Generator Unit #4',
        rssi: turbineRssi,
        distanceMeters: BleService.estimateDistanceMeters(turbineRssi),
        observedAt: now,
        isTargetLocked: true,
      ),
      BleBeaconReading(
        deviceId: 'ble-4410-ax02',
        beaconUuid: 'UUID-4410-AX02',
        assetName: 'Hydraulic Valve Assembly B',
        rssi: valveRssi,
        distanceMeters: BleService.estimateDistanceMeters(valveRssi),
        observedAt: now,
      ),
      BleBeaconReading(
        deviceId: 'ble-7731-tx09',
        beaconUuid: 'UUID-7731-TX09',
        assetName: 'Substation Transformer T-09',
        rssi: transformerRssi,
        distanceMeters: BleService.estimateDistanceMeters(transformerRssi),
        observedAt: now,
      ),
      BleBeaconReading(
        deviceId: 'ble-1180-cm03',
        beaconUuid: 'UUID-1180-CM03',
        assetName: 'Cryo Coolant Manifold #3',
        rssi: manifoldRssi,
        distanceMeters: BleService.estimateDistanceMeters(manifoldRssi),
        observedAt: now,
      ),
    ]..sort((a, b) => a.distanceMeters.compareTo(b.distanceMeters));

    _controller.add(readings);
  }

  @override
  Future<void> dispose() async {
    _timer?.cancel();
    await _controller.close();
  }
}
