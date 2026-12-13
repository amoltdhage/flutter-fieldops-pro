// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_order_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(workOrderRepository)
final workOrderRepositoryProvider = WorkOrderRepositoryProvider._();

final class WorkOrderRepositoryProvider
    extends
        $FunctionalProvider<
          WorkOrderRepository,
          WorkOrderRepository,
          WorkOrderRepository
        >
    with $Provider<WorkOrderRepository> {
  WorkOrderRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workOrderRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workOrderRepositoryHash();

  @$internal
  @override
  $ProviderElement<WorkOrderRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WorkOrderRepository create(Ref ref) {
    return workOrderRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WorkOrderRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WorkOrderRepository>(value),
    );
  }
}

String _$workOrderRepositoryHash() =>
    r'1faf05c700c65f2af5c01302d1632331fff16a2a';

@ProviderFor(WorkOrderFilter)
final workOrderFilterProvider = WorkOrderFilterProvider._();

final class WorkOrderFilterProvider
    extends $NotifierProvider<WorkOrderFilter, WorkOrderFilterState> {
  WorkOrderFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workOrderFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workOrderFilterHash();

  @$internal
  @override
  WorkOrderFilter create() => WorkOrderFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WorkOrderFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WorkOrderFilterState>(value),
    );
  }
}

String _$workOrderFilterHash() => r'702d9b3f6e108ff412758329058b47bbc2ed4282';

abstract class _$WorkOrderFilter extends $Notifier<WorkOrderFilterState> {
  WorkOrderFilterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<WorkOrderFilterState, WorkOrderFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WorkOrderFilterState, WorkOrderFilterState>,
              WorkOrderFilterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(workOrderList)
final workOrderListProvider = WorkOrderListProvider._();

final class WorkOrderListProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<WorkOrderEntity>>,
          List<WorkOrderEntity>,
          Stream<List<WorkOrderEntity>>
        >
    with
        $FutureModifier<List<WorkOrderEntity>>,
        $StreamProvider<List<WorkOrderEntity>> {
  WorkOrderListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'workOrderListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$workOrderListHash();

  @$internal
  @override
  $StreamProviderElement<List<WorkOrderEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<WorkOrderEntity>> create(Ref ref) {
    return workOrderList(ref);
  }
}

String _$workOrderListHash() => r'19f2d44c981afdd8793cc8e3bedbb93f1df6cae7';

@ProviderFor(totalWorkOrderCount)
final totalWorkOrderCountProvider = TotalWorkOrderCountProvider._();

final class TotalWorkOrderCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  TotalWorkOrderCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'totalWorkOrderCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$totalWorkOrderCountHash();

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    return totalWorkOrderCount(ref);
  }
}

String _$totalWorkOrderCountHash() =>
    r'016a2f7fb630bd340b516a47e96689abb7eaf26f';

@ProviderFor(workOrderDetail)
final workOrderDetailProvider = WorkOrderDetailFamily._();

final class WorkOrderDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<WorkOrderEntity?>,
          WorkOrderEntity?,
          Stream<WorkOrderEntity?>
        >
    with $FutureModifier<WorkOrderEntity?>, $StreamProvider<WorkOrderEntity?> {
  WorkOrderDetailProvider._({
    required WorkOrderDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'workOrderDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workOrderDetailHash();

  @override
  String toString() {
    return r'workOrderDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<WorkOrderEntity?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<WorkOrderEntity?> create(Ref ref) {
    final argument = this.argument as String;
    return workOrderDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkOrderDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workOrderDetailHash() => r'81382c390c49f085331d94936690fde463b92867';

final class WorkOrderDetailFamily extends $Family
    with $FunctionalFamilyOverride<Stream<WorkOrderEntity?>, String> {
  WorkOrderDetailFamily._()
    : super(
        retry: null,
        name: r'workOrderDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WorkOrderDetailProvider call(String workOrderId) =>
      WorkOrderDetailProvider._(argument: workOrderId, from: this);

  @override
  String toString() => r'workOrderDetailProvider';
}

@ProviderFor(workOrderChecklist)
final workOrderChecklistProvider = WorkOrderChecklistFamily._();

final class WorkOrderChecklistProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<WorkOrderTaskEntity>>,
          List<WorkOrderTaskEntity>,
          Stream<List<WorkOrderTaskEntity>>
        >
    with
        $FutureModifier<List<WorkOrderTaskEntity>>,
        $StreamProvider<List<WorkOrderTaskEntity>> {
  WorkOrderChecklistProvider._({
    required WorkOrderChecklistFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'workOrderChecklistProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workOrderChecklistHash();

  @override
  String toString() {
    return r'workOrderChecklistProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<WorkOrderTaskEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<WorkOrderTaskEntity>> create(Ref ref) {
    final argument = this.argument as String;
    return workOrderChecklist(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkOrderChecklistProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workOrderChecklistHash() =>
    r'c83e187c06482178c09efef4aea300f661c620d1';

final class WorkOrderChecklistFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<WorkOrderTaskEntity>>, String> {
  WorkOrderChecklistFamily._()
    : super(
        retry: null,
        name: r'workOrderChecklistProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WorkOrderChecklistProvider call(String workOrderId) =>
      WorkOrderChecklistProvider._(argument: workOrderId, from: this);

  @override
  String toString() => r'workOrderChecklistProvider';
}

@ProviderFor(workOrderEvidence)
final workOrderEvidenceProvider = WorkOrderEvidenceFamily._();

final class WorkOrderEvidenceProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<EvidenceEntity>>,
          List<EvidenceEntity>,
          Stream<List<EvidenceEntity>>
        >
    with
        $FutureModifier<List<EvidenceEntity>>,
        $StreamProvider<List<EvidenceEntity>> {
  WorkOrderEvidenceProvider._({
    required WorkOrderEvidenceFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'workOrderEvidenceProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$workOrderEvidenceHash();

  @override
  String toString() {
    return r'workOrderEvidenceProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<EvidenceEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<EvidenceEntity>> create(Ref ref) {
    final argument = this.argument as String;
    return workOrderEvidence(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is WorkOrderEvidenceProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$workOrderEvidenceHash() => r'8b3de78006e23a3bb99d50f49502bec83c174846';

final class WorkOrderEvidenceFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<EvidenceEntity>>, String> {
  WorkOrderEvidenceFamily._()
    : super(
        retry: null,
        name: r'workOrderEvidenceProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WorkOrderEvidenceProvider call(String workOrderId) =>
      WorkOrderEvidenceProvider._(argument: workOrderId, from: this);

  @override
  String toString() => r'workOrderEvidenceProvider';
}
