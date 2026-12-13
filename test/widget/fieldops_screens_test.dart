import 'package:drift/native.dart';
import 'package:fieldops_pro/app/theme/app_theme.dart';
import 'package:fieldops_pro/core/database/app_database.dart';
import 'package:fieldops_pro/core/network/api_client.dart';
import 'package:fieldops_pro/core/providers/core_providers.dart';
import 'package:fieldops_pro/core/services/ble_service.dart';
import 'package:fieldops_pro/core/services/location_service.dart';
import 'package:fieldops_pro/core/utils/demo_seed_service.dart';
import 'package:fieldops_pro/features/equipment_scan/presentation/ble_scanner_view.dart';
import 'package:fieldops_pro/features/offline_sync/presentation/sync_inspector_screen.dart';
import 'package:fieldops_pro/features/work_orders/presentation/command_center_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late ApiClient api;
  late SimulatedBleService ble;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    api = ApiClient(useSimulatedGateway: true);
    ble = SimulatedBleService(tickInterval: const Duration(seconds: 30));
    await DemoSeedService(db: db, transport: api).seedIfEmpty();
  });

  tearDown(() async {
    await ble.dispose();
    await db.close();
  });

  Widget wrapWithApp(Widget child) {
    return ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        apiClientProvider.overrideWithValue(api),
        bleServiceProvider.overrideWithValue(ble),
        locationServiceProvider.overrideWithValue(SimulatedLocationService()),
      ],
      child: MaterialApp(theme: AppTheme.bioIndustrialDark, home: child),
    );
  }

  /// Unmounts the widget tree and flushes Drift's 0ms StreamQueryStore cleanup timer.
  Future<void> unmountAndFlushDrift(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
  }

  testWidgets(
    'CommandCenterScreen renders work orders, sync banner, and beacon alert',
    (tester) async {
      tester.view.physicalSize = const Size(430, 932);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(wrapWithApp(const CommandCenterScreen()));
      await tester.pumpAndSettle();

      expect(find.text('FIELD-OPS PRO'), findsOneWidget);
      expect(
        find.textContaining('SYNC STATUS: 2 mutation(s) queued'),
        findsOneWidget,
      );
      expect(find.text('Turbine Generator #4 Thermal Fault'), findsOneWidget);
      expect(find.text('Scan Barcode / QR'), findsOneWidget);

      await unmountAndFlushDrift(tester);
    },
  );

  testWidgets('BLEScannerView renders nearby beacons and verifies asset', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(wrapWithApp(const BLEScannerView()));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Equipment Proximity Detection'), findsOneWidget);
    expect(find.text('Turbine Generator Unit #4'), findsOneWidget);
    expect(find.text('UUID-9821-BC01'), findsOneWidget);

    await tester.tap(find.text('Verify & Unlock Asset'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Asset Verified & Unlocked'), findsOneWidget);

    await unmountAndFlushDrift(tester);
  });

  testWidgets('SyncInspectorScreen executes manual sync and logs OT conflict', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(wrapWithApp(const SyncInspectorScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Local Sync Queue & Logs'), findsOneWidget);
    expect(find.text('Operational Transform'), findsOneWidget);

    await tester.tap(find.text('Force Manual Sync Test'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Queue clear'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('WO-9821-BC (Operational Transform)'),
      200,
    );
    expect(
      find.textContaining('WO-9821-BC (Operational Transform)'),
      findsOneWidget,
    );

    await unmountAndFlushDrift(tester);
  });
}
