# `protocols/ipc/` — Typed Internal Command & Event Bus

## Responsibility
Replaces Electron's 36 string-keyed `ipcMain.handle` files (`644+` channels, `0` `ipcMain.on`) with a zero-serialization, compile-time exhaustive, statically typed Lume message bus connecting `desktop/gui/` to every core/runtime/intelligence/orchestration service.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/ipc/*.ts` (`36` files; see `docs/01-OMEGACLAW-REFERENCE-INVENTORY.md` for exact counts)
- `electron/preload/index.ts`

## Planned Pure-Lume Modules
- `commands.src` — Grouped ADT definitions across all 36 domains (`Command`, `Response`, `LumeClawError`)
- `events.src` — Typed streaming event ADTs (`chat:delta`, `terminal:data`, `pipeline:sprint-round`, `usage:provider-limits-updated`, `guard:review-update`, `autopilot:event`, `system:machine-telemetry`)
- `dispatch.src` — Exhaustive `match` dispatcher with structured error boundary & audit logging
- `channels.src` — Bounded backpressure-aware linear event channels (`[E0305]`)

## Lume Contracts & OS-Bridge Boundaries
- `[T1002]` exhaustive `match` guarantees zero missing handlers at compile time.
- Zero raw JSON serialization needed between GUI and Core in-process.
- Error payloads pass through `core/security/redactor.src` before reaching UI.

## Verification Gates
- `lume check` exhaustiveness, `lume test` dispatch roundtrip across all 36 domains, zero-untyped-channel audit.
