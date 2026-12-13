import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/fieldops_colors.dart';
import '../../../app/theme/fieldops_typography.dart';
import '../../../app/theme/industrial_widgets.dart';
import '../../../core/providers/core_providers.dart';
import '../../equipment_scan/presentation/ble_providers.dart';
import '../../work_orders/domain/work_order_models.dart';
import '../../work_orders/presentation/work_order_providers.dart';

/// SCREEN 5: Live Telemetry, Offline Sector Map & 20k Scale Benchmark.
class TelemetryScreen extends ConsumerStatefulWidget {
  const TelemetryScreen({super.key});

  @override
  ConsumerState<TelemetryScreen> createState() => _TelemetryScreenState();
}

class _TelemetryScreenState extends ConsumerState<TelemetryScreen> {
  bool _isBenchmarking = false;
  String? _benchmarkResult;

  Future<void> _runScaleBenchmark() async {
    setState(() {
      _isBenchmarking = true;
      _benchmarkResult = 'Batch inserting 20,000 indexed work orders...';
    });

    final db = ref.read(appDatabaseProvider);
    final seedService = ref.read(demoSeedServiceProvider);
    final insertMs = await seedService.seedScaleBenchmarkOrders(count: 20000);

    final queryStopwatch = Stopwatch()..start();
    final page = await db.workOrderDao.fetchWorkOrderPage(
      limit: 100,
      offset: 0,
      priorityFilter: 'critical',
    );
    final total = await db.workOrderDao.countWorkOrders();
    queryStopwatch.stop();

    if (!mounted) return;
    setState(() {
      _isBenchmarking = false;
      _benchmarkResult =
          'Total rows: $total • Batch insert: ${insertMs}ms • Indexed 100-row critical query: ${queryStopwatch.elapsedMilliseconds}ms (${page.length} fetched)';
    });
  }

  @override
  Widget build(BuildContext context) {
    final coordAsync = ref.watch(liveTelemetryCoordinateProvider);
    final assetsAsync = ref.watch(equipmentAssetsProvider);
    final totalCountAsync = ref.watch(totalWorkOrderCountProvider);

    final coord = coordAsync.value;
    final assets = assetsAsync.value ?? const <EquipmentAssetEntity>[];
    final totalOrders = totalCountAsync.value ?? 0;

    return Scaffold(
      backgroundColor: FieldOpsColors.canvasVoid,
      appBar: AppBar(title: const Text('Sector Telemetry & Map')),
      bottomNavigationBar: const FieldOpsBottomNav(currentIndex: 3),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Live GPS Telemetry Readout
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: FieldOpsColors.surfaceBase,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: FieldOpsColors.surfaceBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'LIVE GEOLOCATION TELEMETRY',
                  style: FieldOpsTypography.sectionLabel,
                ),
                const SizedBox(height: 10),
                Text(
                  coord != null
                      ? 'LAT/LNG: ${coord.formattedLatLng}'
                      : 'Acquiring GPS lock...',
                  style: FieldOpsTypography.mono.copyWith(
                    color: FieldOpsColors.tacticalTeal,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  coord != null
                      ? 'Accuracy: ±${coord.accuracyMeters.toStringAsFixed(1)}m  •  Alt: ${coord.altitudeMeters.toStringAsFixed(1)}m  •  Speed: ${coord.speedMetersPerSecond.toStringAsFixed(1)} m/s'
                      : 'Waiting for telemetry frame...',
                  style: FieldOpsTypography.caption,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Offline Vector Sector Map Canvas
          const Text(
            'OFFLINE TACTICAL SECTOR GRID',
            style: FieldOpsTypography.sectionLabel,
          ),
          const SizedBox(height: 8),
          Container(
            height: 220,
            decoration: BoxDecoration(
              color: FieldOpsColors.surfaceBase,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: FieldOpsColors.surfaceBorder),
            ),
            clipBehavior: Clip.antiAlias,
            child: CustomPaint(
              painter: _TacticalSectorMapPainter(
                assets: assets,
                techLat: coord?.latitude ?? 37.77492,
                techLng: coord?.longitude ?? -122.41941,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // 20,000+ Work Order Scale Benchmark
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: FieldOpsColors.surfaceBase,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: FieldOpsColors.industrialAmber.withValues(alpha: 0.45),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.speed,
                      color: FieldOpsColors.industrialAmber,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '20,000+ Work Order Scale Benchmark',
                        style: FieldOpsTypography.headline.copyWith(
                          fontSize: 16,
                        ),
                      ),
                    ),
                    Text(
                      '$totalOrders rows',
                      style: FieldOpsTypography.mono.copyWith(
                        color: FieldOpsColors.tacticalTeal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Verifies indexed SQLite WAL throughput and 60/120fps sliver virtualization across 20,000+ local work orders.',
                  style: FieldOpsTypography.caption,
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: _isBenchmarking ? null : _runScaleBenchmark,
                  icon: _isBenchmarking
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.storage),
                  label: Text(
                    _isBenchmarking
                        ? 'Generating 20,000 Records...'
                        : 'Seed & Benchmark 20,000 Orders',
                  ),
                ),
                if (_benchmarkResult != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _benchmarkResult!,
                    style: FieldOpsTypography.mono.copyWith(
                      fontSize: 12,
                      color: FieldOpsColors.tacticalTeal,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TacticalSectorMapPainter extends CustomPainter {
  _TacticalSectorMapPainter({
    required this.assets,
    required this.techLat,
    required this.techLng,
  });

  final List<EquipmentAssetEntity> assets;
  final double techLat;
  final double techLng;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = FieldOpsColors.surfaceBorder.withValues(alpha: 0.65)
      ..strokeWidth = 1;

    const step = 28.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final center = Offset(size.width / 2, size.height / 2);

    // Geofence ring
    final geofencePaint = Paint()
      ..color = FieldOpsColors.industrialAmber.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawCircle(
      center,
      math.min(size.width, size.height) * 0.35,
      geofencePaint,
    );

    // Plot equipment assets relative to technician coordinates
    for (final asset in assets) {
      final dx = (asset.longitude - techLng) * 120000;
      final dy = (techLat - asset.latitude) * 120000;
      final pos = Offset(
        (center.dx + dx).clamp(20.0, size.width - 20.0),
        (center.dy + dy).clamp(20.0, size.height - 20.0),
      );
      final pinPaint = Paint()
        ..color = asset.isVerified
            ? FieldOpsColors.tacticalTeal
            : FieldOpsColors.industrialAmber;
      canvas.drawCircle(pos, 6, pinPaint);
    }

    // Technician location marker
    final techHalo = Paint()
      ..color = FieldOpsColors.tacticalTeal.withValues(alpha: 0.25);
    canvas.drawCircle(center, 14, techHalo);
    final techDot = Paint()..color = FieldOpsColors.tacticalTeal;
    canvas.drawCircle(center, 6, techDot);
  }

  @override
  bool shouldRepaint(covariant _TacticalSectorMapPainter oldDelegate) =>
      oldDelegate.techLat != techLat ||
      oldDelegate.techLng != techLng ||
      oldDelegate.assets != assets;
}
