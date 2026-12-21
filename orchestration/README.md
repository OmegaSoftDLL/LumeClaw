# `orchestration/` — Layer 3b: Autonomous Work Execution Engines

## Responsibility
Coordinates structured multi-phase software engineering pipelines, conversational Dynamic Workflows, declarative YAML/JSON Recipes, Parallel Swarms, and native per-repo Kanban boards.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/pipeline-engine/*`, `pipeline-shared/*`, `harness-*.ts`, `open-design/*`, `bug-analysis-runner.ts`, `security-audit-runner.ts`
- `electron/main/dynamic-workflows/*`, `workflow-recipes.ts`
- `electron/main/swarm/*`, `kanban-engine.ts`, `kanban-actor.ts`, `scheduler.ts`

## Planned Pure-Lume Modules
- `pipelines/` — All 6 structured pipelines (`development`, `development-v2` + `LumeDesign Studio`, `feature`, `security`, `architecture-review`, `bug`) & Harness loop
- `workflows/` — Conversational Dynamic Workflows (pure-Lume capability sandbox) & YAML/JSON Recipes
- `swarm/` — Parallel Swarm runner, worker bridge, delivery outbox & receipts
- `kanban/` — Native per-repo Kanban boards, cards, attachments, events & agent actor

## Lume Contracts & OS-Bridge Boundaries
- All cost tracking uses exact `decimal` / `money[USD]`.
- Execution states modeled as explicit ADTs with legal transition checks.

## Verification Gates
- `lume check`, `lume test` covering state transitions, Design Lock enforcement, sandbox isolation, outbox idempotency, and sprint events.
