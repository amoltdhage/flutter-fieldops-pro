import 'package:fieldops_pro/core/services/ble_service.dart';
import 'package:fieldops_pro/core/services/scanner_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('BLE & Scanner Services', () {
    test('estimates realistic log-distance meters from RSSI', () {
      final close = BleService.estimateDistanceMeters(-54);
      final mid = BleService.estimateDistanceMeters(-66);
      final far = BleService.estimateDistanceMeters(-86);

      expect(close, closeTo(1.0, 0.05));
      expect(mid, greaterThan(close));
      expect(far, greaterThan(mid));
    });

    test(
      'SimulatedBleService emits Turbine #4 within immediate proximity',
      () async {
        final ble = SimulatedBleService(
          tickInterval: const Duration(milliseconds: 100),
        );
        final firstSnapshot = await ble.scanNearbyBeacons().first;
        expect(firstSnapshot, isNotEmpty);
        expect(firstSnapshot.first.beaconUuid, equals('UUID-9821-BC01'));
        expect(firstSnapshot.first.isImmediateProximity, isTrue);
        await ble.dispose();
      },
    );

    test('ScannerService parses structured pipe QR and raw asset codes', () {
      const scanner = ScannerService();

      final structured = scanner.parseRawBarcode(
        'FIELDOPS|EQ-TURBINE-04|WO-9821-BC',
      );
      expect(structured.normalizedCode, equals('EQ-TURBINE-04'));
      expect(structured.linkedWorkOrderId, equals('WO-9821-BC'));

      final directWo = scanner.parseRawBarcode('WO-9822-TX');
      expect(directWo.normalizedCode, equals('WO-9822-TX'));
      expect(directWo.linkedWorkOrderId, equals('WO-9822-TX'));
    });
  });
}
