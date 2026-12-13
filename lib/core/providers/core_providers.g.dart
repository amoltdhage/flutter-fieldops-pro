// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'core_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Tracks simulated/live network reachability across the app.

@ProviderFor(NetworkOnline)
final networkOnlineProvider = NetworkOnlineProvider._();

/// Tracks simulated/live network reachability across the app.
final class NetworkOnlineProvider
    extends $NotifierProvider<NetworkOnline, bool> {
  /// Tracks simulated/live network reachability across the app.
  NetworkOnlineProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'networkOnlineProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$networkOnlineHash();

  @$internal
  @override
  NetworkOnline create() => NetworkOnline();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$networkOnlineHash() => r'011c4ebb26dced59fbb4c0a6e9c3a3549dbb2983';

/// Tracks simulated/live network reachability across the app.

abstract class _$NetworkOnline extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'59cce38d45eeaba199eddd097d8e149d66f9f3e1';

@ProviderFor(apiClient)
final apiClientProvider = ApiClientProvider._();

final class ApiClientProvider
    extends
        $FunctionalProvider<
          SyncRemoteTransport,
          SyncRemoteTransport,
          SyncRemoteTransport
        >
    with $Provider<SyncRemoteTransport> {
  ApiClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiClientHash();

  @$internal
  @override
  $ProviderElement<SyncRemoteTransport> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SyncRemoteTransport create(Ref ref) {
    return apiClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncRemoteTransport value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncRemoteTransport>(value),
    );
  }
}

String _$apiClientHash() => r'8831b2a8447426b0c0997786888657606d7b8745';

@ProviderFor(conflictResolver)
final conflictResolverProvider = ConflictResolverProvider._();

final class ConflictResolverProvider
    extends
        $FunctionalProvider<
          ConflictResolver,
          ConflictResolver,
          ConflictResolver
        >
    with $Provider<ConflictResolver> {
  ConflictResolverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'conflictResolverProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$conflictResolverHash();

  @$internal
  @override
  $ProviderElement<ConflictResolver> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ConflictResolver create(Ref ref) {
    return conflictResolver(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConflictResolver value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConflictResolver>(value),
    );
  }
}

String _$conflictResolverHash() => r'81e6fb8d1c05c51144136e02d1b9d9a8c93c41ee';

@ProviderFor(bleService)
final bleServiceProvider = BleServiceProvider._();

final class BleServiceProvider
    extends $FunctionalProvider<BleService, BleService, BleService>
    with $Provider<BleService> {
  BleServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bleServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bleServiceHash();

  @$internal
  @override
  $ProviderElement<BleService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  BleService create(Ref ref) {
    return bleService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BleService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BleService>(value),
    );
  }
}

String _$bleServiceHash() => r'33c9ab6ab3110ff9d88fbafaa8fa493ac976772b';

@ProviderFor(locationService)
final locationServiceProvider = LocationServiceProvider._();

final class LocationServiceProvider
    extends
        $FunctionalProvider<LocationService, LocationService, LocationService>
    with $Provider<LocationService> {
  LocationServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'locationServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$locationServiceHash();

  @$internal
  @override
  $ProviderElement<LocationService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LocationService create(Ref ref) {
    return locationService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocationService>(value),
    );
  }
}

String _$locationServiceHash() => r'11524360bc3a0e48b673e35646fa34e0e5e6eec2';

@ProviderFor(scannerService)
final scannerServiceProvider = ScannerServiceProvider._();

final class ScannerServiceProvider
    extends $FunctionalProvider<ScannerService, ScannerService, ScannerService>
    with $Provider<ScannerService> {
  ScannerServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scannerServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scannerServiceHash();

  @$internal
  @override
  $ProviderElement<ScannerService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ScannerService create(Ref ref) {
    return scannerService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ScannerService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ScannerService>(value),
    );
  }
}

String _$scannerServiceHash() => r'833addf1af96578e9d9afc69c61342ed547da8f6';

@ProviderFor(hapticService)
final hapticServiceProvider = HapticServiceProvider._();

final class HapticServiceProvider
    extends $FunctionalProvider<HapticService, HapticService, HapticService>
    with $Provider<HapticService> {
  HapticServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hapticServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hapticServiceHash();

  @$internal
  @override
  $ProviderElement<HapticService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HapticService create(Ref ref) {
    return hapticService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HapticService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HapticService>(value),
    );
  }
}

String _$hapticServiceHash() => r'f390e3b730fdbd008fa866b0d79e51d52cb9f886';

@ProviderFor(demoSeedService)
final demoSeedServiceProvider = DemoSeedServiceProvider._();

final class DemoSeedServiceProvider
    extends
        $FunctionalProvider<DemoSeedService, DemoSeedService, DemoSeedService>
    with $Provider<DemoSeedService> {
  DemoSeedServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'demoSeedServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$demoSeedServiceHash();

  @$internal
  @override
  $ProviderElement<DemoSeedService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DemoSeedService create(Ref ref) {
    return demoSeedService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DemoSeedService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DemoSeedService>(value),
    );
  }
}

String _$demoSeedServiceHash() => r'4caadc272f10ee4f51c0d4b1eceb587f5e6894c4';
