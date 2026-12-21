# 08 — Pipelines, Workflows, Swarm, Kanban, Code Intel & Cognitive OS

> Complete specification for all autonomous orchestration engines (`orchestration/`), code intelligence (`intelligence/code-intel/`), memory/RAG (`intelligence/{memory,knowledge}/`), and v6/v7 Sovereign Cognitive OS capabilities (`intelligence/cognitive-os/`).

---

## 1. All 6 Structured Pipelines & Harness Engine (`orchestration/pipelines/`)

| Pipeline ID | Phases / Shape | Key Artifacts (`<project>/.lumeclaw/pipelines/<type>/<runId>/`) |
| :--- | :--- | :--- |
| `development` | Discovery -> PRD -> SPEC -> Planner -> Sprint Coder/Evaluator loop | `manifest.json`, `PRD`, `SPEC`, `sprints.json`, reports |
| `development-v2` | **17 phases** adding **Design Plan (4)**, **`LumeDesign Studio` (5)**, and **Design Lock (6)** before Database/Backend/Frontend/Security (7–15) | Locked snapshot in `<project>/docs/Docs<id>/design/` (`design-contract.json`, `design-brief.md`, SVG/tokens); escape hatch required to reopen locked phases |
| `feature` | Incremental feature scoping, SPEC, planning, and implementation sprints | Scoped SPEC & sprint diffs |
| `security` | Repo Profiler -> **7 parallel auditors** (max 3 concurrent: Secrets, Auth, Isolation, Duplication, Logic, Standards, OWASP) -> dedup -> skeptical validators -> SPEC -> Planner -> Coder/Evaluator | `.lumeclaw/Security/`, `SecurityScan-*.json`, executive summary |
| `architecture-review` | **11 phases**: Map -> Candidates -> Diagnosis -> Decision Interview -> Spec Gen -> Spec Val -> Spec Enricher -> Planner -> Sprint Val -> Coder -> Evaluator | `ArchitectureMap`, `Candidates`, `Diagnosis`, `Decisions`, `SPEC`, `sprints.json` |
| `bug` | **9 phases**: 3 parallel analyzers (root-cause, git history, adversarial refutation) -> fix SPEC -> Coder/Evaluator | Root-cause bundle & regression-verified fix |

- **`LumeDesign Studio`:** 100% pure-Lume vector studio (`std.gui` / `std.gfx`) with Desktop/Tablet/Mobile viewport switcher, WCAG 2.1 contrast checks (computed purely in Lume), and export to SVG, Netpbm PPM, W3C DTCG JSON tokens, CSS variables, Tailwind v4 tokens, and UI layout specs.
- **UI Sprint Metadata:** Sprints touching UI carry `touchesUI`, `affectedScreenIds`, `affectedComponentIds`, and `designArtifactPath` so coders honor the Design Lock.

---

## 2. Dynamic Workflows & Declarative Recipes (`orchestration/workflows/`)

- **Conversational Dynamic Workflows:** User describes the process in chat; the orchestrator authors the workflow definition, validates it, and launches it in one step (no mandatory manual creation modal).
- **100% Pure Lume Sandbox (`use std/embed`):** Instead of spawning a Node JS VM sandbox, workflow scripts run inside **`std/embed`** (`lsi_new` / `lsi_load` / `lsi_call`) with explicit host API bindings plus hard step and memory limits.
- **Scheduler (`use std/cron`, `use std/tz`):** Native 5-field cron parser and DST-aware next-run scheduling alongside `std/datetime`.
- **Cockpit:** 5 views — `Stream`, `Execution`, `Cost` (`money[USD]`), `Outputs`, `Timeline` — plus human gates, narrator summaries, pause/abort controls, and `pipeline:sprint-round` events.
- **Declarative YAML/JSON Recipes:** Pure-Lume YAML/JSON parser supporting 4 built-in + custom recipes, variable interpolation (`{{workspace}}`, `{{prev.output}}`, `{{steps.<id>.output}}`, `{{vars.*}}`), sequential execution, streaming output, and abort.

---

## 3. Parallel Swarm & Native Kanban (`orchestration/swarm/`, `orchestration/kanban/`)

- **Parallel Swarm:** Multi-agent staged runs with generic roles, worker bridge, aggregation policy, durable `swarm_delivery_outbox` recovery, and `swarm_chat_receipts`. Composer `Swarm` chip triggers orchestrated parallel execution.
- **Native Kanban:** One board per registered repository; card CRUD, attachments (`nosniff` + path guard), event timeline, drag/move actions, and direct orchestrator operation via `lumeclaw-kanban` MCP server (`board_list` zero-arg `_meta` turn binding!).

---

## 4. Memory, Local RAG & Code Intelligence (`intelligence/`)

### Memory (`intelligence/memory/`)
- Markdown core files (`SOUL.md`, `RULES.md`, `USER.md`, `MEMORY.md`, `BOOTSTRAP.md`, `LUMECLAW.md`).
- **Letta `L0`/`L1`/`L2` tiers** (with 50-line L1 guardrail), **Graphiti temporal validity** (`valid_until`, `superseded_by`), **Mem0 atomic deduplication**, `mem-c` exponential decay.
- **Dreaming:** Fail-safe Gate Dreaming on Clear/Compaction (quarantining risky candidates) + opt-in Turn-Based Dreaming (`10..500` turns, default `20`, `REMOVE`/`UPDATE` only).
- **Obsidian Bidirectional Sync:** Preserves `[[wikilinks]]` and `obsidian://` URIs, CRLF normalization, YAML frontmatter quoting, symlink guard, loop-free watcher, `00-Index.md`.
- **Memory Graph (`mgraph`):** Note/relationship vault rendered on the native `Graph` canvas view.

### Local RAG Knowledge Base (`intelligence/knowledge/`)
- AST/Code & Markdown structural chunking, 4-mode upload (`File`, `Folder w/ .gitignore`, `URL w/ SSRF guard`, `Text`).
- Mandatory `ScopeFilter` (`Global` / `Workspace` / `Agent`), Chunk Inspector, clickable `±1` adjacent citation expansion, benchmark runner (`%`, `winner_strategy`).

### Code Intelligence (`intelligence/code-intel/`)
- **Repo-Graph / CodeGraph:** Pure-Lume incremental repository symbol/call graph indexer with turn-budget tracking, staleness detection, cancel/timeout recovery, and `repo-graph` MCP tools.
- **Archmap:** Pure-Lume 15-language structural extractor (replacing tree-sitter WASM with clean recursive/table-driven parsers for TS/JS, Python, Rust, Go, Java, C#, C++, PHP, Ruby, Kotlin, Scala, Dart, Swift, Lume), graph normalization, layer detector, Louvain community clustering, **`use std/rules`** Datalog dependency queries, architecture tour generator, and interactive native graph canvas.
- **Reversa / Ghidra:** Built-in zero-external-dep binary lifter powered directly by Lume's **`lume_reversa_engine.src`** (ELF, PE, Mach-O, WASM -> `LumeMIR`), plus optional external Ghidra CLI bridge with non-blocking async prevalidation.
- **LSP 3.17 Bridge (`intelligence/code-intel/lsp_bridge.src`):** Pure-Lume `Content-Length` framed JSON-RPC 2.0 codec (`initialize`, `textDocument/definition`, `textDocument/references`, `textDocument/hover`), multi-language server resolver (`lume lsp`, `rust-analyzer`, `typescript-language-server`, `pyright-langserver`, `gopls`, `clangd`), and zero-error diagnostics gate feeding **Proof-Carrying Patches** (`verification/patch_certifier.src`). Live stdio wire loop lands post-update.

---

## 5. v6 & v7 Sovereign Cognitive OS (`intelligence/cognitive-os/`)

| Capability | Description & LumeClaw Enhancement |
| :--- | :--- |
| **Unified Autopilot** | Goal -> typed multi-step plan -> supervised execution with streaming events & pause/abort |
| **Event Triggers** | Local event watchers: `git_commit`, `folder_watch`, `meeting_finalized`, `log_pattern`, `omnichannel_keyword` -> `autopilot_goal` / `recipe` / `kanban_card` / `notify` |
| **Flight Recorder & Fork** | Hierarchical span tree (`flight_runs`, `flight_spans`), side-by-side comparison, time-travel fork |
| **Procedural Memory** | "Aprenda Meu Jeito" extracts repeated user corrections into reusable Skill / Workspace Rule candidates |
| **Eval Lab** | Declarative suites (`contains`, `not_contains`, `regex`, `json_valid`, `max_latency_ms`), multi-model runs feeding Auto-Router |
| **Spatial War-Room Canvas** | Native DAG canvas (`prompt`, `agent`, `repo`, `rag`, `browser`, `terminal`, `gate`, `output`), wave execution, remote `mesh/tool-exec` peers w/ Ed25519 receipt verification |
| **Darwin Gödel Engine** | Self-evolution prompt/agent/skill mutation (`yagni-ponytail`, `strict-verification`, `tool-efficiency`, `reasoning-depth`), eval-gated promotion & 1-click rollback |
| **Night Shift (Sleep-Time)** | Background scheduled briefings & repo/memory findings written atomically |
| **Speculative Worktree Racing** | Best-of-N parallel isolated Git worktrees running candidate solutions, scored & 1-click winner adoption/discard |
| **Live Workspace Context** | Auto-assembled briefing combining Night Shift findings + Git/Repo state + opt-in Ambient Recall DVR |
| **Ambient Recall DVR** | Opt-in, 100% local, privacy-first frame/OCR history with search & 1-click wipe (default OFF) |
| **Modular Runtime Packs** | On-demand optional packs (e.g., local Whisper/Piper weights, Ghidra pack, extra fonts) tracked by SHA-256 |
| **Fleet Auto-Calibration** | Closed-loop health monitor (`healthy` / `degraded` / `recommended`), persisted `lastHealth`, 1-click approve/dismiss proposals |
| **RLVR Verified Dataset Collector** | Opt-in (default OFF) mathematical oracle powered by `lume verify` (`check` + `test` + `prove` + `certify` + `0` unsafe lines). Redacts prompts/code via `core/security/redactor.src` before emitting SHA-256-stamped `dataset-rlvr.jsonl` records for sovereign local fine-tuning |

---

## 6. Parity-Closure Modules & Built-In Ecosystem (`orchestration/`, `intelligence/`, `distribution/`, `skills/`)

- **Tool-Script Engine (`orchestration/workflows/tool_script.src`):** Constant-time RPC token check, 7-tool allowlist, and hard bounds (`50` calls, `50 KB` stdout, `10 KB` stderr, `5 MiB` buffer cap) ready for `std/embed`.
- **Enrich Sessions Engine (`orchestration/pipelines/enrich_engine.src`):** Interactive SPEC enrichment phase machine (`discovery -> requirements -> validation -> finalized/aborted`) with proven approval bounds.
- **Unified Autopilot (`intelligence/cognitive-os/autopilot.src`) & Event Triggers (`event_triggers.src`):** Step-bounded, pause/abort-safe plan execution over 6 actions plus cooldown-suppressed triggers (`git_commit`, `folder_watch`, `meeting_finalized`, `log_pattern`, `omnichannel_keyword`).
- **Procedural Memory (`intelligence/memory/procedural_memory.src`):** `"Aprenda Meu Jeito"` threshold gating and terminal promotion (`pending -> approved/rejected`) into Skill or Workspace Rule.
- **Night Shift & Live Workspace Context (`intelligence/cognitive-os/night_shift_live_context.src`):** CPU-gated background execution and bounded briefing assembler (`256..8192` chars, default `2200`, Ambient Recall default OFF).
- **Modular Runtime Packs (`distribution/modular_packs.src`):** `512 MiB` cap, mandatory signature check, and public-only SSRF validation (`lume-design`, `rea-agents`, `codegraph`, `whisper-pack`, `piper-pack`).
- **Canonical Seed Agents & Catalog (`orchestration/agents_catalog.src`):** All `107` OmegaClaw `v7.1.0` seed agents across `17` groups (`INSERT-ONLY` reconciliation), lock-aware agent sync (dry-run only when locked), and `16` curated 1-click catalog IDs.
- **18 Built-In Skills (`skills/`):** All 18 OmegaClaw built-in skills ported read-only into `LUMECLAW` namespace (pure LF, zero Python/JS/TS scripts).
- **Autonomous `HEARTBEAT.md` & Safe Workspace Importer (`intelligence/memory/heartbeat_and_import.src`):** Interval-gated periodic check notifying only when findings `> 0` and quiet mode is OFF, plus path-guarded/redacted importer for `openclaw-workspace` markdown files (strictly blocking `.env`, `auth`, and `.py`).
- **Ticket → Kanban → Worktree Port → PR Bridge (`orchestration/kanban/ticket_pr_bridge.src`):** Allocates collision-free per-worktree dev-server ports (`19000 + slot*10`) and gates PR creation on `card_done`, `patch_certified`, and zero conflicts across GitHub, Linear, Jira, and `@omega` mentions.
