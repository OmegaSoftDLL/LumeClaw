# `orchestration/pipelines/` — 6 Structured Pipelines, Harness & `LumeDesign Studio`

## Responsibility
Executes all 6 structured engineering pipelines (`development`, `development-v2` 17-phase + `LumeDesign Studio` & Design Lock, `feature`, `security` 7-auditor parallel, `architecture-review` 11-phase, `bug` 9-phase 3-agent parallel), the Harness Planner/Coder/Evaluator loop, and the native vector `LumeDesign Studio`.

## OmegaClaw `v7.1.0` Reference Files
- `electron/main/pipeline-engine/*` (`16` files), `pipeline-create.ts`, `pipeline-control-core.ts`, `pipeline-drive-coordinator.ts`, `pipeline-event-bus.ts`, `pipeline-paths.ts`, `pipeline-report.ts`
- `electron/main/harness-engine.ts`, `harness-planner.ts`, `harness-evaluator.ts`, `harness-prompts.ts`
- `electron/main/open-design/*` (`24` files), `bug-analysis-runner.ts`, `security-audit-runner.ts`, `security-findings-parser.ts`

## Planned Pure-Lume Modules
- `pipeline_engine.src` — Unified state machine, phase metrics, report generation, `pipeline:sprint-round` emitter
- `harness.src` — Sprint planner, coder, evaluator loop with `money[USD]` accounting
- `dev_v2_lock.src` — Design Plan (4), `LumeDesign Studio` (5), Design Lock (6), escape-hatch confirmation, UI sprint metadata
- `lume_design_studio.src` — Pure-Lume vector design engine (`std.gfx`), WCAG 2.1 contrast checker, exports (SVG, PPM, W3C DTCG JSON, CSS/Tailwind v4 tokens)
- `security_pipeline.src` & `bug_pipeline.src` — Parallel bounded auditor/analyzer pools (max 3 concurrent) & skeptical deduplication
- `arch_review_pipeline.src` — 11-phase architecture mapping, triage, diagnosis, decisions & SPEC

## Lume Contracts & OS-Bridge Boundaries
- Design Lock immutability enforced by type/state guard (no edit to phases 4–5 after Lock without explicit `EscapeHatchConfirmation`).
- Pure WCAG contrast & token exporters tagged `/ pure`.

## Verification Gates
- `lume test` phase-transition invariants, Design Lock refusal without escape hatch, security finding dedup, and `pipeline:sprint-round` emission.
