import 'package:drift/native.dart';
import 'package:fieldops_pro/app/app.dart';
import 'package:fieldops_pro/core/database/app_database.dart';
import 'package:fieldops_pro/core/network/api_client.dart';
import 'package:fieldops_pro/core/providers/core_providers.dart';
import 'package:fieldops_pro/core/services/ble_service.dart';
import 'package:fieldops_pro/core/services/location_service.dart';
import 'package:fieldops_pro/core/utils/demo_seed_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

Future<void> _pumpUntilFound(
  WidgetTester tester,
  Finder finder, {
  Duration timeout = const Duration(seconds: 5),
}) async {
  final deadline = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(deadline)) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) return;
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('End-to-end offline work order checklist and OT sync flow', (
    tester,
  ) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final api = ApiClient(useSimulatedGateway: true);
    final ble = SimulatedBleService(tickInterval: const Duration(seconds: 30));
    await DemoSeedService(db: db, transport: api).seedIfEmpty();

    addTearDown(() async {
      await ble.dispose();
      await db.close();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          apiClientProvider.overrideWithValue(api),
          bleServiceProvider.overrideWithValue(ble),
          locationServiceProvider.overrideWithValue(SimulatedLocationService()),
        ],
        child: const FieldOpsApp(seedOnStartup: false),
      ),
    );

    final orderFinder = find.text('Turbine Generator #4 Thermal Fault');
    await _pumpUntilFound(tester, orderFinder);
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -240));
    await tester.pumpAndSettle();
    expect(orderFinder, findsOneWidget);

    await tester.tap(orderFinder);
    await tester.pumpAndSettle();

    final taskFinder = find.textContaining('Apply high-temp lithium grease');
    await _pumpUntilFound(tester, taskFinder);
    await tester.ensureVisible(taskFinder);
    await tester.pumpAndSettle();
    expect(taskFinder, findsOneWidget);
    await tester.tap(taskFinder);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Upload'));
    await tester.pumpAndSettle();

    await _pumpUntilFound(tester, find.text('Local Sync Queue & Logs'));
    expect(find.text('Local Sync Queue & Logs'), findsOneWidget);
    expect(find.textContaining('Queue clear'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
  });
}
