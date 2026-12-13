import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../database/app_database.dart';
import '../network/api_client.dart';
import '../services/ble_service.dart';
import '../services/conflict_resolver.dart';
import '../services/haptic_service.dart';
import '../services/location_service.dart';
import '../services/scanner_service.dart';
import '../utils/demo_seed_service.dart';

part 'core_providers.g.dart';

/// Tracks simulated/live network reachability across the app.
@Riverpod(keepAlive: true)
class NetworkOnline extends _$NetworkOnline {
  @override
  bool build() => true;

  void setOnline(bool online) => state = online;
  void toggle() => state = !state;
}

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
}

@Riverpod(keepAlive: true)
SyncRemoteTransport apiClient(Ref ref) {
  return ApiClient(isOnlineCheck: () => ref.read(networkOnlineProvider));
}

@Riverpod(keepAlive: true)
ConflictResolver conflictResolver(Ref ref) => const ConflictResolver();

@Riverpod(keepAlive: true)
BleService bleService(Ref ref) {
  final useSimulated =
      kIsWeb ||
      (!Platform.isIOS && !Platform.isAndroid) ||
      const bool.fromEnvironment(
        'FIELDOPS_SIMULATED_HARDWARE',
        defaultValue: true,
      );

  final service = useSimulated ? SimulatedBleService() : ReactiveBleService();
  ref.onDispose(() {
    service.dispose();
  });
  return service;
}

@Riverpod(keepAlive: true)
LocationService locationService(Ref ref) {
  final useSimulated =
      kIsWeb ||
      (!Platform.isIOS && !Platform.isAndroid) ||
      const bool.fromEnvironment(
        'FIELDOPS_SIMULATED_HARDWARE',
        defaultValue: true,
      );
  return useSimulated
      ? SimulatedLocationService()
      : GeolocatorLocationService();
}

@Riverpod(keepAlive: true)
ScannerService scannerService(Ref ref) => const ScannerService();

@Riverpod(keepAlive: true)
HapticService hapticService(Ref ref) => const HapticService();

@Riverpod(keepAlive: true)
DemoSeedService demoSeedService(Ref ref) {
  return DemoSeedService(
    db: ref.watch(appDatabaseProvider),
    transport: ref.watch(apiClientProvider),
  );
}
