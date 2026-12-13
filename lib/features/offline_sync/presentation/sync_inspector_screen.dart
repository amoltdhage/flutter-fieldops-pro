import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/fieldops_colors.dart';
import '../../../app/theme/fieldops_typography.dart';
import '../../../app/theme/industrial_widgets.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/services/conflict_resolver.dart';
import '../domain/sync_models.dart';
import 'sync_provider.dart';

/// SCREEN 4: Offline Mutation & Sync Inspector.
class SyncInspectorScreen extends ConsumerWidget {
  const SyncInspectorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOnline = ref.watch(networkOnlineProvider);
    final syncState = ref.watch(syncControllerProvider);
    final mutationsAsync = ref.watch(pendingMutationsProvider);
    final conflictsAsync = ref.watch(conflictLogsProvider);

    final mutations = mutationsAsync.value ?? const <SyncMutationEntity>[];
    final conflicts = conflictsAsync.value ?? const <ConflictLogEntity>[];

    return Scaffold(
      backgroundColor: FieldOpsColors.canvasVoid,
      appBar: AppBar(
        title: const Text('Local Sync Queue & Logs'),
        actions: [
          TextButton(
            onPressed: mutations.isEmpty
                ? null
                : () => ref.read(syncControllerProvider.notifier).purgeQueue(),
            child: const Text(
              'Purge',
              style: TextStyle(color: FieldOpsColors.criticalCrimson),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const FieldOpsBottomNav(currentIndex: 2),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Connection State Toggle Banner
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: FieldOpsColors.surfaceBase,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isOnline
                    ? FieldOpsColors.tacticalTeal.withValues(alpha: 0.5)
                    : FieldOpsColors.criticalCrimson.withValues(alpha: 0.55),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isOnline ? Icons.wifi : Icons.wifi_off,
                  color: isOnline
                      ? FieldOpsColors.tacticalTeal
                      : FieldOpsColors.criticalCrimson,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isOnline
                            ? 'Connection State: Online (Edge Gateway Ready)'
                            : 'Connection State: Offline (Cached Mode Active)',
                        style: FieldOpsTypography.body.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        'Queued Mutations: ${mutations.length} pending local writes',
                        style: FieldOpsTypography.caption,
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: isOnline,
                  activeThumbColor: FieldOpsColors.tacticalTeal,
                  onChanged: (value) =>
                      ref.read(networkOnlineProvider.notifier).setOnline(value),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Conflict Resolution Strategy Selector
          const Text(
            'CONFLICT RESOLUTION STRATEGY',
            style: FieldOpsTypography.sectionLabel,
          ),
          const SizedBox(height: 8),
          Material(
            color: FieldOpsColors.surfaceBase,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: FieldOpsColors.surfaceBorder),
            ),
            clipBehavior: Clip.antiAlias,
            child: RadioGroup<ConflictStrategy>(
              groupValue: syncState.strategy,
              onChanged: (value) {
                if (value != null) {
                  ref.read(syncControllerProvider.notifier).setStrategy(value);
                }
              },
              child: Column(
                children: [
                  for (final strategy in ConflictStrategy.values)
                    RadioListTile<ConflictStrategy>(
                      value: strategy,
                      activeColor: FieldOpsColors.industrialAmber,
                      title: Text(strategy.label),
                      subtitle: Text(
                        strategy == ConflictStrategy.operationalTransform
                            ? '3-way field & checklist set-union merge preserving concurrent edits'
                            : 'Deterministic timestamp override favoring newest write',
                        style: FieldOpsTypography.caption,
                      ),
                    ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          ElevatedButton.icon(
            onPressed: syncState.phase == SyncPhase.syncing
                ? null
                : () => ref
                      .read(syncControllerProvider.notifier)
                      .processSyncQueue(),
            icon: syncState.phase == SyncPhase.syncing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
            label: Text(
              syncState.phase == SyncPhase.syncing
                  ? 'Syncing Queue...'
                  : 'Force Manual Sync Test',
            ),
          ),

          if (syncState.lastMessage != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: FieldOpsColors.surfaceElevated,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: FieldOpsColors.surfaceBorder),
              ),
              child: Text(
                syncState.lastMessage!,
                style: FieldOpsTypography.mono.copyWith(
                  fontSize: 12,
                  color: syncState.phase == SyncPhase.error
                      ? FieldOpsColors.criticalCrimson
                      : FieldOpsColors.tacticalTeal,
                ),
              ),
            ),
          ],

          const SizedBox(height: 20),

          const Text(
            'MUTATION QUEUE LOG (FIFO DRIFT SQLITE)',
            style: FieldOpsTypography.sectionLabel,
          ),
          const SizedBox(height: 10),

          if (mutations.isEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: FieldOpsColors.surfaceBase,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: FieldOpsColors.surfaceBorder),
              ),
              child: const Text(
                'Queue clear — zero pending offline mutations.',
                style: FieldOpsTypography.caption,
              ),
            )
          else
            for (final mutation in mutations) _MutationCard(mutation: mutation),

          const SizedBox(height: 20),

          const Text(
            'CONFLICT VISUALIZER & OT AUDIT LOG',
            style: FieldOpsTypography.sectionLabel,
          ),
          const SizedBox(height: 10),

          if (conflicts.isEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: FieldOpsColors.surfaceBase,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: FieldOpsColors.surfaceBorder),
              ),
              child: const Text(
                'Run "Force Manual Sync Test" while Online to observe Operational Transform conflict resolution on diverged records.',
                style: FieldOpsTypography.caption,
              ),
            )
          else
            for (final log in conflicts) _ConflictLogCard(log: log),
        ],
      ),
    );
  }
}

class _MutationCard extends StatelessWidget {
  const _MutationCard({required this.mutation});

  final SyncMutationEntity mutation;

  @override
  Widget build(BuildContext context) {
    final elapsed = DateTime.now().toUtc().difference(mutation.createdAt);
    final elapsedLabel = elapsed.inMinutes < 1
        ? 'just now'
        : '${elapsed.inMinutes}m ago';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: FieldOpsColors.surfaceBase,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: FieldOpsColors.surfaceBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: FieldOpsColors.industrialAmber.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  mutation.mutationType,
                  style: FieldOpsTypography.caption.copyWith(
                    color: FieldOpsColors.industrialAmber,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Entity: ${mutation.entityId}',
                  style: FieldOpsTypography.mono.copyWith(fontSize: 12),
                ),
              ),
              Text(
                'v${mutation.baseVersion}',
                style: FieldOpsTypography.caption,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            mutation.payloadJson,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: FieldOpsTypography.mono.copyWith(
              fontSize: 11,
              color: FieldOpsColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Created: $elapsedLabel  •  Retry count: ${mutation.retryCount}  •  Hash: ${mutation.checksum}',
            style: FieldOpsTypography.caption,
          ),
        ],
      ),
    );
  }
}

class _ConflictLogCard extends StatelessWidget {
  const _ConflictLogCard({required this.log});

  final ConflictLogEntity log;

  @override
  Widget build(BuildContext context) {
    List<dynamic> diverged = const [];
    try {
      diverged = jsonDecode(log.divergedFieldsJson) as List<dynamic>;
    } catch (_) {}

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: FieldOpsColors.surfaceBase,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: FieldOpsColors.tacticalTeal.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.merge_type,
                color: FieldOpsColors.tacticalTeal,
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${log.entityId} (${ConflictStrategy.fromWire(log.strategy).label})',
                  style: FieldOpsTypography.mono.copyWith(fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Diverged fields: ${diverged.join(', ')}',
            style: FieldOpsTypography.caption.copyWith(
              color: FieldOpsColors.industrialAmber,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Resolved: ${log.resolvedPayloadJson}',
            style: FieldOpsTypography.mono.copyWith(
              fontSize: 11,
              color: FieldOpsColors.tacticalTeal,
            ),
          ),
        ],
      ),
    );
  }
}
