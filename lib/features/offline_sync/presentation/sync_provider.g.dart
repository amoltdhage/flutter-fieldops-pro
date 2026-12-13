// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(pendingMutations)
final pendingMutationsProvider = PendingMutationsProvider._();

final class PendingMutationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SyncMutationEntity>>,
          List<SyncMutationEntity>,
          Stream<List<SyncMutationEntity>>
        >
    with
        $FutureModifier<List<SyncMutationEntity>>,
        $StreamProvider<List<SyncMutationEntity>> {
  PendingMutationsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingMutationsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingMutationsHash();

  @$internal
  @override
  $StreamProviderElement<List<SyncMutationEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<SyncMutationEntity>> create(Ref ref) {
    return pendingMutations(ref);
  }
}

String _$pendingMutationsHash() => r'1cc1e8191673aae069fcafe6bedb68ccdde00ad2';

@ProviderFor(pendingMutationCount)
final pendingMutationCountProvider = PendingMutationCountProvider._();

final class PendingMutationCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  PendingMutationCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingMutationCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingMutationCountHash();

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    return pendingMutationCount(ref);
  }
}

String _$pendingMutationCountHash() =>
    r'b9b4b22b6c8538e69f2a2debc58f176d34ae4dbf';

@ProviderFor(conflictLogs)
final conflictLogsProvider = ConflictLogsProvider._();

final class ConflictLogsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ConflictLogEntity>>,
          List<ConflictLogEntity>,
          Stream<List<ConflictLogEntity>>
        >
    with
        $FutureModifier<List<ConflictLogEntity>>,
        $StreamProvider<List<ConflictLogEntity>> {
  ConflictLogsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'conflictLogsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$conflictLogsHash();

  @$internal
  @override
  $StreamProviderElement<List<ConflictLogEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<ConflictLogEntity>> create(Ref ref) {
    return conflictLogs(ref);
  }
}

String _$conflictLogsHash() => r'3e8569cd5a72585cd158d3ad601a4e15133b4096';

@ProviderFor(SyncController)
final syncControllerProvider = SyncControllerProvider._();

final class SyncControllerProvider
    extends $NotifierProvider<SyncController, SyncDashboardState> {
  SyncControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncControllerHash();

  @$internal
  @override
  SyncController create() => SyncController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncDashboardState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncDashboardState>(value),
    );
  }
}

String _$syncControllerHash() => r'07b954e5167199b2b05345f97901c74dca1aec44';

abstract class _$SyncController extends $Notifier<SyncDashboardState> {
  SyncDashboardState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SyncDashboardState, SyncDashboardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SyncDashboardState, SyncDashboardState>,
              SyncDashboardState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
