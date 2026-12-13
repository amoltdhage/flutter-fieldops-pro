# FieldOps Pro (`//FieldOps`)

[![Flutter Enterprise CI](https://github.com/amoltdhage/flutter-fieldops-pro/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/amoltdhage/flutter-fieldops-pro/actions/workflows/flutter-ci.yml)
[![Release Build](https://github.com/amoltdhage/flutter-fieldops-pro/actions/workflows/release.yml/badge.svg)](https://github.com/amoltdhage/flutter-fieldops-pro/actions/workflows/release.yml)

**Enterprise offline-first Flutter platform for field technicians and asset intelligence — engineered for zero-connectivity industrial operations across utilities, aviation maintenance, telecommunications, and logistics.**

---

## Why FieldOps Pro

Field technicians operate underground, inside substations, and in remote corridors where network connectivity drops without warning while work must continue at full speed. **FieldOps Pro** guarantees zero-spinner local persistence, deterministic FIFO mutation replay, conflict-safe Operational Transform synchronization, BLE equipment proximity verification, and smooth `ListView`/`SliverList` rendering across **20,000+ locally indexed work orders**.

---

## Core Engineering Capabilities

| Domain | Architecture & Implementation |
|---|---|
| **Offline-First SQLite** | **Drift** (`AppDatabase`) configured with `PRAGMA journal_mode = WAL`, `PRAGMA synchronous = NORMAL`, foreign keys, composite indexes (`idx_work_orders_status_priority`, `idx_work_orders_updated_at`, `idx_work_orders_sector`), and batch seeding (`WorkOrderDao`, `SyncDao`) |
| **Operational Transform Sync** | **3-way OT Engine** (`ConflictResolver`) supporting concurrent checklist set-union merges, monotonic workflow status lattices (`pending < en_route < in_progress < completed`), non-destructive line-level field note merges, and switchable **Last-Write-Wins (LWW)** policy |
| **Network & Queueing** | **Dio** (`ApiClient`, `SyncInterceptor`) with correlation IDs, bearer token injection, offline short-circuiting, SHA-256 mutation checksums (`ChecksumUtils`), retry counters, and FIFO replay (`SyncController`) |
| **State & Navigation** | **Riverpod** (`@riverpod` code generation, `Notifier` & `Stream` providers) decoupled from Drift rows via **Freezed** immutable entities (`DatabaseMappers`) and session-guarded **GoRouter** routes (`routerProvider`) |
| **Hardware Abstractions** | **BLE Proximity Radar** (`ReactiveBleService` via `flutter_reactive_ble` + log-distance RSSI estimator + `SimulatedBleService`), **Geolocation EXIF Stamping** (`GeolocatorLocationService` + `SimulatedLocationService`), **QR/Barcode Scanner** (`MobileScanner` + `ScannerService`), and **Haptics** (`HapticService`) |
| **Bio-Industrial UI** | OLED-native **Canvas Void (`#090B10`)** theme with **Industrial Amber (`#FF9F0A`)**, **Tactical Teal (`#00D2D3`)**, **Critical Crimson (`#FF5252`)**, 48pt gloved tap targets, and custom radar/sector-map painters |

---

## System Architecture

```text
┌──────────────────────────────────────────────────────────────────────────┐
│  Presentation Layer (ConsumerWidget + CustomPainter + GoRouter Guards)   │
│  CommandCenter │ BLEScannerView │ ExecutionLog │ SyncInspector │ Telemetry│
└───────────────────────────────┬──────────────────────────────────────────┘
                                │ watches @riverpod Streams & Notifiers
┌───────────────────────────────▼──────────────────────────────────────────┐
│  Domain Layer (Freezed Immutable Entities + ConflictResolver OT/LWW)     │
│  WorkOrderEntity │ WorkOrderTaskEntity │ EquipmentAssetEntity │ SyncState│
└───────────────────────────────┬──────────────────────────────────────────┘
                                │ mapped cleanly via DatabaseMappers
┌───────────────────────────────▼──────────────────────────────────────────┐
│  Data & Hardware Core                                                    │
│  Drift SQLite WAL (WorkOrderDao, SyncDao) │ Dio + SyncInterceptor │ BLE/GPS│
└──────────────────────────────────────────────────────────────────────────┘
```

---

## Enterprise Screen Walkthrough

### 1. Command Center (`CommandCenterScreen`)
- **Active Sector Bar & Scale Counter:** Displays current technician sector (`Sector 7 - Substation Alpha`) and live indexed SQLite record count.
- **Offline Sync Banner & Connectivity Pill:** Real-time pending SQLite mutation counter with one-tap **Sync Now** and an interactive **Online / Offline** toggle pill.
- **Proximity Lock Alert:** Surfaces an immediate banner whenever a nearby BLE asset beacon drops within `2.0m`.
- **Virtualization & Filtering:** Search bar, priority filter chips (`ALL`, `CRITICAL`, `HIGH`, `MEDIUM`, `LOW`), paginated `SliverList.builder`, and a pinned **Scan Barcode / QR** & **Proximity Radar** action dock.

### 2. Equipment Proximity & Beacon Radar (`BLEScannerView`)
- **Animated OLED Radar (`_OledRadarPainter`):** Concentric pulsing RSSI rings, rotating sweep ray, and live distance-mapped beacon blips.
- **Log-Distance Path-Loss Estimation:** Computes meters from live RSSI (`d = 10^((TxPower - RSSI) / (10 * n))`) and triggers distance-scaled haptic pulses (`HapticService.proximityBeat`).
- **Asset Verification:** One-tap **Verify & Unlock Asset** updates `EquipmentAssets.isVerified` in Drift SQLite with heavy haptic confirmation.

### 3. Work Order Execution & Telemetry Log (`WorkOrderExecutionScreen`)
- **Instant Drift Checklist:** Every step toggle atomically updates `WorkOrderTasks`, advances `WorkOrders.status`/`version`, marks `isSynced = false`, and appends a SHA-256 checksummed `SyncMutation` inside a single SQLite transaction.
- **EXIF + GPS Evidence Capture:** Stamped photo attachments embed latitude, longitude, accuracy, altitude, and technician ID into `metadataJson`.
- **Voice Memo & LOTO Signature Pad:** Built-in field audio memo timer/recorder and interactive `CustomPainter` signature canvas persisted as `EvidenceAttachments`.

### 4. Offline Mutation & Sync Inspector (`SyncInspectorScreen`)
- **Connection Mode Switch:** Toggle between `Online (Edge Gateway Ready)` and `Offline (Cached Mode Active)` to test deferred synchronization safely.
- **FIFO Queue Log:** Inspect pending `CREATE` / `UPDATE` / `DELETE` payloads, entity versions, retry counts, and integrity hashes, or purge the queue.
- **Conflict Strategy & Visualizer:** Switch between **Operational Transform** and **Last-Write-Wins**, trigger **Force Manual Sync Test**, and audit 3-way resolved divergences stored in `ConflictLogs`.

### 5. Sector Telemetry & 20k Benchmark (`TelemetryScreen`)
- **Live Geolocation Stream & Tactical Grid:** Displays real-time coordinates, accuracy, altitude, and an offline `CustomPainter` geofence/asset map.
- **20,000+ Work Order Benchmark:** Batch-inserts 20,000 indexed work orders via `DemoSeedService.seedScaleBenchmarkOrders` and measures indexed Drift query latency live.

---

## Bio-Industrial Color System

| Token | Hex | Semantic Role |
|---|---|---|
| `Canvas Void` | `#090B10` | Primary OLED dark background |
| `Surface Base` | `#131722` | Elevated cards, app bars, navigation bars |
| `Surface Elevated` | `#1A2030` | Nested status pills and badges |
| `Surface Border` | `#2A3042` | 1px hairline structural dividers |
| `Industrial Amber` | `#FF9F0A` | Active operations, primary CTAs, pending queue |
| `Tactical Teal` | `#00D2D3` | Verified assets, completed steps, online sync |
| `Critical Crimson` | `#FF5252` | Critical faults, offline state, destructive actions |

---

## Repository Structure

```text
flutter-fieldops-pro/
├── .github/workflows/
│   ├── flutter-ci.yml                # Format, analyze (--fatal-infos), test + coverage
│   └── release.yml                   # Android APK + iOS release CI builds
├── docs/
│   ├── ARCHITECTURE.md
│   ├── OFFLINE_SYNC_STRATEGY.md
│   └── DESIGN_SYSTEM.md
├── integration_test/
│   └── app_flow_test.dart            # End-to-end checklist + OT sync simulator test
├── lib/
│   ├── app/                          # AppTheme, GoRouter auth guard, shared widgets
│   ├── core/
│   │   ├── database/                 # Drift AppDatabase, Tables, DAOs, Mappers
│   │   ├── network/                  # Dio ApiClient + SyncInterceptor
│   │   ├── providers/                # Riverpod core DI providers
│   │   ├── services/                 # ConflictResolver (OT/LWW), BLE, GPS, Scanner, Haptics
│   │   └── utils/                    # SHA-256 checksums, EXIF builder, DemoSeedService
│   ├── features/
│   │   ├── auth/                     # Technician badge login & session state
│   │   ├── equipment_scan/           # BLE Radar & QR/Barcode Scanner screens
│   │   ├── offline_sync/             # SyncController & SyncInspectorScreen
│   │   ├── telemetry/                # Live GPS map & 20,000-row SQLite benchmark
│   │   └── work_orders/              # CommandCenterScreen & WorkOrderExecutionScreen
│   └── main.dart
├── test/
│   ├── unit/                         # ConflictResolver, Drift/Sync 20k scale, BLE/QR tests
│   └── widget/                       # CommandCenter, BLEScannerView, SyncInspector widget tests
└── pubspec.yaml
```

---

## Getting Started & Verification

### Prerequisites
- Flutter `3.47.x` (Dart `3.13.5+`)
- Xcode (for iOS builds / simulator integration tests) or Android SDK

### Commands

```bash
# 1. Install dependencies
flutter pub get

# 2. Generate Drift, Riverpod, Freezed, and JSON serialization code
dart run build_runner build

# 3. Verify formatting & strict static analysis
dart format --output=none --set-exit-if-changed lib test integration_test
flutter analyze --fatal-infos

# 4. Run unit & widget tests with coverage
flutter test --coverage

# 5. Run end-to-end integration test on a connected simulator/device
flutter test integration_test/app_flow_test.dart
```

### Hardware vs. Simulated Drivers
By default (`FIELDOPS_SIMULATED_HARDWARE=true`), desktop/simulator runs use `SimulatedBleService` and `SimulatedLocationService` so all workflows can be evaluated without physical BLE beacons or GPS hardware. On iOS/Android devices, compile with `--dart-define=FIELDOPS_SIMULATED_HARDWARE=false` to bind `ReactiveBleService` (`flutter_reactive_ble`), `GeolocatorLocationService`, and live `MobileScanner` camera capture.

---

## Documentation

- [System Architecture](docs/ARCHITECTURE.md)
- [Offline Sync & Operational Transform Strategy](docs/OFFLINE_SYNC_STRATEGY.md)
- [Bio-Industrial Design System](docs/DESIGN_SYSTEM.md)
