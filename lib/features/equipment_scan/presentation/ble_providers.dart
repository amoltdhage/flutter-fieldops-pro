import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/database/database_mappers.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/services/ble_service.dart';
import '../../../core/services/location_service.dart';
import '../../work_orders/domain/work_order_models.dart';

part 'ble_providers.g.dart';

@riverpod
Stream<List<BleBeaconReading>> nearbyBeacons(Ref ref) {
  return ref.watch(bleServiceProvider).scanNearbyBeacons();
}

@riverpod
BleBeaconReading? closestBeacon(Ref ref) {
  final beaconsAsync = ref.watch(nearbyBeaconsProvider);
  final list = beaconsAsync.value;
  if (list != null && list.isNotEmpty) {
    return list.first;
  }
  return null;
}

@riverpod
Stream<List<EquipmentAssetEntity>> equipmentAssets(Ref ref) {
  return ref
      .watch(appDatabaseProvider)
      .workOrderDao
      .watchEquipmentAssets()
      .map((rows) => rows.map((r) => r.toEntity()).toList());
}

@riverpod
Stream<GeoCoordinate> liveTelemetryCoordinate(Ref ref) {
  return ref.watch(locationServiceProvider).watchTelemetryStream();
}
