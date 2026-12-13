import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/fieldops_colors.dart';
import '../../../app/theme/fieldops_typography.dart';
import '../../../app/theme/industrial_widgets.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/services/ble_service.dart';
import 'ble_providers.dart';

/// SCREEN 2: Equipment Proximity & Beacon Radar.
class BLEScannerView extends ConsumerStatefulWidget {
  const BLEScannerView({super.key});

  @override
  ConsumerState<BLEScannerView> createState() => _BLEScannerViewState();
}

class _BLEScannerViewState extends ConsumerState<BLEScannerView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _radarController;
  String? _verifiedBeaconId;

  @override
  void initState() {
    super.initState();
    _radarController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _radarController.dispose();
    super.dispose();
  }

  Future<void> _verifyAndUnlock(BleBeaconReading target) async {
    await ref.read(hapticServiceProvider).scanVerified();
    final db = ref.read(appDatabaseProvider);
    final asset = await db.workOrderDao.findEquipmentByCode(target.beaconUuid);
    if (asset != null) {
      await db.workOrderDao.verifyEquipmentAsset(asset.id);
    }
    if (mounted) {
      setState(() => _verifiedBeaconId = target.beaconUuid);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Verified & unlocked ${target.assetName} (${target.distanceMeters.toStringAsFixed(1)}m)',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final beaconsAsync = ref.watch(nearbyBeaconsProvider);
    final beacons = beaconsAsync.value ?? const <BleBeaconReading>[];
    final target = beacons.isNotEmpty ? beacons.first : null;

    return Scaffold(
      backgroundColor: FieldOpsColors.canvasVoid,
      appBar: AppBar(
        title: const Text('Equipment Proximity Detection'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: FieldOpsColors.tacticalTeal.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: FieldOpsColors.tacticalTeal.withValues(alpha: 0.45),
                  ),
                ),
                child: Text(
                  'SCAN MODE',
                  style: FieldOpsTypography.caption.copyWith(
                    color: FieldOpsColors.tacticalTeal,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const FieldOpsBottomNav(currentIndex: 1),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            StatusRadarHeader(
              targetName: target?.assetName,
              rssi: target?.rssi,
              distanceMeters: target?.distanceMeters,
              isVerified:
                  target != null && _verifiedBeaconId == target.beaconUuid,
            ),
            const SizedBox(height: 16),

            // Animated OLED Concentric Radar Canvas
            Container(
              height: 190,
              decoration: BoxDecoration(
                color: FieldOpsColors.surfaceBase,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: FieldOpsColors.surfaceBorder),
              ),
              child: AnimatedBuilder(
                animation: _radarController,
                builder: (context, _) {
                  return CustomPaint(
                    painter: _OledRadarPainter(
                      progress: _radarController.value,
                      beacons: beacons,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            target != null
                                ? '(( Target: ${target.beaconUuid} ))'
                                : 'Scanning BLE 5.0 Channels...',
                            style: FieldOpsTypography.mono.copyWith(
                              color: FieldOpsColors.tacticalTeal,
                              fontSize: 12,
                            ),
                          ),
                          if (target != null)
                            Text(
                              'RSSI: ${target.rssi} dBm | Dist: ${target.distanceMeters.toStringAsFixed(1)}m',
                              style: FieldOpsTypography.caption,
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),
            const Text(
              'DETECTED BEACONS NEARBY',
              style: FieldOpsTypography.sectionLabel,
            ),
            const SizedBox(height: 10),

            Expanded(
              child: beacons.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      itemCount: beacons.length,
                      itemBuilder: (context, index) {
                        final beacon = beacons[index];
                        return EquipmentBeaconCard(
                          assetName: beacon.assetName,
                          beaconId: beacon.beaconUuid,
                          rssi: beacon.rssi,
                          distanceMeters: beacon.distanceMeters,
                          isVerified: _verifiedBeaconId == beacon.beaconUuid,
                          onTap: () => unawaited(
                            ref
                                .read(hapticServiceProvider)
                                .proximityBeat(beacon.distanceMeters),
                          ),
                        );
                      },
                    ),
            ),

            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: target == null ? null : () => _verifyAndUnlock(target),
              icon: const Icon(Icons.verified_outlined),
              label: Text(
                target != null && _verifiedBeaconId == target.beaconUuid
                    ? 'Asset Verified & Unlocked'
                    : 'Verify & Unlock Asset',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EquipmentBeaconCard extends StatelessWidget {
  const EquipmentBeaconCard({
    super.key,
    required this.assetName,
    required this.beaconId,
    required this.rssi,
    required this.distanceMeters,
    this.isVerified = false,
    this.onTap,
  });

  final String assetName;
  final String beaconId;
  final int rssi;
  final double distanceMeters;
  final bool isVerified;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final proximityColor = distanceMeters <= 2.0
        ? FieldOpsColors.tacticalTeal
        : FieldOpsColors.industrialAmber;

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
              color: isVerified
                  ? FieldOpsColors.tacticalTeal
                  : FieldOpsColors.surfaceBorder,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: proximityColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.bluetooth_searching, color: proximityColor),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      assetName,
                      style: FieldOpsTypography.body.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      beaconId,
                      style: FieldOpsTypography.mono.copyWith(
                        color: FieldOpsColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${distanceMeters.toStringAsFixed(1)}m',
                    style: TextStyle(
                      color: proximityColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  Text('$rssi dBm', style: FieldOpsTypography.caption),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StatusRadarHeader extends StatelessWidget {
  const StatusRadarHeader({
    super.key,
    this.targetName,
    this.rssi,
    this.distanceMeters,
    this.isVerified = false,
  });

  final String? targetName;
  final int? rssi;
  final double? distanceMeters;
  final bool isVerified;

  @override
  Widget build(BuildContext context) {
    final accent = isVerified
        ? FieldOpsColors.tacticalTeal
        : FieldOpsColors.industrialAmber;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [accent.withValues(alpha: 0.16), FieldOpsColors.surfaceBase],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withValues(alpha: 0.45)),
      ),
      child: Row(
        children: [
          Icon(
            isVerified ? Icons.verified : Icons.radar,
            color: accent,
            size: 34,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  targetName != null
                      ? 'Target Acquired: $targetName'
                      : 'BLE Proximity Engine Active',
                  style: FieldOpsTypography.headline.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  rssi != null && distanceMeters != null
                      ? 'Auto-verifying safety protocols • ${distanceMeters!.toStringAsFixed(1)}m ($rssi dBm)'
                      : 'Auto-verifying equipment proximity for work safety protocols.',
                  style: FieldOpsTypography.caption,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OledRadarPainter extends CustomPainter {
  _OledRadarPainter({required this.progress, required this.beacons});

  final double progress;
  final List<BleBeaconReading> beacons;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = math.min(size.width, size.height) * 0.44;

    final ringPaint = Paint()
      ..color = FieldOpsColors.surfaceBorder
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (var i = 1; i <= 3; i++) {
      canvas.drawCircle(center, maxRadius * (i / 3), ringPaint);
    }

    // Pulsing RSSI wave
    final pulsePaint = Paint()
      ..color = FieldOpsColors.tacticalTeal.withValues(alpha: 1.0 - progress)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, maxRadius * progress, pulsePaint);

    // Sweeping radar ray
    final angle = progress * math.pi * 2;
    final sweepEnd = Offset(
      center.dx + math.cos(angle) * maxRadius,
      center.dy + math.sin(angle) * maxRadius,
    );
    final sweepPaint = Paint()
      ..color = FieldOpsColors.industrialAmber.withValues(alpha: 0.45)
      ..strokeWidth = 2;
    canvas.drawLine(center, sweepEnd, sweepPaint);

    // Plot beacon blips proportional to distance
    for (var i = 0; i < beacons.length; i++) {
      final b = beacons[i];
      final normalizedDist = (b.distanceMeters / 12.0).clamp(0.15, 0.95);
      final blipAngle = (i * 1.6) + 0.4;
      final blipOffset = Offset(
        center.dx + math.cos(blipAngle) * maxRadius * normalizedDist,
        center.dy + math.sin(blipAngle) * maxRadius * normalizedDist,
      );
      final blipPaint = Paint()
        ..color = b.isImmediateProximity
            ? FieldOpsColors.tacticalTeal
            : FieldOpsColors.industrialAmber;
      canvas.drawCircle(blipOffset, b.isImmediateProximity ? 6 : 4, blipPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _OledRadarPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.beacons != beacons;
}
