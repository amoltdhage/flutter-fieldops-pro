import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../app/router.dart';
import '../../../app/theme/fieldops_colors.dart';
import '../../../app/theme/fieldops_typography.dart';
import '../../../app/theme/industrial_widgets.dart';
import '../../../core/providers/core_providers.dart';
import '../../auth/presentation/auth_provider.dart';
import '../../equipment_scan/presentation/ble_providers.dart';
import '../../offline_sync/domain/sync_models.dart';
import '../../offline_sync/presentation/sync_provider.dart';
import '../domain/work_order_models.dart';
import 'work_order_providers.dart';

/// SCREEN 1: Command Center (Work Order Dispatch Dashboard).
class CommandCenterScreen extends ConsumerStatefulWidget {
  const CommandCenterScreen({super.key});

  @override
  ConsumerState<CommandCenterScreen> createState() =>
      _CommandCenterScreenState();
}

class _CommandCenterScreenState extends ConsumerState<CommandCenterScreen> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 240) {
      ref.read(workOrderFilterProvider.notifier).loadMore();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authUser = ref.watch(authControllerProvider);
    final isOnline = ref.watch(networkOnlineProvider);
    final pendingCountAsync = ref.watch(pendingMutationCountProvider);
    final syncState = ref.watch(syncControllerProvider);
    final ordersAsync = ref.watch(workOrderListProvider);
    final totalCountAsync = ref.watch(totalWorkOrderCountProvider);
    final filter = ref.watch(workOrderFilterProvider);
    final closestBeacon = ref.watch(closestBeaconProvider);

    final pendingCount = pendingCountAsync.value ?? 0;
    final totalCount = totalCountAsync.value ?? 0;

    return Scaffold(
      backgroundColor: FieldOpsColors.canvasVoid,
      appBar: AppBar(
        titleSpacing: 12,
        title: Row(
          children: [
            const Icon(
              Icons.bolt,
              color: FieldOpsColors.industrialAmber,
              size: 18,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                'FIELD-OPS PRO',
                style: FieldOpsTypography.headline.copyWith(fontSize: 16),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          ConnectivityStatusPill(
            isOnline: isOnline,
            onTap: () => ref.read(networkOnlineProvider.notifier).toggle(),
          ),
          const SizedBox(width: 4),
          IconButton(
            tooltip: 'Sync Queue Inspector',
            onPressed: () => context.go(AppRoutes.syncInspector),
            icon: const Icon(Icons.settings_outlined),
          ),
          IconButton(
            tooltip: 'Sign Out',
            onPressed: () =>
                ref.read(authControllerProvider.notifier).signOut(),
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      bottomNavigationBar: const FieldOpsBottomNav(currentIndex: 0),
      body: Column(
        children: [
          // Active Sector Header Bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: const BoxDecoration(
              color: FieldOpsColors.surfaceBase,
              border: Border(
                bottom: BorderSide(color: FieldOpsColors.surfaceBorder),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: FieldOpsColors.industrialAmber,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'ACTIVE SECTOR: ${authUser?.activeSector ?? 'Sector 7 - Substation Alpha'}',
                    style: FieldOpsTypography.mono.copyWith(
                      fontSize: 12,
                      color: FieldOpsColors.textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: FieldOpsColors.surfaceElevated,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: FieldOpsColors.surfaceBorder),
                  ),
                  child: Text(
                    '$totalCount INDEXED',
                    style: FieldOpsTypography.caption.copyWith(
                      color: FieldOpsColors.tacticalTeal,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList.list(
                    children: [
                      // Real-Time SQLite Sync Banner
                      _SyncStatusBanner(
                        pendingCount: pendingCount,
                        syncState: syncState,
                        isOnline: isOnline,
                        onSyncNow: () => ref
                            .read(syncControllerProvider.notifier)
                            .processSyncQueue(),
                        onInspect: () => context.go(AppRoutes.syncInspector),
                      ),

                      if (closestBeacon != null &&
                          closestBeacon.isImmediateProximity) ...[
                        const SizedBox(height: 12),
                        _ProximityAlertBanner(
                          assetName: closestBeacon.assetName,
                          distanceMeters: closestBeacon.distanceMeters,
                          beaconUuid: closestBeacon.beaconUuid,
                          onOpenRadar: () => context.go(AppRoutes.radar),
                        ),
                      ],

                      const SizedBox(height: 16),

                      // Search Field
                      TextField(
                        controller: _searchController,
                        onChanged: (value) => ref
                            .read(workOrderFilterProvider.notifier)
                            .setSearchQuery(value),
                        decoration: InputDecoration(
                          hintText: 'Search work orders, IDs, or sectors...',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: filter.searchQuery.isNotEmpty
                              ? IconButton(
                                  onPressed: () {
                                    _searchController.clear();
                                    ref
                                        .read(workOrderFilterProvider.notifier)
                                        .setSearchQuery('');
                                  },
                                  icon: const Icon(Icons.close),
                                )
                              : null,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Priority Filter Pills
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _FilterChipButton(
                              label: 'ALL',
                              selected: filter.priorityFilter == null,
                              onTap: () => ref
                                  .read(workOrderFilterProvider.notifier)
                                  .setPriorityFilter(null),
                            ),
                            const SizedBox(width: 8),
                            for (final p in WorkOrderPriority.values) ...[
                              _FilterChipButton(
                                label: p.label,
                                selected: filter.priorityFilter == p.wireValue,
                                onTap: () => ref
                                    .read(workOrderFilterProvider.notifier)
                                    .setPriorityFilter(p.wireValue),
                              ),
                              const SizedBox(width: 8),
                            ],
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'PRIORITY WORK ORDERS',
                            style: FieldOpsTypography.sectionLabel,
                          ),
                          Text(
                            ordersAsync.maybeWhen(
                              data: (items) => '${items.length} shown',
                              orElse: () => 'Loading...',
                            ),
                            style: FieldOpsTypography.caption,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),

                ordersAsync.when(
                  data: (orders) {
                    if (orders.isEmpty) {
                      return SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              'No work orders match the active filter.',
                              style: FieldOpsTypography.body.copyWith(
                                color: FieldOpsColors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                      );
                    }

                    return SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      sliver: SliverList.builder(
                        itemCount: orders.length,
                        itemBuilder: (context, index) {
                          final order = orders[index];
                          final distanceLabel =
                              (closestBeacon != null &&
                                  order.equipmentId == 'EQ-TURBINE-04')
                              ? '${closestBeacon.distanceMeters.toStringAsFixed(1)}m away'
                              : null;
                          return _WorkOrderCard(
                            order: order,
                            distanceLabel: distanceLabel,
                            onTap: () => context.push(
                              AppRoutes.workOrderDetail(order.id),
                            ),
                          );
                        },
                      ),
                    );
                  },
                  loading: () => const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  ),
                  error: (err, _) => SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'Database error: $err',
                        style: const TextStyle(
                          color: FieldOpsColors.criticalCrimson,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Pinned Quick-Action Dock (always reachable even with 20k orders)
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            decoration: const BoxDecoration(
              color: FieldOpsColors.canvasVoid,
              border: Border(
                top: BorderSide(color: FieldOpsColors.surfaceBorder),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => context.push(AppRoutes.scanner),
                    icon: const Icon(
                      Icons.qr_code_scanner,
                      color: FieldOpsColors.industrialAmber,
                    ),
                    label: const Text('Scan Barcode / QR'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => context.go(AppRoutes.radar),
                    icon: const Icon(Icons.radar),
                    label: const Text('Proximity Radar'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SyncStatusBanner extends StatelessWidget {
  const _SyncStatusBanner({
    required this.pendingCount,
    required this.syncState,
    required this.isOnline,
    required this.onSyncNow,
    required this.onInspect,
  });

  final int pendingCount;
  final SyncDashboardState syncState;
  final bool isOnline;
  final VoidCallback onSyncNow;
  final VoidCallback onInspect;

  @override
  Widget build(BuildContext context) {
    final isSyncing = syncState.phase == SyncPhase.syncing;
    final accent = pendingCount > 0
        ? FieldOpsColors.industrialAmber
        : FieldOpsColors.tacticalTeal;

    return InkWell(
      onTap: onInspect,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: FieldOpsColors.surfaceBase,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: accent.withValues(alpha: 0.45)),
        ),
        child: Row(
          children: [
            Icon(
              pendingCount > 0 ? Icons.cloud_upload_outlined : Icons.cloud_done,
              color: accent,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SYNC STATUS: $pendingCount mutation(s) queued',
                    style: FieldOpsTypography.mono.copyWith(
                      fontSize: 12,
                      color: FieldOpsColors.textPrimary,
                    ),
                  ),
                  if (syncState.lastMessage != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      syncState.lastMessage!,
                      style: FieldOpsTypography.caption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: isSyncing ? null : onSyncNow,
              style: TextButton.styleFrom(
                minimumSize: const Size(48, 48),
                foregroundColor: isOnline
                    ? FieldOpsColors.industrialAmber
                    : FieldOpsColors.textSecondary,
              ),
              child: isSyncing
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Sync Now'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProximityAlertBanner extends StatelessWidget {
  const _ProximityAlertBanner({
    required this.assetName,
    required this.distanceMeters,
    required this.beaconUuid,
    required this.onOpenRadar,
  });

  final String assetName;
  final double distanceMeters;
  final String beaconUuid;
  final VoidCallback onOpenRadar;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onOpenRadar,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: FieldOpsColors.tacticalTeal.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: FieldOpsColors.tacticalTeal.withValues(alpha: 0.5),
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.bluetooth_connected,
              color: FieldOpsColors.tacticalTeal,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'BEACON LOCK: $assetName (${distanceMeters.toStringAsFixed(1)}m)',
                    style: FieldOpsTypography.caption.copyWith(
                      color: FieldOpsColors.tacticalTeal,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '$beaconUuid — Tap to verify safety proximity',
                    style: FieldOpsTypography.caption,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: FieldOpsColors.tacticalTeal),
          ],
        ),
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        constraints: const BoxConstraints(minHeight: 40),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? FieldOpsColors.industrialAmber.withValues(alpha: 0.18)
              : FieldOpsColors.surfaceBase,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected
                ? FieldOpsColors.industrialAmber
                : FieldOpsColors.surfaceBorder,
          ),
        ),
        child: Text(
          label,
          style: FieldOpsTypography.caption.copyWith(
            color: selected
                ? FieldOpsColors.industrialAmber
                : FieldOpsColors.textSecondary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _WorkOrderCard extends StatelessWidget {
  const _WorkOrderCard({
    required this.order,
    required this.onTap,
    this.distanceLabel,
  });

  final WorkOrderEntity order;
  final VoidCallback onTap;
  final String? distanceLabel;

  @override
  Widget build(BuildContext context) {
    final status = WorkOrderStatus.fromWire(order.status);
    final timeFormatted = DateFormat('MMM d, HH:mm')
        .format(order.scheduledDate.toLocal());

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: FieldOpsColors.surfaceBase,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: order.priority == 'critical'
                  ? FieldOpsColors.criticalCrimson.withValues(alpha: 0.55)
                  : FieldOpsColors.surfaceBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  PriorityBadge(priority: order.priority),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      order.id,
                      style: FieldOpsTypography.mono.copyWith(
                        fontSize: 12,
                        color: FieldOpsColors.textSecondary,
                      ),
                    ),
                  ),
                  if (distanceLabel != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: FieldOpsColors.tacticalTeal.withValues(
                          alpha: 0.14,
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        distanceLabel!,
                        style: FieldOpsTypography.caption.copyWith(
                          color: FieldOpsColors.tacticalTeal,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                  else
                    Icon(
                      order.isSynced ? Icons.cloud_done : Icons.schedule,
                      size: 16,
                      color: order.isSynced
                          ? FieldOpsColors.tacticalTeal
                          : FieldOpsColors.industrialAmber,
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                order.title,
                style: FieldOpsTypography.headline.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 6),
              Text(
                '${order.sector}  •  Scheduled: $timeFormatted',
                style: FieldOpsTypography.caption,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    'Status: ${status.label}',
                    style: FieldOpsTypography.body.copyWith(
                      fontSize: 13,
                      color: order.status == 'completed'
                          ? FieldOpsColors.tacticalTeal
                          : FieldOpsColors.industrialAmber,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: FieldOpsColors.textSecondary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
