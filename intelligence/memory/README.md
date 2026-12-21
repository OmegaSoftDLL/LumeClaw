# `intelligence/memory/` — Brain, Dreaming, Obsidian & Memory Graph

## Responsibility
Manages long-term agent memory: core Markdown identity files (`SOUL`, `RULES`, `USER`, `MEMORY`, `BOOTSTRAP`, `LUMECLAW.md`), Letta `L0`/`L1`/`L2` tiers, Graphiti temporal validity, Mem0 atomic dedup, Gate & Turn-Based Dreaming, bidirectional Obsidian sync, and Memory Graph (`mgraph`).

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/memory-pipeline.ts`, `memory-pipeline/*`
- `electron/main/dreaming-gate.ts`, `dreaming-mutex.ts`, `dreaming-turn-engine.ts`
- `electron/main/obsidian-sync.ts`
- `electron/main/mgraph-engine.ts`, `graph-ingest.ts`
- `electron/main/claude-md.ts`

## Planned Pure-Lume Modules
- `core_files.src` — `SOUL`/`RULES`/`USER`/`MEMORY`/`BOOTSTRAP`/`LUMECLAW.md` loader & consolidated context builder
- `tiers_and_decay.src` — Letta `L0`/`L1`/`L2` (50-line L1 guard), Graphiti `valid_until`/`superseded_by`, Mem0 dedup, `mem-c` decay
- `dreaming.src` — Fail-safe Gate Dreaming (quarantine risky candidates) + opt-in Turn-Based Dreaming (`10..500` turns, `REMOVE`/`UPDATE` only)
- `obsidian_sync.src` — Bidirectional sync preserving `[[wikilinks]]`/`obsidian://`, CRLF normalization, YAML quoting, symlink guard, loop-free watcher, `00-Index.md`
- `mgraph.src` — Vault notes, links, graph traversal & ingest (reusing `lume_continuum_nexus_engine.src` CRDT/context concepts)

## Lume Contracts & OS-Bridge Boundaries
- Decay weights & tier line caps enforced by `QF_LIA` contracts.
- Dreaming never fails the primary chat turn (fail-safe error boundary).
- Symlink escapes rejected via `core/security/path_guard.src`.

## Verification Gates
- `lume test` temporal supersession, dedup, CRLF/YAML roundtrip, watcher loop suppression, and L1 line-limit tests.
