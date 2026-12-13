import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../router.dart';
import 'fieldops_colors.dart';
import 'fieldops_typography.dart';

/// High-contrast connectivity pill toggleable for field offline verification.
class ConnectivityStatusPill extends StatelessWidget {
  const ConnectivityStatusPill({super.key, required this.isOnline, this.onTap});

  final bool isOnline;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final accent = isOnline
        ? FieldOpsColors.tacticalTeal
        : FieldOpsColors.criticalCrimson;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        constraints: const BoxConstraints(minHeight: 36),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: accent.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: accent.withValues(alpha: 0.55)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Text(
              isOnline ? 'Online' : 'Offline',
              style: FieldOpsTypography.caption.copyWith(
                color: accent,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Priority pill matching bio-industrial color semantics.
class PriorityBadge extends StatelessWidget {
  const PriorityBadge({super.key, required this.priority});

  final String priority;

  @override
  Widget build(BuildContext context) {
    final normalized = priority.toLowerCase();
    final Color color;
    switch (normalized) {
      case 'critical':
        color = FieldOpsColors.criticalCrimson;
      case 'high':
        color = FieldOpsColors.industrialAmber;
      case 'medium':
        color = FieldOpsColors.tacticalTeal;
      default:
        color = FieldOpsColors.textSecondary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        normalized.toUpperCase(),
        style: FieldOpsTypography.caption.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

/// Shared bottom tactical navigation across primary operational consoles.
class FieldOpsBottomNav extends StatelessWidget {
  const FieldOpsBottomNav({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: FieldOpsColors.surfaceBase,
        border: Border(
          top: BorderSide(color: FieldOpsColors.surfaceBorder, width: 1),
        ),
      ),
      child: NavigationBar(
        backgroundColor: FieldOpsColors.surfaceBase,
        indicatorColor: FieldOpsColors.industrialAmber.withValues(alpha: 0.18),
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          switch (index) {
            case 0:
              context.go(AppRoutes.commandCenter);
            case 1:
              context.go(AppRoutes.radar);
            case 2:
              context.go(AppRoutes.syncInspector);
            case 3:
              context.go(AppRoutes.telemetry);
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(
              Icons.assignment,
              color: FieldOpsColors.industrialAmber,
            ),
            label: 'Dispatch',
          ),
          NavigationDestination(
            icon: Icon(Icons.radar_outlined),
            selectedIcon: Icon(
              Icons.radar,
              color: FieldOpsColors.industrialAmber,
            ),
            label: 'Radar',
          ),
          NavigationDestination(
            icon: Icon(Icons.sync_outlined),
            selectedIcon: Icon(
              Icons.sync,
              color: FieldOpsColors.industrialAmber,
            ),
            label: 'Sync Queue',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(
              Icons.map,
              color: FieldOpsColors.industrialAmber,
            ),
            label: 'Telemetry',
          ),
        ],
      ),
    );
  }
}
