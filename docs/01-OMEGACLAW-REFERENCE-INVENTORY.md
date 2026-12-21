# 01 — OmegaClaw `v7.1.0` Reference Inventory

> Verified read-only snapshot of `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\55 - OMEGACLAW\REFERENCIA\OMEGACLAW-main` (`package.json` version `7.1.0`, schema `v178`, `V7_1_0_DEPLOYED_AND_VERIFIED_TRI_MACHINE`).

This inventory defines the **exact functional parity contract** that **LUMECLAW** must fulfill in 100% Pure Lume.

---

## 1. Release Summary & Key Metrics

| Metric | OmegaClaw `v7.1.0` Value |
| :--- | :--- |
| **Version** | `7.1.0` (`"Sovereign Fleet & Self-Calibrating OS"`) |
| **SQLite Schema Version** | `178` (`127` migration files in `electron/main/db-migrations/`, `112` `CREATE TABLE` definitions extracted) |
| **IPC Handler Files** | `36` files (`34` registering handlers, `644+` `ipcMain.handle` calls in total, `0` `ipcMain.on`) |
| **UI Pages (`src/pages/`)** | `32` pages |
| **Renderer Stores (`src/stores/`)** | `22` Zustand stores |
| **Component Domains (`src/components/`)** | `25` directories |
| **Built-In MCP Servers (`mcp-servers/`)** | `29` servers + `_shared` (`30` directories) |
| **Orchestrator SDKs** | `8` (`claude`, `claude-compat`, `codex`, `omega-sdk`, `kimi`, `grok`, `cursor`, `agy`) |
| **Sub-Agent Runtimes** | `10` (`cloud`, `codex`, `grok`, `cursor`, `agy`, `zai`, `minimax-tp`, `kimi`, `external`, `local`) |
| **Structured Pipelines** | `6` (`development`, `development-v2`, `feature`, `security`, `architecture-review`, `bug`) |
| **v7 Modules (`electron/main/v7/`)** | `14` modules |
| **Release Signing** | Ed25519 `kid 1494178398f756ce` (primary) + `kid d736ad6bd931802b` (legacy); license `kid f57539c84dc7ab0f` |
| **Installers** | Per-User `744,217,415 B` & All-Users `744,225,092 B` + `.blockmap` differential updates |
| **Release Gates** | `10/10` (`scripts/release-gate.js`) + Playwright E2E (`e2e/electron-smoke.spec.ts`) |

---

## 2. All 32 UI Pages (`src/pages/*.tsx`)

Grouped by semantic sidebar categories plus auxiliary views:

| Group | Pages (`src/pages/`) |
| :--- | :--- |
| **Overview / Entry** | `TodayPage.tsx` (`Hoje`), `AuthPage.tsx` (login + 5-option SDK onboarding), `HelpPage.tsx` (`F1` manual) |
| **Operação** | `ChatPage.tsx`, `ArenaPage.tsx`, `KanbanPage.tsx`, `PipelinePage.tsx`, `DynamicWorkflowPage.tsx`, `TasksPage.tsx`, `SchedulerPage.tsx`, `WarRoomPage.tsx`, `CognitiveOsPage.tsx` (incl. 6th tab `Frota & Calibração`) |
| **Inteligência** | `MemoryPage.tsx`, `GraphPage.tsx`, `KnowledgePage.tsx`, `RepositoriesPage.tsx`, `ArchmapPage.tsx`, `MeetingsPage.tsx`, `FlightRecorderPage.tsx`, `EvalLabPage.tsx` |
| **Ferramentas** | `SubAgentsPage.tsx` (incl. `cursor`/`agy` badges), `SkillsPage.tsx`, `MCPServersPage.tsx`, `DesignPage.tsx`, `OpenDesignStudioPage.tsx`, `BrowserAgentPage.tsx`, `A2aFederationPage.tsx` (incl. `allowRemoteTools`) |
| **Sistema** | `UsagePage.tsx` (Codeburn), `VaultPage.tsx`, `PermissionsPage.tsx`, `LogsPage.tsx`, `SettingsPage.tsx` |

Auxiliary desktop shell view: `src/components/common/QuickAskView.tsx` (`Ctrl+Shift+Space`) and `src/components/common/CommandPalette.tsx` (`Ctrl+K`).

---

## 3. All 22 Renderer Stores (`src/stores/*.ts`)

`app-store.ts`, `archmap-store.ts`, `artifact-panel-store.ts`, `auth-store.ts`, `chat-feature-toggles-store.ts`, `chat-layout-store.ts`, `chat-store.ts`, `drive-store.ts`, `dynamic-workflow-store.ts`, `error-toast-store.ts`, `harness-store.ts`, `kanban-store.ts`, `knowledge-store.ts`, `license-store.ts`, `mcp-dist-stale-store.ts`, `open-design-store.ts`, `orchestrator-picker-store.ts`, `pipeline-store.ts`, `renderer-cache-store.ts`, `repo-graph-store.ts`, `terminal-store.ts`, `workspace-store.ts`.

---

## 4. All 25 Component Domains (`src/components/*`)

`agents`, `auth`, `autopilot`, `catalog`, `channels`, `chat`, `common`, `desktop`, `dynamic-workflow`, `graph-view`, `harness`, `kanban`, `mcp-apps`, `memory`, `open-design`, `pipeline`, `recipes`, `scheduler`, `settings`, `skills`, `swarm`, `usage`, `voice`, `workspace`.

---

## 5. All 36 IPC Handler Files (`electron/main/ipc/*.ts`)

Handler counts from direct scan of `ipcMain.handle(` across `electron/main/ipc/*.ts`:

| File | Count | Domain |
| :--- | :---: | :--- |
| `activity.ts` | 1 | Activity feed |
| `agents.ts` | 33 | Sub-agents, sync, MCP status & REA preflight |
| `archmap.ts` | 11 | Archmap graph analysis, tours, estimates |
| `chat-deprecated.ts` | 5 | Legacy chat compatibility aliases |
| `chat.ts` | 23 | Parallel chat lanes, streaming, provider handoff, stop |
| `claude-cli.ts` | 4 | Claude CLI status & auth |
| `codex.ts` | 8 | Codex CLI status, Windows prep, login |
| `context.ts` | 0 | Shared `IpcContext` type definitions |
| `drive.ts` | 6 | Drive lanes & runtime coordination |
| `dynamic-workflow.ts` | 23 | Dynamic workflow authoring, runs, gates, cockpit |
| `enrich.ts` | 11 | Enrich sessions & messages |
| `grok.ts` | 5 | Grok CLI status & config |
| `harness.ts` | 19 | Harness projects, rounds, sprints, evaluator |
| `index.ts` | 0 | `registerAllIpcHandlers` registry |
| `integrations.ts` | 31 | Google Workspace, Telegram, Shopify, ElevenLabs, etc. |
| `kanban.ts` | 16 | Boards, cards, attachments, events, drag/move |
| `kimi.ts` | 4 | Kimi CLI status & auth |
| `knowledge.ts` | 14 | RAG ingestion, chunk inspector, search, benchmarks |
| `licensing.ts` | 7 | ODSI Ed25519 license status, activation, refresh |
| `local-llm.ts` | 3 | Ollama / LM Studio discovery & status |
| `mgraph.ts` | 19 | Memory graph vault, notes, edges, ingest |
| `obsidian.ts` | 6 | Bidirectional Obsidian sync & watcher |
| `open-design.ts` | 26 | OmegaDesign Studio sidecar, lock, export, briefings |
| `pipeline.ts` | 35 | All 6 pipelines, phase runs, reports, reset |
| `repo-graph.ts` | 13 | CodeGraph / repo-graph runs, queries, staleness |
| `scheduler.ts` | 22 | Cron tasks, runs, execution history |
| `settings.ts` | 3 | App settings & model sync triggers |
| `swarm.ts` | 10 | Swarm runs, worker status, delivery, findings |
| `system.ts` | 72 | Health, auto-heal, telemetry, usage limits, Tray/Quick-Ask, Voice, Updater |
| `terminal.ts` | 4 | Integrated PTY tabs (up to 8) |
| `v6.ts` | 56 | Autopilot, Triggers, Flight Recorder, Local AI/OCR/TTS, Desktop UIA, Procedural, Eval Lab, Sandbox |
| `v7.ts` | 51 | War Room, Darwin Gödel, Night Shift, Worktree Race, WebMCP, Ambient Recall, Mesh, Receipts, Calibration, Live Context, Modular Packs, Fleet Updater |
| `wave3.ts` | 24 | Auto-Router, Budget Guard, Arena 2x–4x, Catalog, YAML/JSON Recipes, Adversarial Guard |
| `wave4.ts` | 41 | E2EE Sync, Omnichannel, Web Companion, MCP Apps `ui://`, Visual Browser Agent |
| `wave5.ts` | 21 | Local Meeting Recorder, A2A Protocol |
| `workspace.ts` | 24 | Unified Workspaces, Git Worktrees, Visual Diff, Chat Checkpoints & Rewind |

> Note: `v7.ts` includes dynamic/helper-registered handlers in addition to literal `ipcMain.handle('v7:*')` calls; the canonical total verified by `ipc-channel-list.test.ts` is checked during Phase 2 parity auditing (`0` `ipcMain.on`).

---

## 6. All 30 Built-In MCP Server Directories (`mcp-servers/`)

| Category | Directories |
| :--- | :--- |
| **Shared** | `_shared` |
| **Core Orchestration** | `omegaclaw-agents`, `omegaclaw-dynamic-workflows`, `omegaclaw-kanban`, `omegaclaw-pipeline-control`, `omegaclaw-preview`, `omegaclaw-skills`, `omegaclaw-swarm`, `omegaclaw-telegram`, `omegaclaw-toolscript`, `omegaclaw-user-question` |
| **Memory & Knowledge** | `memory-search`, `knowledge-base`, `graph-search`, `repo-graph`, `local-agents`, `local-llm`, `jev-files`, `skills` |
| **External Integrations** | `google-calendar`, `google-drive`, `google-gmail`, `google-sheets`, `youtube`, `shopify`, `elevenlabs`, `nano-banana`, `excalidraw`, `gateway`, `remote-bridge` |

In **LUMECLAW**, every `omegaclaw-*` server is renamed to `lumeclaw-*` and written 100% in pure Lume.

---

## 7. All 14 `v7` Modules (`electron/main/v7/`)

1. `ambient-recall.ts` — Opt-in 100% local privacy-first Ambient Recall DVR.
2. `atomic-json.ts` — Crash-safe atomic write-tmp + fsync + rename JSON persistence.
3. `auto-calibration.ts` — Closed-loop auto-calibration (`Flight Recorder` -> `Eval Lab` -> `Darwin Gödel` -> `Auto-Router`, `lastHealth` persistence, 1-click approve/dismiss).
4. `darwin-godel-engine.ts` — Self-evolution prompt/agent/skill mutation & eval scoring with rollback.
5. `fleet-updater.ts` — Differential Ed25519/blockmap HTTP `Range 206` fleet updater.
6. `flight-receipts.ts` — Verifiable Ed25519 flight receipt chain & hash verification.
7. `live-workspace-context.ts` — Automatic workspace context briefing (Night Shift + Git/Repo + opt-in Ambient DVR).
8. `modular-runtime-manager.ts` — On-demand modular runtime packs (`open-design`, `rea-agents`, `codegraph`, `cursor-sidecar`).
9. `night-shift-engine.ts` — Sleep-time compute & scheduled background briefings/findings.
10. `tailscale-mesh.ts` — Sovereign Tailscale compute mesh discovery, dispatch & `mesh/tool-exec`.
11. `war-room-engine.ts` — Spatial multi-agent DAG topology runner with wave execution & remote receipt verification.
12. `webmcp-bridge.ts` — WebMCP (`navigator.modelContext`) adapter registry & live discovery.
13. `webmcp-script.ts` — WebMCP tool action step compilation/validation.
14. `worktree-race-engine.ts` — Speculative Best-of-N worktree racing with winner adoption & discard.

---

## 8. Other Key Backend Subdirectories (`electron/main/`)

- `agent-runtime/` (44 modules), `agy-acp/`, `agy-sdk/`, `archmap/` (15-language tree-sitter WASM grammars + analyzer), `claude-compat-sdk/`, `codex-runtime/`, `codex-sdk/`, `cursor-sdk/`, `db/` (`db-accessor`, `sessions-repo`, `settings-repo`, `task-executions-repo`), `dynamic-workflows/` (40 modules), `grok-acp/`, `grok-sdk/`, `kimi-acp/`, `kimi-sdk/`, `licensing/` (6 modules), `local-ipc/`, `memory-pipeline/`, `omega-sdk/`, `open-design/` (24 modules), `pipeline-engine/` (16 modules), `pipeline-shared/`, `rea-native/`, `repo-graph/` (10 modules), `seed-agents/`, `swarm/` (14 modules), `tool-script/`, `utils/`.

---

## 9. Release & Packaging Invariants (`scripts/`, `electron-builder.yml`)

- Key scripts: `assinar-release.mjs`, `audit-bundle-size.mjs`, `build-all-mcps.js`, `build-core-installer.mjs` (`--sign`), `package-npm-distribution.mjs`, `publish-npm-ordered.mjs`, `release-gate.js` (10 gates), `test-all.mjs`, `verificar-lancamento.mjs`.
- In **LUMECLAW**, all Electron/Node/ABI-130/ASAR/NPM packaging constraints vanish because LUMECLAW ships as a pure native Lume binary; Ed25519 signing (`kid 1494178398f756ce`), SHA-256 manifests, differential HTTP `Range 206` updates, and `release:gate` equivalents are re-implemented natively in `distribution/` and `verification/`.

---

## 10. LUMECLAW Backend Parity Closure Status (`117/117` `.src`, 2026-12-21)

All **16 previously uncovered backend capabilities** identified during the deep forensic audit against OmegaClaw `v7.1.0` are now implemented in 100% pure Lume and gated by `verification/phase_parity_complete_gate.src`:
- **Security & Turn Control:** `drive_engine.src`, `capability_gate.src`, `directory_trust.src`, `adversarial_guard.src`, `tool_output_pager.src`.
- **v6/v7 Cognitive OS Engines:** `autopilot.src`, `event_triggers.src`, `procedural_memory.src`, `night_shift_live_context.src`, `modular_packs.src`.
- **Orchestration, Artifacts & Ops:** `tool_script.src`, `enrich_engine.src`, `artifact_engine.src`, `system_health.src`.
- **Ecosystem, Catalog & Skills:** `orchestration/agents_catalog.src` (`107` canonical seed agents across `17` groups with `INSERT-ONLY` reconciliation + `16` curated 1-click catalog items), `protocols/channels/integrations_hub.src` (JEV System-One/`jev-files`, Vision, Cartesia `sonic-3`, VAD, Blotato, Higgsfield, Google Workspace, YouTube, ElevenLabs, Telegram), and **`skills/`** (`18` built-in skills rebranded to `LUMECLAW`, pure LF, zero Python/JS/TS scripts).
- **Remaining (held for next Lume release):** `desktop/gui/` (32 screens + canvases), `desktop/os-bridge/`, live concurrent daemon/SSE/WebSocket/WASM/LSP/MCP loops, installers, and tri-machine verification.
