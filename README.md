# FieldOps Pro — Enterprise Field Service & Asset Intelligence Platform

[![Flutter Enterprise CI](https://github.com/amoltdhage/flutter-fieldops-pro/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/amoltdhage/flutter-fieldops-pro/actions/workflows/flutter-ci.yml)

**An offline-first, high-contrast Flutter platform engineered for field technicians operating in low-connectivity industrial environments (utilities, aviation maintenance, telecommunications, and logistics).**

---

## Key Engineering Highlights

| Domain | Implementation |
|---|---|
| **Offline-First SQLite** | **Drift** (`WAL` mode, composite indexes, foreign keys) supporting **20,000+ local work orders** with atomic FIFO `SyncMutations` queuing |
| **Conflict Resolution** | 3-way **Operational Transform (OT)** engine (checklist set-union merge, monotonic status lattice, non-destructive notes merge) + **Last-Write-Wins (LWW)** |
| **State & Navigation** | **Riverpod** (`@riverpod` codegen + `Notifier` streams) with **Freezed** immutable entities and **GoRouter** auth guards |
| **Hardware Integrations** | **BLE Proximity Radar** (`flutter_reactive_ble` + log-distance RSSI estimator + simulated fallback), **Geolocation EXIF Stamping** (`geolocator`), and **QR/Barcode Scanner** (`mobile_scanner`) |
| **Bio-Industrial UI** | OLED **Canvas Void (`#090B10`)**, **Industrial Amber (`#FF9F0A`)**, **Tactical Teal (`#00D2D3`)**, **Critical Crimson (`#FF5252`)**, 48pt gloved tap targets, and custom radar/sector-map painters |

---

## Enterprise Screens

1. **Command Center (`CommandCenterScreen`)** — Active sector dispatch, real-time SQLite sync banner, proximity alert banner (`<= 2.0m`), search & priority filters, and paginated 20k+ order list.
2. **Equipment Proximity & Beacon Radar (`BLEScannerView`)** — Animated OLED radar `CustomPainter`, live RSSI/distance cards, haptic proximity pulses, and `Verify & Unlock Asset`.
3. **Work Order Execution & Telemetry Log (`WorkOrderExecutionScreen`)** — Instant-persist checklist, GPS/EXIF-stamped photo evidence capture, voice memo recorder, interactive LOTO signature pad, and mutation queueing.
4. **Offline Mutation & Sync Inspector (`SyncInspectorScreen`)** — Live Online/Offline mode toggle, FIFO mutation queue log with SHA-256 checksums, OT vs LWW strategy selector, and Conflict Visualizer audit trail.
5. **Sector Telemetry & Map (`TelemetryScreen`)** — Live GPS telemetry stream, offline tactical sector grid `CustomPainter`, and an interactive **20,000-row Drift SQLite Scale Benchmark**.

---

## Getting Started

```bash
flutter pub get
dart run build_runner build
flutter analyze --fatal-infos
flutter test --coverage
```

---

## Documentation

- [System Architecture](docs/ARCHITECTURE.md)
- [Offline Sync & Operational Transform Strategy](docs/OFFLINE_SYNC_STRATEGY.md)
- [Bio-Industrial Design System](docs/DESIGN_SYSTEM.md)
