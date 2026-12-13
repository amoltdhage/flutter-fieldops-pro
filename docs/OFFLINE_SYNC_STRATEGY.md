# Offline-First Synchronization & Operational Transform Strategy

## 1. Atomic Write-Through Queueing

Every offline mutation (checklist toggle, field telemetry note update, photo/voice/signature capture) executes inside a single Drift SQLite `transaction`:

1. Update local entity row (`WorkOrders`, `WorkOrderTasks`, `EvidenceAttachments`) and increment `version`.
2. Mark `isSynced = false`.
3. Capture `baseSnapshotJson` and compute a canonical SHA-256 checksum (`ChecksumUtils.sha256OfMap`).
4. Insert a FIFO `SyncMutation` record (`CREATE`, `UPDATE`, `DELETE`) into `SyncMutations`.

Zero UI spinners block on network availability; local streams update reactively.

## 2. FIFO Replay & Dio Transport

`SyncController.processSyncQueue()` replays `SyncMutations` ordered by `createdAt ASC` via `SyncRemoteTransport` (`ApiClient` + `SyncInterceptor`).

- If `networkOnlineProvider` is `false`, `SyncInterceptor` short-circuits requests cleanly with `DioExceptionType.connectionError`, leaving the SQLite queue intact.
- On transient failure, `retryCount` increments and `lastError` is recorded on the mutation row.

## 3. Conflict Resolution Strategies

### Operational Transform (`ConflictStrategy.operationalTransform`)
When the server returns HTTP `409` with a concurrent `remotePayload`:

- **Checklists (`completedTaskIds`):** 3-way set-delta merge (`base`, `local`, `remote`) preserves concurrent completions from both the field technician and remote dispatcher.
- **Status (`status`):** Monotonic progression lattice (`pending < en_route < in_progress < completed`) prevents stale remote updates from regressing active field progress.
- **Field Notes (`notes`):** Non-destructive line-level merge appends distinct `[OT Field Delta]` entries rather than overwriting reports.
- **Audit Trail:** Every resolution writes a structured `ConflictLog` record (`localPayloadJson`, `remotePayloadJson`, `resolvedPayloadJson`, `divergedFieldsJson`) visible in the Sync Inspector.

### Last-Write-Wins (`ConflictStrategy.lastWriteWins`)
Deterministic timestamp comparison (`localTimestamp` vs `remoteTimestamp`) for policy environments requiring strict temporal override.
