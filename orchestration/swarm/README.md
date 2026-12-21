# `orchestration/swarm/` — Parallel Multi-Agent Swarm

## Responsibility
Executes staged parallel swarms with generic roles, worker bridges, aggregation policies, durable `swarm_delivery_outbox` crash recovery, and verified `swarm_chat_receipts`.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/swarm/*` (`14` files)
- `electron/main/ipc/swarm.ts`
- `mcp-servers/omegaclaw-swarm/`

## Planned Pure-Lume Modules
- `swarm_runner.src` — Staged parallel actor execution (`actor.src` / `lconcurrency.src`)
- `generic_roles.src` — Reusable role definitions & runtime capability matching
- `aggregation.src` — Deterministic synthesis / voting / reduction policies
- `outbox_delivery.src` — Idempotent `swarm_delivery_outbox` flush & `swarm_chat_receipts` tracking

## Lume Contracts & OS-Bridge Boundaries
- Worker messages pass over linear channels (`[E0305]`).
- Delivery outbox guarantees at-least-once delivery with idempotency keys inside WAL transactions.

## Verification Gates
- `lume test` outbox crash recovery, duplicate receipt suppression, parallel worker failure isolation, and aggregation policy tests.
