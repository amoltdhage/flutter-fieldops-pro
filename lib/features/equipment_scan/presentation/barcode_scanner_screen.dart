import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../app/router.dart';
import '../../../app/theme/fieldops_colors.dart';
import '../../../app/theme/fieldops_typography.dart';
import '../../../core/database/database_mappers.dart';
import '../../../core/providers/core_providers.dart';
import '../../work_orders/domain/work_order_models.dart';

/// Camera QR/Barcode scanner with offline SQLite asset verification and
/// non-camera desktop/test fallback triggers.
class BarcodeScannerScreen extends ConsumerStatefulWidget {
  const BarcodeScannerScreen({super.key});

  @override
  ConsumerState<BarcodeScannerScreen> createState() =>
      _BarcodeScannerScreenState();
}

class _BarcodeScannerScreenState extends ConsumerState<BarcodeScannerScreen> {
  final _manualController = TextEditingController(text: 'EQ-TURBINE-04');
  EquipmentAssetEntity? _matchedAsset;
  String? _lastScannedRaw;
  String? _statusMessage;

  bool get _supportsLiveCamera =>
      !kIsWeb && (Platform.isIOS || Platform.isAndroid);

  @override
  void dispose() {
    _manualController.dispose();
    super.dispose();
  }

  Future<void> _handleScan(String rawCode) async {
    if (rawCode.trim().isEmpty) return;
    final parsed = ref.read(scannerServiceProvider).parseRawBarcode(rawCode);
    final db = ref.read(appDatabaseProvider);
    final asset = await db.workOrderDao.findEquipmentByCode(
      parsed.normalizedCode,
    );

    if (asset != null) {
      await db.workOrderDao.verifyEquipmentAsset(asset.id);
      await ref.read(hapticServiceProvider).scanVerified();
    } else {
      await ref.read(hapticServiceProvider).warningPulse();
    }

    if (!mounted) return;
    setState(() {
      _lastScannedRaw = rawCode;
      _matchedAsset = asset?.toEntity();
      _statusMessage = asset != null
          ? 'Verified asset: ${asset.assetName} (${asset.beaconUuid})'
          : 'No matching asset in offline SQLite index for "${parsed.normalizedCode}".';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FieldOpsColors.canvasVoid,
      appBar: AppBar(title: const Text('Equipment QR / Barcode Scanner')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: FieldOpsColors.surfaceBase,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: FieldOpsColors.surfaceBorder),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (_supportsLiveCamera)
                      MobileScanner(
                        onDetect: (capture) {
                          final code = capture.barcodes.firstOrNull?.rawValue;
                          if (code != null && code != _lastScannedRaw) {
                            _handleScan(code);
                          }
                        },
                      )
                    else
                      const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.qr_code_2,
                              size: 88,
                              color: FieldOpsColors.industrialAmber,
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Hardware Camera Standby',
                              style: FieldOpsTypography.headline,
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Use simulated optical scan or enter asset tag below.',
                              style: FieldOpsTypography.caption,
                            ),
                          ],
                        ),
                      ),
                    Center(
                      child: Container(
                        width: 220,
                        height: 220,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _matchedAsset != null
                                ? FieldOpsColors.tacticalTeal
                                : FieldOpsColors.industrialAmber,
                            width: 2.5,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (_statusMessage != null)
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: FieldOpsColors.surfaceBase,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _matchedAsset != null
                        ? FieldOpsColors.tacticalTeal
                        : FieldOpsColors.criticalCrimson,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _matchedAsset != null
                          ? Icons.verified
                          : Icons.error_outline,
                      color: _matchedAsset != null
                          ? FieldOpsColors.tacticalTeal
                          : FieldOpsColors.criticalCrimson,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _statusMessage!,
                        style: FieldOpsTypography.body.copyWith(fontSize: 13),
                      ),
                    ),
                    if (_matchedAsset != null)
                      TextButton(
                        onPressed: () => context.push(
                          AppRoutes.workOrderDetail('WO-9821-BC'),
                        ),
                        child: const Text('Open WO'),
                      ),
                  ],
                ),
              ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _manualController,
                    decoration: const InputDecoration(
                      labelText: 'Asset Barcode / QR Tag',
                      hintText: 'EQ-TURBINE-04',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () => _handleScan(_manualController.text),
                  icon: const Icon(Icons.qr_code_scanner),
                  label: const Text('Verify Tag'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
