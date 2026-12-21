# `runtime/router/` — Auto-Router, Budget Guard & Multi-Model Arena

## Responsibility
Selects optimal provider/model targets per request using 5 strategies, performs ordered transient failover prior to first emitted chunk, enforces exact `money[USD]` daily/monthly budgets, and powers parallel `2x–4x` Multi-Model Arena comparisons.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/ai-router.ts`
- `electron/main/arena-service.ts`
- `electron/main/pricing.ts`
- `electron/main/token-estimator.ts`
- `electron/main/wave3-db.ts`, `wave3-executor.ts`

## Planned Pure-Lume Modules
- `classifier.src` — `/ pure` prompt task classifier (`coding`, `reasoning`, `fast-qa`, `long-context`, `vision`, `tool-heavy`, `review`)
- `pricing_catalog.src` — Exact `decimal(12, 6)` / `money[USD]` input/output/cache token rates
- `budget_guard.src` — Daily/monthly caps with `warn`, `downgrade-free`, and hard `block` actions
- `router.src` — 5 strategies (`smart-balanced`, `cost-first`, `quality-first`, `speed-local-first`, `manual`), explicit override handling, ordered transient failover, live simulator
- `arena.src` — `2x–4x` parallel streaming coordinator, latency/token/cost metrics, winner voting, abort, Continue in Chat
- `hardware_fit.src` — Live `std/sysinfo` RAM/CPU probe & `QF_LIA`-proven placement (`Local` -> `TailscaleMesh` -> `CloudFallback`)

## Lume Contracts & OS-Bridge Boundaries
- All spend math uses `decimal.src` (`money[USD]`) — **zero IEEE-754 floats**.
- `budget_guard` proves `spend_after >= spend_before` and hard `block` whenever `spend + est_cost > cap` (`QF_LIA`).
- Pure scoring/classification functions tagged `/ pure`.

## Verification Gates
- `lume prove` & `lume certify --check-source` on `budget_guard.src`.
- `lume test` failover-before-first-chunk, no-failover-after-content, explicit override, and Arena abort tests.
