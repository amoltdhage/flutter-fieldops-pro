import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/auth_provider.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/equipment_scan/presentation/barcode_scanner_screen.dart';
import '../features/equipment_scan/presentation/ble_scanner_view.dart';
import '../features/offline_sync/presentation/sync_inspector_screen.dart';
import '../features/telemetry/presentation/telemetry_screen.dart';
import '../features/work_orders/presentation/command_center_screen.dart';
import '../features/work_orders/presentation/work_order_execution_screen.dart';

/// Application route constants.
abstract final class AppRoutes {
  static const String login = '/login';
  static const String commandCenter = '/';
  static const String radar = '/radar';
  static const String scanner = '/scanner';
  static const String syncInspector = '/sync';
  static const String telemetry = '/telemetry';

  static String workOrderDetail(String id) => '/work-orders/$id';
}

final routerProvider = Provider<GoRouter>((ref) {
  final authUser = ref.watch(authControllerProvider);

  return GoRouter(
    initialLocation: AppRoutes.commandCenter,
    redirect: (BuildContext context, GoRouterState state) {
      final isLoggedIn = authUser != null;
      final isLoggingIn = state.matchedLocation == AppRoutes.login;

      if (!isLoggedIn && !isLoggingIn) {
        return AppRoutes.login;
      }
      if (isLoggedIn && isLoggingIn) {
        return AppRoutes.commandCenter;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.commandCenter,
        builder: (context, state) => const CommandCenterScreen(),
      ),
      GoRoute(
        path: '/work-orders/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? 'WO-9821-BC';
          return WorkOrderExecutionScreen(workOrderId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.radar,
        builder: (context, state) => const BLEScannerView(),
      ),
      GoRoute(
        path: AppRoutes.scanner,
        builder: (context, state) => const BarcodeScannerScreen(),
      ),
      GoRoute(
        path: AppRoutes.syncInspector,
        builder: (context, state) => const SyncInspectorScreen(),
      ),
      GoRoute(
        path: AppRoutes.telemetry,
        builder: (context, state) => const TelemetryScreen(),
      ),
    ],
  );
});
