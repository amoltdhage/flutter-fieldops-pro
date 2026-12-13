# Bio-Industrial High-Contrast Design System

## 1. Color Palette (OLED Industrial Theme)

| Token | Hex | Role |
|---|---|---|
| `Canvas Void` | `#090B10` | Deep OLED background for battery efficiency and glare reduction |
| `Surface Base` | `#131722` | Elevated cards, modal containers, navigation bars |
| `Surface Elevated` | `#1A2030` | Nested pills and status badges |
| `Surface Border` | `#2A3042` | 1px hairline structural dividers |
| `Industrial Amber` | `#FF9F0A` | Primary accent, active work, pending queue, warnings |
| `Tactical Teal` | `#00D2D3` | Verified equipment, completed states, online connectivity |
| `Critical Crimson` | `#FF5252` | Critical faults, offline warnings, purge actions |
| `Text Primary` | `#FFFFFF` | Primary headings and telemetry values |
| `Text Secondary` | `#8E99B0` | Metadata, timestamps, secondary labels |

## 2. Typography Hierarchy

- **Display:** 28pt Bold (`FieldOpsTypography.display`)
- **Headline:** 18pt Semibold (`FieldOpsTypography.headline`)
- **Body:** 15pt Regular (`FieldOpsTypography.body`)
- **Monospace:** 13pt Medium (`FieldOpsTypography.mono`) for IDs, RSSI, GPS coordinates, and checksums
- **Caption:** 11pt Medium (`FieldOpsTypography.caption`)

## 3. Ergonomic & Tactile Standards

- **48pt Minimum Tap Targets:** Enforced across buttons and icon actions for gloved field operation.
- **Haptic Language:** `HapticService.scanVerified()` (heavy impact) for QR/beacon lock, `checklistTick()` (selection click) for task toggles, and distance-scaled `proximityBeat()` pulses on radar taps.
