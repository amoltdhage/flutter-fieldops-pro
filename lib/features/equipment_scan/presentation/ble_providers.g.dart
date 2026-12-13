// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ble_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(nearbyBeacons)
final nearbyBeaconsProvider = NearbyBeaconsProvider._();

final class NearbyBeaconsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<BleBeaconReading>>,
          List<BleBeaconReading>,
          Stream<List<BleBeaconReading>>
        >
    with
        $FutureModifier<List<BleBeaconReading>>,
        $StreamProvider<List<BleBeaconReading>> {
  NearbyBeaconsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nearbyBeaconsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nearbyBeaconsHash();

  @$internal
  @override
  $StreamProviderElement<List<BleBeaconReading>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<BleBeaconReading>> create(Ref ref) {
    return nearbyBeacons(ref);
  }
}

String _$nearbyBeaconsHash() => r'bcb27b889449ef727166437c61d7105eec7aee6d';

@ProviderFor(closestBeacon)
final closestBeaconProvider = ClosestBeaconProvider._();

final class ClosestBeaconProvider
    extends
        $FunctionalProvider<
          BleBeaconReading?,
          BleBeaconReading?,
          BleBeaconReading?
        >
    with $Provider<BleBeaconReading?> {
  ClosestBeaconProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'closestBeaconProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$closestBeaconHash();

  @$internal
  @override
  $ProviderElement<BleBeaconReading?> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BleBeaconReading? create(Ref ref) {
    return closestBeacon(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BleBeaconReading? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BleBeaconReading?>(value),
    );
  }
}

String _$closestBeaconHash() => r'3e9ec813d584d86d11bb894b4483983b9bc4ac4b';

@ProviderFor(equipmentAssets)
final equipmentAssetsProvider = EquipmentAssetsProvider._();

final class EquipmentAssetsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<EquipmentAssetEntity>>,
          List<EquipmentAssetEntity>,
          Stream<List<EquipmentAssetEntity>>
        >
    with
        $FutureModifier<List<EquipmentAssetEntity>>,
        $StreamProvider<List<EquipmentAssetEntity>> {
  EquipmentAssetsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'equipmentAssetsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$equipmentAssetsHash();

  @$internal
  @override
  $StreamProviderElement<List<EquipmentAssetEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<EquipmentAssetEntity>> create(Ref ref) {
    return equipmentAssets(ref);
  }
}

String _$equipmentAssetsHash() => r'f30b09d51b11f4b900f0ec59e839eab6117dab79';

@ProviderFor(liveTelemetryCoordinate)
final liveTelemetryCoordinateProvider = LiveTelemetryCoordinateProvider._();

final class LiveTelemetryCoordinateProvider
    extends
        $FunctionalProvider<
          AsyncValue<GeoCoordinate>,
          GeoCoordinate,
          Stream<GeoCoordinate>
        >
    with $FutureModifier<GeoCoordinate>, $StreamProvider<GeoCoordinate> {
  LiveTelemetryCoordinateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'liveTelemetryCoordinateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$liveTelemetryCoordinateHash();

  @$internal
  @override
  $StreamProviderElement<GeoCoordinate> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<GeoCoordinate> create(Ref ref) {
    return liveTelemetryCoordinate(ref);
  }
}

String _$liveTelemetryCoordinateHash() =>
    r'ed1b02774360101e14dedfc505a255126bba34ab';
