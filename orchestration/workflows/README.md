# `orchestration/workflows/` — Conversational Dynamic Workflows & Recipes

## Responsibility
Runs conversationally authored Dynamic Workflows inside a capability-gated **pure-Lume sandbox** (zero JS/Node VM), exposing cockpit streams (`Stream`, `Execution`, `Cost`, `Outputs`, `Timeline`), human gates, narrator summaries, and declarative YAML/JSON Workflow Recipes.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/dynamic-workflows/*` (`40` files)
- `electron/main/workflow-recipes.ts`
- `electron/main/ipc/dynamic-workflow.ts`

## Planned Pure-Lume Modules
- `workflow_runner.src` — DAG/stage runner, checkpoints, pause/abort, gates, narrator hooks, `money[USD]` cost tracking
- `workflow_sandbox.src` — **`use std/embed`** (`lsi_new` / `lsi_load` / `lsi_call`) pure-Lume sandbox with explicit host API bindings plus hard step & memory limits
- `recipes.src` — Pure-Lume YAML/JSON recipe parser, 4 built-in + custom recipes, variable interpolation (`{{workspace}}`, `{{prev.output}}`, `{{steps.<id>.output}}`, `{{vars.*}}`)
- `cockpit_events.src` — Structured event journal for the 5 cockpit views

## Lume Contracts & OS-Bridge Boundaries
- Sandbox denies ambient `fs`, `net`, and `process` calls unless explicitly granted per workflow node.
- Path guard enforced on every workflow artifact read/write.

## Verification Gates
- `lume test` sandbox escape denial, variable interpolation edge cases, gate pause/resume, and abort cleanup tests.
