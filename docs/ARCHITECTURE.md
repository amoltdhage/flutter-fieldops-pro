# FieldOps Pro — System Architecture

## 1. Architectural Overview

`FieldOps Pro` uses a **feature-first Clean Architecture** backed by **Riverpod (code generation)**, **Drift SQLite (WAL mode)**, **Freezed immutable domain entities**, and **GoRouter** session guards.

```text
Presentation (ConsumerWidget / CustomPainter / GoRouter)
        │ watches @riverpod Stream & Notifier controllers
        ▼
Domain (Freezed immutable entities + ConflictResolver OT engine)
        │ decoupled via DatabaseMappers
        ▼
Data & Core Services (WorkOrderRepository, Drift DAOs, Dio, BLE, Geolocation)
```

## 2. Persistence & Scale Engineering (20,000+ Records)

- **SQLite WAL Mode:** `AppDatabase` enables `PRAGMA journal_mode = WAL`, `PRAGMA synchronous = NORMAL`, and `PRAGMA foreign_keys = ON`.
- **Composite Indexes:** `WorkOrders` defines composite indexes on `(status, priority)`, `updatedAt`, and `sector`, and `WorkOrderTasks` indexes `(workOrderId, sortOrder)`.
- **Virtualization & Pagination:** `CommandCenterScreen` consumes a paginated Drift query (`limit` / `offset`) inside a `SliverList.builder` so memory usage remains constant regardless of whether 4 or 20,000+ work orders are cached locally.

## 3. Hardware Abstraction Layer

| Capability | Interface | Production Driver | Test / Simulator Driver |
|---|---|---|---|
| BLE Proximity | `BleService` | `ReactiveBleService` (`flutter_reactive_ble`) | `SimulatedBleService` |
| Geolocation | `LocationService` | `GeolocatorLocationService` (`geolocator`) | `SimulatedLocationService` |
| QR / Barcode | `ScannerService` | `MobileScanner` (`mobile_scanner`) | Manual / Tag Input |
| Haptics | `HapticService` | `HapticFeedback` | `HapticFeedback` |

## 4. State Management & Routing

- **Riverpod Codegen (`@riverpod` / `@Riverpod(keepAlive: true)`):** All state streams and mutation controllers (`SyncController`, `AuthController`, `WorkOrderFilter`) are generated via `riverpod_generator`.
- **GoRouter Auth Guard:** `routerProvider` watches `authControllerProvider` and redirects unauthenticated sessions to `/login`.
