# 10 — OmegaClaw `v7.1.0` Page-by-Page Forensic Specification & LUMECLAW Gap Audit

> **Last Updated:** 2026-12-22
> **Status:** Historical baseline preserved below + **2026-12-22 Remediation Update**: Waves A–F and `docs/11` P0.1–P0.12 + 2nd-audit 9 defects are implemented and rebuilt into `release/LUMECLAW-Setup-1.0.0.exe` (`4,354,602` B, SHA-256 `bc686fb248917be027d85716cf3463ae7f3ba33714fb563f89dae5885678e049`). Key fixes verified live: single persistent SQLite v178 handle (+ `scheduled_task_meta`), async `std/pty` workers (scan/git/worktree/ambient/A2A/revert/war-room), live `std/pty` streaming for `agy`/`codex`/`kimi-cli`/`grok-cli` (`agy usage --json` live `77%`, `--conversation` arg builder, zero temp files for `agy`), `toggle-lock` always locks, `lc_pol_evaluate` + `lc_pol_is_dangerous_cmd` enforced for ALL tools, Ed25519 receipts over canonical `flight_spans` bytes + `startTimeUnixNano`/`endTimeUnixNano` + OTLP/HTTP push + verifier, real War-Room RAG/gate/worker (`running` until done), and due-cron-evaluated `lumeclaw-daemon.exe`. Remaining honest gaps: `codex`/`kimi-cli`/`grok-cli` emit no token usage; `conversation_id` auto-persistence across restarts is not yet wired in the desktop UI; only `lumeclaw-archmap.exe` is built with `--cert` (`badge: "verified"`); minor Scheduler `id (ex.: sc-101)` placeholder clipping; historical gate scripts still print static `26`/`167`.
> **Reference Source (Read-Only):** `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\55 - OMEGACLAW\REFERENCIA\OMEGACLAW-main` (`32` `.tsx` pages, `73` preload IPC namespaces, `740` exposed methods/events)
> **LUMECLAW Root:** `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\59 - LUMECLAW`
> **Related Docs:** [MASTER_TRACKING.md](../MASTER_TRACKING.md) · [ROADMAP.md](../ROADMAP.md) · [01-OMEGACLAW-REFERENCE-INVENTORY.md](01-OMEGACLAW-REFERENCE-INVENTORY.md)

---

## Legend (LUMECLAW Parity Rating)

- **`REAL`** — Feature works end-to-end against real data, OS APIs, SQLite, or live processes with no fake data.
- **`PARTIAL`** — Real backend primitive or basic CRUD exists, but major interactive UX (modals, tabs, streaming, editing, filters, live events) is missing compared to OmegaClaw `v7.1.0`.
- **`MOCK`** — UI button/card renders text, echoes inputs, runs hardcoded constants, or inserts dummy rows instead of executing the real OmegaClaw workflow.
- **`MISSING`** — Feature, tab, modal, or page does not exist in LUMECLAW Desktop at all.

---

## Part 0 — Brutal Root-Cause Diagnosis: Why LUMECLAW Desktop `v1.0.0` Feels Broken / Like a Mock

### 0.1 Real Performance & Responsiveness Bugs (Why Clicks Feel Dead / Frozen)

1. **Synchronous CLI Discovery Freezes Boot (`3,995 ms` measured):**
   - `lc_desk_init_state()` calls `lc_drv_discover_clis_json()` synchronously on the main Win32 UI thread before the window even opens.
   - Measured on `Dell-G3`: `DISCOVER_CLIS_MS=3995` (~4 seconds blocked spawning `git`, `codex`, `claude`, `agy`, `kimi`, `grok`, `ollama` `--version` sequentially!).
2. **32+ Separate SQLite Open/Apply-Schema/Close Cycles per Boot & Click:**
   - Every single helper in `desktop/gui/desk_theme_and_db.src` calls `lc_db_open(db_path)` -> `PRAGMA journal_mode=WAL; PRAGMA foreign_keys=ON; PRAGMA busy_timeout=5000;` -> `lc_db_apply_schema(o.db)` (re-executing DDL for all 37 tables!) -> query -> `sqlite_close(o.db)`.
   - `lc_desk_init_state()` executes ~30+ consecutive open/DDL/close cycles synchronously on startup (`HEADLESS_MS=4746` ms even with `:memory:`!).
   - Every button click in `lc_desk_handle_action()` repeats the same full open/DDL/close storm on the main Win32 message thread, stalling `PeekMessageW` / `uikit_run`.
3. **Synchronous Network / ConPTY / Git / Repo-Scan Calls Block the Win32 Event Loop:**
   - `uikit_run()` (`C:\Lume\compiler\stage1\uikit.src`) runs a single-threaded event loop (`uk_events -> uk_step -> uk_flush -> wait`).
   - Clicking `Ollama Live`, `A2A Descobrir`, `A2A Enviar Task`, `Browser Fetch`, `ConPTY`, `Git Diff`, or `Night Shift` executes blocking I/O (up to `12,000 ms` timeout on HTTP!) right inside `lc_desk_update()`, completely freezing window repaints, hover, scrolling, and mouse clicks until it returns.
4. **No Streaming / No Incremental State:**
   - Zero `ui_tick` / background worker handle / event-channel integration exists in `lumeclaw_desktop.src` — even though `uikit` supports `handles` in `MsgWaitForMultipleObjectsEx`.
5. **Note on `uidraw_win.src` Mouse Event Wiring (Toolchain Verification):**
   - Verified `C:\Lume\compiler\stage1\uidraw_win.src` handles `WM_LBUTTONDOWN` (`513`), `WM_LBUTTONUP` (`514`), `WM_RBUTTONDOWN`/`UP` (`516`/`517`), `WM_MOUSEWHEEL` (`522`), `WM_MOUSEMOVE` (`512`) and `uikit.src` runs `uk_down` -> `uk_release` -> `uk_clicks`.
   - So raw Win32 clicks DO work when the UI thread is not blocked — the app feels "nothing clicks" primarily because (a) the main thread is stalled by synchronous DB/CLI/HTTP calls, AND (b) most buttons produce trivial static text changes instead of real interactive dialogs, streams, drawers, or results.
6. **Zero Installed Copy Check Note:**
   - Previously `LUMECLAW` was tested in `%TEMP%\lumeclaw_e2e_install` and uninstalled; Ricardo may have launched `build/lumeclaw-desktop.exe` or an older installed copy. Disk DB `%LOCALAPPDATA%\LUMECLAW\lumeclaw.db` exists (`331,776` B, `schema_version: 178`, `37` tables).

### 0.2 Every Explicit `MOCK` / Toy Behavior Inside Current LUMECLAW Desktop

| Area | Current Behavior in `desktop/gui/*.src` & `lumeclaw_desktop.src` | Rating |
| :--- | :--- | :--- |
| **Chat `"Local"` backend** | Appends literal `"Persistido em SQLite v178 (desktop-lane-1, tape #N)."` instead of running an AI or saying no provider is configured. | **`MOCK`** |
| **Chat `"CLI"` backend** | Only runs `--version` probe and echoes `"[CLI 'x' detectado: ...] Prompt registrado: <prompt>"`. **Never sends prompt to Codex/Claude/Kimi/Grok!** | **`MOCK`** |
| **Chat `"Ollama"` backend** | Calls blocking `POST /api/chat` (`stream: false`, 12s UI freeze); no model list fetch, no streaming deltas, no abort/stop button, no tool calls. | **`PARTIAL`** |
| **Chat Slash Commands** | `/help`, `/diff`, `/arena`, `/meetings`, `/health`, `/checkpoint` only jump to pages (no inline clear/picker, no keyboard autocomplete). | **`PARTIAL`** |
| **Arena 2x-4x** | `"Iniciar Batalha"` prints hardcoded `"[Codex / arena.src]..."` and `"[Claude / arena.src] Pronto para revisao profunda."` — **ZERO parallel LLM calls, zero streaming, zero abort, zero history list, zero copy/continue-in-chat.** | **`MOCK`** |
| **Cognitive OS v7 — Darwin-Gödel** | `"Simular Promocao (80% -> 86%)"` and `"Testar Regressao (80% -> 75%)"` call `lc_dg_should_promote(80, 86, 5)` on **hardcoded integers**! Zero real eval suite execution, zero prompt mutation, zero diff, zero promote to DB/SKILL.md. | **`MOCK`** |
| **Cognitive OS v7 — Worktree Race** | `"Avaliar Corrida (A vs B)"` calls `lc_race_pick_winner(1, 88, 0, 99)` on **hardcoded integers**! Zero git worktrees, zero parallel agents, zero verifyCommand, zero merge winner. | **`MOCK`** |
| **Cognitive OS v7 — Auto-Calibração** | Calls `lc_cal_classify_health(0, 42)` and `lc_cal_transition_proposal(PropPending, 1)` on **hardcoded constants**! Zero real telemetry aggregation, zero policy mutation. | **`MOCK`** |
| **Cognitive OS v7 — Ambient DVR** | Only toggles a boolean string `"ambient_recall"` in SQLite. Zero screen capture, zero WinRT OCR, zero redaction, zero timeline slider, zero search. | **`MISSING`** |
| **Cognitive OS v7 — Mesh & Ed25519 / Frota** | Tabs do not even exist in `views_intel.src`. | **`MISSING`** |
| **Codeburn / Usage** | Has fake `+ Codex $0.05`, `+ Claude $0.03`, `+ Gemini $0.02` buttons inserting hardcoded dollar amounts instead of reading real Codeburn/CLI token logs or real turn usage. Missing 5 periods, Optimize tab, Compare tab, Xterm TUI. | **`MOCK`** |
| **Pipeline** | Only inserts a dummy row `(id, name, 'running')` and increments `pipe_round_num` in `harness_rounds`. **Zero wizard, zero actual AI phase runner, zero sprints, zero Coder/Evaluator streams, zero 7-auditor security panel, zero 3-analyst bug panel, zero document preview, zero metrics report, zero reset/delete, zero Drive controls.** | **`MOCK`** |
| **Dynamic Workflows & Recipes** | Only inserts dummy rows into `dynamic_workflow_definitions` and `dynamic_workflow_runs` with hardcoded `"completed"`. **Zero YAML/JSON editor/validator, zero sequential step runner, zero DAG cockpit, zero gate approvals, zero abort/resume/reopen.** | **`MOCK`** |
| **Meetings** | No mic recording (`MediaRecorder` / WASAPI capture), no audio file import, no Whisper/OpenAI/Groq transcription, no AI minutes extraction, no action items editor, no 1-click publish to `MEMORY.md` / Knowledge / Kanban. Just a single text input saved to `activity_log`. | **`MOCK`** |
| **Kanban** | Only 1 board (`main`), no board selector/create/delete, no filters/search/archived, no `CardModal` (cannot edit title/desc/priority/severity/dates/commit/sections/attachments/history), no Deliver button, no inline card rename. | **`PARTIAL`** |
| **Tasks (`TasksPage`)** | Page does not exist at all. | **`MISSING`** |
| **Scheduler** | Only saves a cron string (`"0 9 * * 1-5"`) with hardcoded `"Cron #N"`. No prompt, no subagent picker, no local-time/weekday builder, no pause/resume/edit/delete, no run history/review, no Agenda Kanban/Calendar, no scheduled sessions transcript rail. | **`MOCK`** |
| **SubAgentes** | Only shows a static count string (`"swarm: 15 | library: 19..."`) and a single Name input inserting into `agents`. **Cannot browse, search, filter, enable/disable, edit, or delete ANY of the 107 seed agents!** No `AgentFormModal` (8 runtimes), no `SyncAgentsModal`, no `AcpRegistryPanel`. | **`MOCK`** |
| **Skills** | Read-only viewer of 18 `SKILL.md` files from disk. Cannot create, edit, raw-edit with live preview, delete, group by category, open `OneClickCatalogModal`, or launch `Criar com Assistente`. | **`PARTIAL`** |
| **Knowledge (RAG)** | Only does raw SQL `LIKE '%query%'` on `knowledge_chunks`. No file upload (PDF/DOCX/XLSX/MD/image OCR), no folder `.gitignore` ingestion, no URL SSRF ingestion, no chunking strategies, no embeddings/vector cosine/RRF/HyDE, no `ChunkInspectorModal`, no Benchmark tab, no per-agent config tab. | **`PARTIAL`** |
| **Memory (Cérebro)** | Missing 7 of 8 tabs (`Soul`, `User`, `Regras`, `Memória L1`, `Resumos`, `Dreaming`, `Obsidian Sync`). Only inserts/filters raw text rows in `semantic_memories` (no supersede, no Mem0 dedup, no reindex, no MarkdownEditor). | **`MOCK`/`PARTIAL`** |
| **Graph (`GraphPage`)** | Does not exist. | **`MISSING`** |
| **Repositories** | No multi-repo registry, no CodeGraph index/update/cancel, no SavingsMetricsCard, no WorkspaceSandboxCard (4 profiles + Docker/WSL), no ArchmapGenerateModal. Uses a single text box running `repo_scanner_engine` or `git diff`. | **`PARTIAL`** |
| **ArchMap** | Static hardcoded 8-node canvas (`gui`, `ipc`, `prov`, ...). Does NOT render real scanned repository graph, no ELK layout, no Louvain communities, no layer drill-down, no fuzzy/semantic search, no PathFinder, no FileExplorer, no CodeViewer, no staleness banner. | **`MOCK`** |
| **War-Room Canvas** | Static hardcoded 8-node canvas. Cannot add/remove/drag nodes, cannot connect edges, cannot edit node config/prompt/target/peer, cannot save/load topologies, **cannot execute Kahn DAG waves.** | **`MOCK`** |
| **A2A Federation** | Cannot start/stop/configure local A2A HTTP server from GUI, no exposed agents picker, no token reveal/copy/rotate, no QR code, no peer registry list/delete, no task history table. Only 2 raw HTTP probe buttons (`18130`). | **`PARTIAL`** |
| **Flight Recorder** | Only inserts dummy row `"desktop-trace-N"` and prints raw SQL text. No real run detail, no latency waterfall spans, no expandable attributes, no Ed25519 seal/verify, no OTLP export/push, no Time-Travel Fork + diff viewer. | **`MOCK`** |
| **Eval Lab** | Only inserts empty `eval_suites` row `"{}"`. Cannot run suites, no 3 built-in suites, no multi-model/LLM judge execution, no Empirical Auto-Router leaderboard, no Procedural Memory candidates/promote/workspace rules. (Policy/Taint testers are real pure-Lume checks, but disconnected from real chat turns.) | **`MOCK`/`PARTIAL`** |
| **MCP Servers** | Read-only JSON-RPC test button against 18 hardcoded built-in handlers. **Cannot add/edit/delete/toggle/restart custom MCP servers**, no JSON paste import, no env vars -> Vault, no Streamable HTTP/PKCE OAuth flow, no SDK servers list, no REA/Ghidra native block, no `OneClickCatalogModal`. | **`PARTIAL`** |
| **Browser & MCP Apps** | No embedded browser viewport, no persistent profiles, no Back/Forward/Reload, no DOM snapshot, no autonomous visual goal loop, no WebMCP tools/adapters, no `ui://` iframe host, no Desktop UIA Automation tab/Panic shortcut. Only 1 URL SSRF check + 1 `GET` tag-strip + 1 static JSON projection. | **`MOCK`/`PARTIAL`** |
| **LumeDesign Studio** | Only 5 static color swatches + static CSS/DTCG text boxes. No OmegaDesign session config, no sidecar studio view, no locked snapshot viewer (Desktop/Tablet/Mobile), no WCAG 2.1 contrast checker, no React TSX/Tailwind v4 export, no `DESBLOQUEAR DESIGN` escape hatch. | **`MOCK`** |
| **Vault** | Saves `sha256:...` metadata string into SQLite `settings` table (**discards the actual secret!**). So NO provider, MCP, Telegram, or Google integration can ever use saved keys! Missing real Keychain/DPAPI encryption, missing built-in entry catalog, missing `Testar conexao`, missing agent impact check, missing security hygiene audit. | **`MOCK`** |
| **Permissions** | Page/tab does not exist at all (`Bypass total` + 12 tool switches). | **`MISSING`** |
| **Logs** | Only shows raw text of `audit_log` + 1 manual Prometheus snapshot button. No live streaming, no source/level/module/search filters, no expandable JSON rows, no CSV/JSON export, no Sistema tab, no Pause/open log file. | **`PARTIAL`** |
| **Settings** | Missing **90%+** of real OmegaClaw `SettingsPage`! Only has Ollama URL/model, 1 SDK dropdown, static Companion text, Kill Switch toggle, and a hardcoded E2EE roundtrip button (`"desk-alice"`/`"desk-bob"`). Missing External Providers (12), Compaction, Jev (3), Swarm, Vision, Router/Budget/Adversarial Guard, npm Updater, E2EE Sync Server/Peers/QR, Voice/Cartesia/ElevenLabs, Google OAuth, Sovereign Offline (OCR/TTS/Models), Dreaming, System toggles, Factory Reset, License tab, Permissions tab, Channels tab (Telegram/Discord/Slack/WhatsApp/Companion), Diagnostics/Auto-Heal tab. | **`MOCK`/`PARTIAL`** |
| **Auth & Onboarding** | No real password setup/login (bcrypt), no TOTP 2FA, no DPAPI device unlock, no 5-SDK onboarding wizard. Lock modal uses plain numeric PIN (`1234`) in SQLite `settings` with a **`"Desbloquear Direto"` bypass button right next to it!** | **`MOCK`** |

---

## Part 1 — Shell, Navigation, Auth, Quick-Ask & Preload IPC Surface

### 1.1 `src/App.tsx` (Shell & Global Hosts)
- **Guards:** `MissingPreloadScreen` -> `window.location.reload()`; `?window=quick-ask` renders `QuickAskView`; auth gates (`isLoading`, `isFirstRun` -> `AuthPage setup`, `!isAuthenticated` -> `AuthPage login`, `!orchestratorSetupCompleted` -> `AuthPage continue-sdk`).
- **Layout:** Left `<Sidebar />`, center `<main>` with `<LicenseGateBanner />`, `<PageErrorBoundary><Suspense>{pageContent}</Suspense></PageErrorBoundary>` (28 page cases), persistent `<TerminalDock visible={currentPage === 'chat'} />`.
- **Global Modals/Overlays (with `nativeOverlayLock` suspension for embedded WebViews):** `ConfirmDialog` (`chat:confirm-response`), `AskQuestionDialog` (`chat:ask-response`), `LaneClearDialog` (`chat:clear`), `LiveVoiceModalHost` (`omegaclaw:open-live-voice`), `CommandPalette`, `ErrorToastHost`, `CodexAuthRequiredModal`, `LicenseQuickModal`.
- **Boot Listeners:** `auth:locked`, `onboarding:is-completed`, `pipeline/drive/dynamicWorkflow/mcpDistStale/workspace/license` store inits, `chat:stream`, `chat:confirm-request`, `chat:ask-question`, `compaction:active`, `chat:session-updated`, `chat:sessions-updated`, `desktop:quick-ask-dispatch`, `desktop:navigate`.
- **Global Hotkeys:** `Ctrl/Cmd+L` -> `auth:lock-manual`; `F1` or `Ctrl/Cmd+/` -> `help`.
- **LUMECLAW Status:** **`PARTIAL`** (missing auth gate, license gate, Confirm/Ask/LaneClear dialogs, LiveVoiceModal, native overlay lock, session/stream listeners).

### 1.2 `Sidebar.tsx`
- **Width:** `w-56` expanded <-> `w-16` collapsed (`transition-all`).
- **Top Stack:** `Novo Chat` (`chat:create-session` or opens empty lane / `LaneClearDialog`), `Buscar... Ctrl+K`, **`WorkspaceSwitcher` popover** (`workspace:list`, `workspace:set-active`, `workspace:add` via `dialog:open-directory`, `workspace:remove` w/ inline confirm, git branch pill).
- **Nav Groups (`localStorage` persisted):** Pinned Group (hover pin icon on every item) + 4 collapsible groups (`Operação 6`, `Inteligência 11`, `Ferramentas 5`, `Sistema 4`). Combined `scheduler + tasks` pending badge polled every 30s (`scheduler:pending-count`, `tasks:pending-due-count`).
- **Chat-Only Sessions Section:** Open **Lanes 1–4** (streaming dot, title, model, Clear button w/ drive confirmation, queued-clear cancel, interrupted-clear redo, stale warning), **Conversas recentes** (max 20, archive/delete), **Telegram** sessions (max 10, `TG` badge).
- **Footer:** `BootInstallIndicator` (`open-design:boot-install-*`), version pill (`app:get-version`), `"OmegaLabs"`, Help (`F1`), Lock (`Ctrl+L`), `SidebarLicenseBadge`.
- **LUMECLAW Status:** **`PARTIAL`** (has 26 nav buttons + collapsible groups + simple `L1/L2/L3` buttons; **missing** pinned pages, `WorkspaceSwitcher` popover, real session list, Telegram list, streaming dots, badge polling, footer license/boot indicators).

### 1.3 `CommandPalette.tsx`
- Triggered by `Ctrl/Cmd+K`. Accent-insensitive (`NFD`) multi-term search, `ArrowUp`/`ArrowDown`/`Enter`/`Escape`.
- Dynamic groups: Ações rápidas (22 actions), Navegação (22 pages), Workspaces, Chats & Lanes, Pipelines (up to 10), Skills (lazy `skills:list` -> inserts `/name`), SubAgentes (lazy `agents:list`).
- **LUMECLAW Status:** **`PARTIAL`** (only filters 26 static page labels — missing workspaces, chats, pipelines, skills, agents, quick actions, keyboard arrow navigation).

### 1.4 `QuickAskView.tsx`
- Separate frameless always-on-top `640x235` window (`Ctrl+Shift+Space`), clipboard preview & attach toggle (up to 4,000 chars), dispatches directly to main Chat (`desktop:submit-quick-ask` -> `desktop:quick-ask-dispatch`).
- **LUMECLAW Status:** **`MOCK`** (in-app modal only, no standalone window, no global hotkey, no clipboard attach).

### 1.5 `AuthPage.tsx` (`setup` | `login` | `continue-sdk`)
- **Login:** Password (bcrypt cost 12 in SQLite `auth`), optional 2FA TOTP (HMAC-SHA1, DPAPI-sealed secret), `"Manter desbloqueado neste PC"` (Windows DPAPI `device-unlock.enc`).
- **Setup Wizard:** Step 1 Password -> Step 2 `SdkChoiceStep` (5 cards: `codex`, `claude-compat`, `omega-sdk`, `claude-anthropic`, `skip`) -> Step 3 API key / `CodexConfigPanel` / `ClaudeCompatConfigPanel` / `OmegaSdkConfigPanel` (`ollama`/`lmstudio`/`openai-compatible`/`vertex-ai`).
- **Lock:** `auth:lock-manual` sets in-memory lock flag, clears `session_token`, hides Quick-Ask.
- **LUMECLAW Status:** **`MOCK`** (no login/setup wizard, no bcrypt/TOTP/DPAPI, bypass button on Lock modal).

### 1.6 Complete OmegaClaw Preload IPC Surface (`electron/preload/index.ts`)
- **73 top-level namespaces**, **740 methods/event subscribers**:
  `app (2)`, `updater (4)`, `license (9)`, `swarm (11)`, `chat (26)`, `activity (1)`, `agents (6)`, `skills (6)`, `mcp (24)`, `scheduler (15)`, `tasks (7)`, `memory (13)`, `dreaming (3)`, `obsidian (7)`, `logs (6)`, `usage (2)`, `tools (7)`, `settings (3)`, `auth (11)`, `desktop (6)`, `codeburn (8)`, `soul (2)`, `user (2)`, `rules (4)`, `onboarding (3)`, `vault (7)`, `jev (3)`, `higgsfield (3)`, `provider (8)`, `image (2)`, `voice (7)`, `channels (6)`, `google (4)`, `ollama (2)`, `knowledge (16)`, `harness (26)`, `mgraph (22)`, `shell (4)`, `system (6)`, `artifact (2)`, `utils (1)`, `enrich (14)`, `pipeline (55)`, `dialog (2)`, `codex (11)`, `kimi (4)`, `grok (5)`, `terminal (6)`, `claudeCli (4)`, `openDesign (26)`, `pricing (1)`, `drive (7)`, `repoGraph (14)`, `archmap (12)`, `kanban (17)`, `dynamicWorkflow (24)`, `workspace (9)`, `worktree (12)`, `checkpoints (5)`, `router (7)`, `arena (6)`, `catalog (3)`, `recipes (8)`, `guard (4)`, `sync (12)`, `omnichannel (7)`, `companion (4)`, `mcpApps (5)`, `browserAgent (15)`, `meetings (10)`, `a2a (11)`, `v6 (62)`, `v7 (51)`.

---

## Part 2 — Operação Pages (7 Pages, Item-by-Item)

### 1. `TodayPage.tsx` (`today` / `hoje`) — LUMECLAW: **`PARTIAL`**
- **Header:** Dynamic greeting (`Bom dia`/`Boa tarde`/`Boa noite`), Budget pill (links to `settings:orquestrador`), quick actions (`Arena 2x-4x`, `Browser & Apps`, `Reuniões`, `Voz Hands-Free`, `Federação A2A`, `Buscar Ctrl+K`, `Quick-Ask`, `Refresh`, `Novo Chat`).
- **Workspace Strip:** Active workspace name, `gitBranch`, `dirtyFileCount`, `<select>` switcher (`workspace:set-active`), `"Pasta"` (`dialog:open-directory` + `workspace:add`), `"Diff Visual"` (`chat` + drawer), `"Abrir Chat"`.
- **4 KPI Cards:** `IAs Conectadas` (`usage:provider-limits`, 4m cache), `Codeburn Hoje` (`codeburn:report`, 5m cache), `Pipelines` (`pipeline:list-projects`, running/paused vs total), `Agenda & Kanban` (`kanban:list-boards` + `scheduler:list`).
- **Night Shift Card:** Latest briefing (`v7:night-shift-list-briefings(1)`), `"Rodar agora"` (`v7:night-shift-run-now('manual')`), `"Abrir Cognitive OS"`.
- **Embedded Panels:**
  - `AutopilotCommandBar`: Goal input + 3 presets -> `v6:autopilot-plan` -> `"Executar Autopilot"` (`v6:autopilot-run`) / `"Abortar"` (`v6:autopilot-abort`), live `v6:autopilot-event` step tracker, `"Histórico (N)"` (`v6:autopilot-list-runs`).
  - `SystemHealthCard`: `system:health-snapshot`, Auto-Heal buttons (`system:auto-heal`), deep links.
  - `EventTriggersPanel`: CRUD triggers (`git_commit`, `folder_watch`, `meeting_finalized`, `log_pattern`, `omnichannel_keyword`) -> `v6:triggers-{list,list-runs,save,test,toggle,delete}` + live `v6:trigger-fired`.
- **LUMECLAW Gap:** Missing Budget pill, workspace switcher dropdown/branch/dirty count, live `usage:provider-limits`, real Codeburn cost, Autopilot plan/step runner, `SystemHealthCard` Auto-Heal, `EventTriggersPanel`, Live Voice modal.

### 2. `ChatPage.tsx` (`chat`) — LUMECLAW: **`PARTIAL` / `MOCK`**
- **Top Strips:** `WorkflowChatStrip`; `WorkspaceChatBar` (`workspace:check-trust` untrusted banner + `"Confiar nesta pasta"`, isolated Worktree badge, `"Isolar Worktree"` [`worktree:create-session`], `"Diff Visual"`, `"Checkpoints"`, `"+ Salvar ponto"`); `Grade 2×2` toggle (`MissionControlGrid` w/ 4 lanes, stop/clear/focus); Onboarding banner (10-message goal -> `onboarding:mark-completed`).
- **Thread & Side Rails:** Message list (`MessageBubble`, interleaved `StreamTimeline`, `AskQuestionInline`, `ArtifactRenderer`, hover `"Rewind"`, `onFork`, `onEditResend`, `onA2uiAction`, auto-pin scroll + `"↓ Voltar ao fim"`). `ArtifactPanel` (sandboxed HTML iframe w/ `postMessage` state persistence, fullscreen/minimize/open-in-browser). `ActivityPanel` (`UsageLimitsCard`, active workflows/pipelines/swarm, per-turn tool/subagent tree w/ live 1s clock).
- **Drawers:** `VisualDiffDrawer` (Unified/Split, merge/discard worktree, per-file Accept/Revert, per-hunk Revert, subagent worktrees); `CheckpointsDrawer` (create manual, delete, rewind `both`/`chat-only`/`code-only`).
- **Voice:** `VoiceRecorder` (`Alt+M`, `MediaRecorder` -> `voice:transcribe` w/ Whisper/OpenAI/Groq/browser fallback); `VoiceConversationPanel` (`VoiceOrb` + barge-in); `LiveVoiceModal` (16kHz PCM16 VAD + WinRT OCR + SAPI/Piper TTS).
- **Composer & Toolbar:** Drag/drop + paste images (<=20MB thumbnails); `TokenCounter` (tokens, cost, context bar, compact); `InlineDiffCard` (polls `worktree:diff` 15s); `RepoSelectorControl` (`repo-graph:*`); `SlashCommandPicker` (`/help`, `/clear`, `/diff`, `/checkpoint`, `/arena`, `/meetings`, `/health`); `ChatModeSelector` (`code`, `plan`, `debug`, `review`, `ask`); `Ignorar permissões` toggle (`tools:set-bypass`); `Telegram Armed` toggle; `RepoGraphBadge`; `ChatCapabilityToggles` (`swarm`, `pipelineControl`, `dynamicWorkflows`); Queue counter; `EffortPill`; **`ProviderModelPicker`** (favorites, search, live statuses, `Ctrl+1..9`, locked-provider handoff); `MachineTelemetryBar` (2.5s poll).
- **TerminalDock (`App.tsx`):** Drag-resizable, up to 8 PTY tabs (`terminal:{open,write,resize,close,data,exit}` + `xterm`).
- **LUMECLAW Gap:** `"Local"` and `"CLI"` backends are **MOCK**; no real streaming, no stop/abort, no queue, no `ProviderModelPicker`, no `EffortPill`, no `ActivityPanel`, no `ArtifactPanel`, no `MissionControlGrid`, no `VisualDiffDrawer` revert/merge/hunk, no `CheckpointsDrawer` rewind, no voice dictation/TTS, no image attachments, no `MachineTelemetryBar`, single non-interactive ConPTY dock instead of 8 live PTY tabs.

### 3. `MeetingsPage.tsx` (`meetings`) — LUMECLAW: **`MOCK`**
- **Left Rail:** Saved meetings list (`meetings:list`), `"Nova"` (`meetings:create`), inline Delete confirm (`meetings:delete`).
- **Editor Top Bar:** Title, Language (`pt`/`en`/`es`/`auto`), **`Gravar Reunião` / `Parar (MM:SS)`** (Web Speech API or `MediaRecorder` -> `meetings:transcribe-audio` w/ retry button on failure), **`Importar Áudio`** (`meetings:import-audio`), **`Extrair Ata & Tarefas`** (`meetings:extract-insights`, real LLM JSON or heuristic fallback + emits `meeting_finalized`).
- **Body:** Transcript textarea (`Salvar rascunho`); `Resumo & Decisões` (summary, decisions, keyPoints); `Ações & Tarefas` editor (`done`, `title`, `priority`, `type`, `owner`, `kanbanCardRef`, `+ Ação`, delete).
- **Publish Bar:** `"Publicar Agora"` (`meetings:publish`) -> writes `.md`, updates `MEMORY.md` (`<!-- omegaclaw-meeting:... -->`), creates `kanban_cards`, ingests into `knowledge_sources`.
- **SQLite Table:** `meeting_notes`.
- **LUMECLAW Gap:** Zero audio capture, zero import, zero transcription, zero extraction, zero action-item editor, zero publishing.

### 4. `PipelinePage.tsx` (`pipeline`) — LUMECLAW: **`MOCK`**
- **Project List View:** Workspace filter toggle (`Apenas este Workspace` / `Todos`), `Como funciona` guide, `+ Novo Pipeline` (`NewPipelineModal` 3-step wizard: 6 types, metadata + folder picker, entry phase), `PipelineProjectCard` (status, progress, cost, delete, `HandoffButton` on done).
- **Active Project View:** Route hijacks to `OpenDesignStudioPage` (dev-v2 phase 5) & `LockedDesignViewer`; `CodexWindowsHealthBanner` + `CodexWindowsPrepDialog`; `PipelineProgressBar` (reset phase hover icon + cost/token tooltips); `SprintListBar` (`S1..Sn` + reset sprint); Header tabs (`Chat`, `Sprints`, `Métricas`) + `DriveControls` (`Resume`, `Stop`, `Assumir` w/ lane picker) + `Pause`/`Resume`; **`PipelineMetricsReport`** (charts, sprint/agent/runtime breakdowns, Smoke Test); **`SprintExecutionView`** (Coder/Evaluator/Metrics tabs, `PersistedRoundPanel`, `LiveStreamPanel`, `VerdictOverlay`); **`Security` phase 1 `RepoProfilerView`** + **phase 2 `AuditMultiPanelView` (7 parallel auditors)**; **`Bug` phase 2 `BugAnalysisMultiPanelView` (3 parallel analysts)**; **`ArchitectureReviewSplitView`**; **`DocumentPreview`** (MD/JSON/HTML/ZIP); `PhaseActionButtons` (`MaxLoopsPaused`, `DevConfirmation`, `BugGate`, `Approval`); `ResetConfirmDialog`; `RepoGraphConsentDialog`.
- **SQLite Tables:** `harness_projects`, `harness_sprints`, `harness_rounds`, `pipeline_phase_metrics`, `pipeline_messages`, `security_agent_status`, `bug_analysis_agent_status`, `codex_windows_prep_consent`.
- **LUMECLAW Gap:** Only inserts a dummy name into `harness_projects` and increments an integer counter. Zero real pipeline execution.

### 5. `DynamicWorkflowPage.tsx` (`dynamic-workflow`) — LUMECLAW: **`MOCK`**
- **2 Tabs:** `Workflows Dinâmicos` (`runs`) and `Receitas YAML/JSON` (`recipes`).
- **Recipes Tab (`WorkflowRecipesPanel`):** Import `.yaml/.yml/.json`, `+ Nova`, `Nativa`/`Custom` list + recent runs, form mode (dynamic `variables` + steps preview) OR YAML/JSON editor (`Validar`, `Salvar como Custom`), `Executar Receita` (`recipes:run`, live `recipes:stream`), `Parar` (`recipes:abort`), copy output.
- **Active Run Cockpit:** Status actions (`Iniciar`, `Parar`, `Retomar`, `Reabrir`, `Resolver com agente`, `Abortar`), banners (`gate-pending-banner`, `info-block-banner`, `question-pending-banner` inline reply, `RecoveryBanner` w/ `Agendar retomada` 5m countdown, `Trocar agente`, `Resetar node/rodada`), `WorkflowHandoffView` (on done), `WorkflowCockpitRail` (phase/cost/time/tokens/narration/gates/parallel agents/changed files), 5 lazy tabs (`Stream`, `Execução`, `Custo`, `Saídas` [files/commits/bundle/artifacts], `Linha do tempo`), `DynamicWorkflowGateModal` (`Aprovar`/`Rejeitar`/`Voltar pro planner`).
- **SQLite Tables:** `dynamic_workflow_definitions`, `dynamic_workflow_runs`, `dynamic_workflow_nodes`, `dynamic_workflow_node_runs`, `dynamic_workflow_events`, `dynamic_workflow_messages`, `dynamic_workflow_artifacts`, `dynamic_workflow_gate_decisions`, `dynamic_workflow_sprints`, `dynamic_workflow_journal`, `workflow_recipes`, `recipe_runs`.
- **LUMECLAW Gap:** Only inserts dummy definition & `"completed"` run rows. Zero recipes editor, zero runner, zero cockpit, zero gates.

### 6. `KanbanPage.tsx` (`kanban`) — LUMECLAW: **`PARTIAL`**
- **Header:** Board `<select>` (`prefix · name`), bound repo path, `Deletar quadro` (`DeleteBoardModal` typed prefix), `+ Novo quadro` (`NewBoardModal` linked to repo), `+ Novo card` (`NewCardModal` w/ type), Workspace sync banner (`Ir para este quadro`).
- **Filters:** Search (`id`/`título`/`problema`/`corpo`), `Tipo`, `Prioridade`, `Severidade`, `Limpar`, `mostrar arquivados`.
- **4-Col D&D Board:** `Backlog`, `Desenvolvimento`, `Testes`, `Done` (priority-sorted cards w/ overdue flag, attachment count, commit checkmark).
- **`CardModal`:** Inline edit fields (`title`, `type`, `priority`, `complexity`, `severity`, `startDate`, `dueDate`, `commit/PR`, `doc ref`), 5 editable Markdown sections (`Problema`, `Critério de aceite`, `Reprodução`, `Testes de aceite`, `Corpo`), **Attachments** (`+ Anexar`, `AttachmentViewer` for images/PDF/code/text, remove), **Histórico** audit timeline, Footer (`Mover` w/ reason, `Entregar` w/ commit -> moves to `Testes`, `Arquivar`/`Desarquivar`, `Deletar`).
- **Live Push:** `kanban:changed` syncs user & AI agent edits in real time.
- **SQLite Tables:** `kanban_boards`, `kanban_cards`, `kanban_card_events`, `kanban_card_attachments`.
- **LUMECLAW Gap:** Only 1 hardcoded board (`main`), no filters, no archived, no `CardModal` / section editing / attachments / history / Deliver / board CRUD.

### 7. `TasksPage.tsx` (`tasks`, also tab 3 of `SchedulerPage`) — LUMECLAW: **`MISSING`**
- Personal tasks manager with 4 filter chips (`Status`, `Categoria`, `Prioridade`, `Período`), 2-column board (`A Fazer` / `Concluído`), quick-toggle checkbox, `TaskFormModal` (inline `+ Nova categoria`), `TaskDetailPopup` (dirty-diff save, `doneComment`, timestamps, reopen, 2-step delete). SQLite table `tasks`.

---

## Part 3 — Inteligência Pages (11 Pages, Item-by-Item)

### 8. `ArenaPage.tsx` (`arena`) — LUMECLAW: **`MOCK`**
- 2–4 model `<select>` slots (costTier badge, add/remove slot), toggleable System Prompt, prompt composer (`Ctrl+Enter`), **`Comparar (Nx)`** (`arena:start` — **concurrent `Promise.allSettled` + live token streaming `arena:stream`**), **`Parar`** (`arena:abort`), per-slot `Votar`/`Vencedor` (`arena:vote-winner`), `Copiar`, `Continuar no Chat`, collapsible History drawer (`arena:list-runs`, `arena:delete-run`).
- **LUMECLAW Gap:** Completely mocked static strings (`"[Codex / arena.src]..."`), zero parallel execution, zero streaming, zero history.

### 9. `WarRoomPage.tsx` (`war-room`) — LUMECLAW: **`MOCK`**
- 3-column layout: Top toolbar (`Nova`, `Salvar`, `Excluir`, `Executar Waves`), Left sidebar (Topologias list, metadata + `initialInput`, 2x4 palette for 8 node kinds: `prompt`, `agent`, `repo`, `rag`, `browser`, `terminal`, `gate`, `output`), Center ReactFlow DAG canvas (drag, connect, delete, MiniMap, Controls, Ed25519 receipt badges), Right Inspector (per-kind config incl. `target`, `acpAgentId`, `systemPrompt`, `prompt`, `url`, `remotePeerId` for cross-PC A2A, `command`, workspace/repoPath, output + final result). Backend runs **Kahn topological wave scheduler** executing real parallel waves with Ed25519 receipts.
- **LUMECLAW Gap:** Static hardcoded 8-node canvas. Cannot add/edit/connect/save/run.

### 10. `CognitiveOsPage.tsx` (`cognitive-os`) — LUMECLAW: **`MOCK` / `MISSING`**
All **6 real tabs** in OmegaClaw `v7.1.0`:
1. **`race` (Worktree Race):** Real git worktree allocation (`2–4` candidates), concurrent `runTargetOneShot` + `verifyCommand`, real diff stats & scoring, `Mesclar Vencedor` (`v7:race-adopt-winner`), `Descartar`. *(LUMECLAW: **MOCK** hardcoded `1,88,0,99`.)*
2. **`evolution` (Darwin Gödel):** Real Eval Lab suite runs on baseline vs mutations (`yagni-ponytail`, `strict-verification`, `tool-efficiency`, `reasoning-depth`, `custom`), LLM failure reflection, prompt diff viewer, `Promover`/`Rollback` mutating real DB agent / `SKILL.md` / setting. *(LUMECLAW: **MOCK** hardcoded `80->86%`.)*
3. **`night-shift` (Night Shift):** Opt-in scheduler (idle min, time window, max CPU%, 4 task toggles, multi-workspace picker), real TODO/FIXME/SECURITY scan, git/trust audit, worktree drafts, digest `.md`. *(LUMECLAW: **PARTIAL** manual `repo_scanner_engine` on 1 folder only.)*
4. **`ambient` (Ambient DVR):** Opt-in capture, foreground blocklist check, WinRT OCR, 12 secret regex redactions, SHA-256 dedup, timeline slider, search + app filter. *(LUMECLAW: **MISSING** — toggle string only.)*
5. **`mesh` (Mesh & Ed25519):** `tailscale status --json` discovery, custom peers, Ollama/Exo reachability probe, live inference dispatch, Ed25519 hash-chain verification + receipt JSON viewer. *(LUMECLAW: **MISSING**.)*
6. **`fleet` (Frota & Calibração):** Closed-loop health & `Aprovar`/`Descartar` proposals mutating real router policy; live workspace context config & preview; modular packs list/remove; P2P delta Fleet Update Host/Client (`HTTP Range 206` + `.blockmap` + Ed25519 `manifest.sig`). *(LUMECLAW: **MOCK** hardcoded `0%, 42ms`.)*

### 11. `A2aFederationPage.tsx` (`a2a`) — LUMECLAW: **`PARTIAL`**
- Local A2A HTTP/JSON-RPC server card (Online badge, `Salvar Config`, `Iniciar`/`Parar Servidor A2A`, name/port/bind/desc, `allowInbound` & `allowRemoteTools` toggles, exposed agents picker, Vault Bearer token reveal/copy/rotate, QR code, discovery URLs, Agent Card JSON viewer).
- Peer connect card (`Descobrir`, `Registrar Peer`, peer list w/ delete, skills pills), Task delegation card (`message/send`), Task history table.
- **LUMECLAW Gap:** Cannot start/stop/config local A2A server from GUI, no exposed agents, no token/QR, no peer registry, no task history.

### 12. `SubAgentsPage.tsx` (`agents`) — LUMECLAW: **`MOCK`**
- 107 seed agents across 17 registries (`agents` table), search + model filter, 2-level squad tabs (`Workflow` / `Biblioteca` -> categories), agent cards (toggle enable/disable, edit, delete, tool/effort/skill chips).
- `AgentFormModal` (2,151 lines!): all 8 runtimes (`cloud`, `zai`, `minimax-tp`, `kimi`, `grok`, `local`, `external` [8 presets], `codex`), live Vault checks/tests, tool/MCP/skill pickers, `System Prompt` / `RULES.md`.
- `SyncAgentsModal`: dry-run preview, active-project lock check, `Antes -> Depois` table, restore seed tools.
- `AcpRegistryPanel`: built-in & custom ACP CLI agents, live `where.exe` detection, live JSON-RPC `initialize` test.
- **LUMECLAW Gap:** Cannot list/search/edit/toggle/delete ANY of the 107 seed agents. Missing `AgentFormModal`, `SyncAgentsModal`, `AcpRegistryPanel`.

### 13. `SkillsPage.tsx` (`skills`) — LUMECLAW: **`PARTIAL`**
- Category-grouped cards (`fork`/`manual`/`model` badges), `Nova Skill` (`SkillFormModal`), split-pane raw `SKILL.md` editor (`SkillEditor` w/ live Markdown preview), inline delete confirm, `Criar com Assistente`, `Catálogo 1-Clique` (`OneClickCatalogModal`: 8 skills + 8 MCPs).
- **LUMECLAW Gap:** Read-only viewer of 18 disk files only. No create/edit/raw-edit/delete/categories/catalog.

### 14. `KnowledgePage.tsx` (`knowledge`) — LUMECLAW: **`PARTIAL`**
- 5 primary tabs (+ conditional `Graph`):
  - `Documentos`: Agent/scope/collection filters, badges (file type/status/scope/chunks/vectors/quality), `ChunkInspectorModal`, inline metadata edit, `Reprocessar`, `Excluir`.
  - `Upload`: 4 modes (`Arquivo`, `Pasta .gitignore`, `URL Web` SSRF, `Texto/Nota`), 7 chunking strategies, chunk size/overlap sliders, 4-stage live progress bar.
  - `Busca`: Hybrid BM25 (FTS5) + Vector cosine (`sqlite-vec`/Float32) + RRF + `rerankLocal` + optional HyDE + `±1` neighbor expansion + citation modal.
  - `Benchmark`: Multi-source LLM-judge benchmark + apply winning strategy.
  - `Configurações`: Per-agent HyDE/threshold/min score/default strategy/reranking/top-K.
- **LUMECLAW Gap:** Raw SQL `LIKE` search only. Zero file/folder/URL upload, zero embeddings/vectors, zero chunk inspector, zero benchmark, zero config.

### 15. `MemoryPage.tsx` (`memory`) — LUMECLAW: **`PARTIAL` / `MOCK`**
- **8 Tabs:** `Soul` (L0 `MarkdownEditor`), `User` (L0), `Regras` (L0 global/per-agent), `Memória` (L1 w/ 50-line counter), `Semântica` (L2 search/origin filter/`Reindexar vetores`/`Deduplicar Mem0`/`Histórico substituído`/add/supersede/delete), `Resumos` (daily summaries), `Dreaming` (status + markdown reports viewer), `Obsidian` (`ObsidianSyncTab`: vault picker/detect, subfolder/import path, 5 sync flags, bidirectional/push/pull, `Abrir no Obsidian`, auto-watch).
- **LUMECLAW Gap:** Missing 7 of 8 tabs; only basic insert/LIKE filter on `semantic_memories`.

### 16. `GraphPage.tsx` (`graph` / inside `KnowledgePage`) — LUMECLAW: **`MISSING`**
- WebGL `Sigma` + `graphology` + `ForceAtlas2` worker, 5 colored type filters, debounced search, zoom, right `GraphSidebar` Markdown reader, `NoteListView` virtualized list w/ backlink-checked delete, `UploadTab` w/ ingest settings drawer, cost confirm dialog, resume/accept/discard.

### 17. `RepositoriesPage.tsx` (`repositories`) — LUMECLAW: **`PARTIAL`**
- Multi-repo registry (`Adicionar repositorio` dialog), `SavingsMetricsCard` (with vs without graph), CodeGraph `Criar graph`/`Reindexar`/`Atualizar`/`Cancelar`/`Remover`, embedded `ArchmapControls` + `ArchmapGenerateModal` (estimate + update preview), `WorkspaceSandboxCard` (Docker/WSL detection, 4 profiles, container mode, timeout, memory, allowed domains).
- **LUMECLAW Gap:** Single text path input + `repo_scanner_engine` / `git diff` only. Missing multi-repo list, CodeGraph, Archmap builder, Sandbox policy UI.

### 18. `ArchmapPage.tsx` (`archmap`) — LUMECLAW: **`MOCK`**
- ELK hierarchical + Louvain community ReactFlow graph, Overview / Layer drill-down, `DiffToggle`, `Files`/`Classes`/`Fn` toggle, 7 category pills, `FilterPanel`, `Fuzzy`/`Semantic` search, `StalenessBanner`, `PathFinderModal` (BFS shortest path), Sidebar (`Info`/`LearnPanel`/`Files`), expandable `CodeViewer` drawer/modal.
- **LUMECLAW Gap:** Hardcoded 8-node static canvas. Zero real graph data, search, drill-down, path finder, or code viewer.

---

## Part 4 — Ferramentas & Observabilidade Pages (7 Pages, Item-by-Item)

### 19. `FlightRecorderPage.tsx` (`flight-recorder`) — LUMECLAW: **`MOCK`**
- Run list sidebar, Run Summary card (`Selar Caixa-Preta Ed25519`, `OTLP JSON` download, `Push OTLP` HTTP POST, `Excluir`), **Time-Travel Fork** (pick target model + span checkpoint + override prompt -> side-by-side diff), **Latency Waterfall Timeline** (color-coded bars + expandable span `excerpt`/`attributes`).
- **LUMECLAW Gap:** Only inserts dummy `"desktop-trace-N"` rows and dumps SQL text.

### 20. `EvalLabPage.tsx` (`eval-lab`) — LUMECLAW: **`MOCK` / `PARTIAL`**
- **3 Tabs:** `Suítes de Avaliação` (3 built-in + custom, multi-target checkbox + LLM Judge, `Executar Suíte` / `Abortar`, live events, detailed results & history), `Auto-Router Empírico` (category leaderboard feeding `[-25,+25]` bonus into live router), `Memória Procedural & Regras` (auto-detected `"sempre/nunca"` candidates -> 1-click Skill / Rule / Dismiss; active Workspace Rules CRUD).
- **LUMECLAW Gap:** Only saves empty `"{}"` eval suite row. (Note: Datalog Policy & IPI Taint test forms exist but are standalone testers.)

### 21. `MCPServersPage.tsx` (`mcp`) — LUMECLAW: **`PARTIAL`**
- 3 Sections: `Claude Code` inherited SDK servers (refresh, toggle, expandable tools w/ destructive/read-only badges); `REA · engenharia reversa` (`ReaMcpCard` + `ReaNativeBlock` Ghidra/JDK installer, heap select, diagnostics); `OmegaClaw` local servers (toggle, index mode, `OAuth` PKCE button for Streamable HTTP, `Testar`, `Editar`, `Reiniciar`, `Remover` inline confirm).
- Modals: `McpServerFormModal` (JSON paste parser, Stdio / Streamable HTTP, Vault env vars, pool/timeout/maxResultKib) and `OneClickCatalogModal`.
- **LUMECLAW Gap:** Read-only JSON-RPC test against 18 built-in handlers only. Cannot add/edit/delete/toggle/restart/OAuth/catalog any MCP server.

### 22. `BrowserAgentPage.tsx` (`browser`) — LUMECLAW: **`MOCK` / `PARTIAL`**
- **3 Tabs:** `Browser Visual` (persistent profiles, native `WebContentsView`, Back/Forward/Reload/URL/DOM snapshot, autonomous visual goal loop w/ Vision + screenshots, WebMCP live discover/synthesize/invoke/adapters); `MCP Apps (ui://)` (3 built-in + remote probe, sandboxed iframe RPC bridge); `Automação Desktop` (opt-in, Panic `Ctrl+Alt+Shift+P`, open windows list, UIA tree picker, guarded actions + audit trail).
- **LUMECLAW Gap:** Single URL SSRF check + GET tag-strip + 1 static A2UI JSON string.

### 23. `DesignPage.tsx` & `OpenDesignStudioPage.tsx` (`design`) — LUMECLAW: **`MOCK`**
- Project picker -> `Phase4Container` 8-state machine (`SessionConfigView` w/ CLI probe, 9-step bootstrap, `StudioView` embedded WebContentsView + Lock validator + auto-fix, `LockedDesignViewer` Desktop/Tablet/Mobile switcher + WCAG 2.1 contrast badges + DTCG/CSS/Tailwind v4/React TSX export + `DESBLOQUEAR DESIGN` escape hatch).
- **LUMECLAW Gap:** 5 static swatches + static CSS/DTCG text boxes.

### 24. `UsagePage.tsx` (`usage`) — LUMECLAW: **`MOCK`**
- **Codeburn:** 5 periods (`Hoje`, `7 Dias`, `30 Dias`, `Este Mês`, `Todo Período`) x 7 provider filters; 4 tabs: `Visão Geral` (4 KPIs, 14-day bar chart, By Model, By Project, By Activity, Top Tools), `Otimizar` (issues, health score, savings, copy recommendation), `Comparar` (Modelo A vs B), `TUI` (interactive Xterm ConPTY `codeburn report`). *(Note: Budget caps live in `SettingsPage -> Orquestrador -> RouterBudgetGuardCard`.)*
- **LUMECLAW Gap:** Fake `+$0.05` / `+$0.03` / `+$0.02` test buttons inserting dummy rows. Zero real Codeburn/CLI analytics, periods, Optimize, Compare, or TUI.

### 25. `SchedulerPage.tsx` (`scheduler`) — LUMECLAW: **`MOCK`**
- Left sidebar: `Sessões do Scheduler` transcript viewer (with `Validar` / `Rejeitar` review note modal).
- **3 Tabs:** `Agenda` (Kanban 3-col + monthly Calendar w/ day drawer, filters, 30s live poll), `Tarefas` (CRUD w/ `TaskFormModal`: prompt, subagent, tags, Recorrente local-time/weekday -> UTC cron / Uma vez / Intervalo, notify checkbox, expandable run history + review, pause/resume/edit/delete), `Minhas Tasks` (embedded `TasksPage`).
- **LUMECLAW Gap:** Bare cron-string box inserting `"Cron #N"`. No scheduler UI, prompt, subagent, agenda, calendar, runs, review, or tasks.

---

## Part 5 — Sistema & Ajuda Pages (5 Pages, Item-by-Item)

### 26. `VaultPage.tsx` (`vault`) — LUMECLAW: **`MOCK`**
- Built-in + custom secret entries (`^[A-Z][A-Z0-9_]{1,63}$`), hybrid OS Keychain (`keytar`) + DPAPI AES-256-GCM `.secrets` (real encrypted secrets usable by providers/MCPs/channels!), `Testar conexão` (8 providers), agent reference impact dialog before delete, security hygiene banners (`KEYTAR-DEGRADED`, `VAULT-CORRUPT`, `.npmrc` plaintext token warning), Higgsfield OAuth card.
- **LUMECLAW Gap:** Discards the actual secret value and only saves a `sha256:` string in `settings`. Completely unusable for real API keys!

### 27. `PermissionsPage.tsx` (`permissions`, inside `SettingsPage` tab) — LUMECLAW: **`MISSING`**
- `Bypass total de permissões` switch + 12 tool switches across 6 categories (`Read`, `Write`, `Edit`, `Glob`, `Grep`, `NotebookEdit`, `Bash`, `WebSearch`, `WebFetch`, `Agent`, `TodoWrite`, `AskUserQuestion`) persisted in SQLite `settings`.

### 28. `LogsPage.tsx` (`logs`) — LUMECLAW: **`PARTIAL`**
- **2 Tabs:** `Audit` (SQLite `audit_log` + live `logs:entry` stream, source/search filters, expandable rows, 10k CSV/JSON export); `Sistema` (Pino ring buffer + live `logs:system-entry`, level/module/search, `Ao vivo`/`Pausado`, `Arquivo` show-in-folder).
- **LUMECLAW Gap:** Static text dump of last 10 `audit_log` rows + manual Prometheus button.

### 29. `SettingsPage.tsx` (`settings`) — LUMECLAW: **`MOCK` / `PARTIAL`**
**All 6 Tabs & Sub-Cards:**
1. **`Orquestrador` (12 cards):** `OrchestratorSelector` (6 SDK tabs + sub-providers + effort), `CompactionModelSelector`, `CompactionTriggerSettings`, `TimelineReinjectSettings`, `JevShadowSettings`, `JevFileToolsSettings`, `ArchmapJevTriageSettings`, `TranscriptionModelSelector`, `SwarmSettings`, `VisionModelSelector`, `RouterBudgetGuardCard` (strategy/failover/overrides/simulator + daily/monthly Budget Guard + Adversarial Guard), `ExternalProvidersPanel` (**12 providers**: Claude Code CLI, Codex CLI, Kimi CLI, AGY, Grok Build, Cursor, Z.ai, Minimax TokenPlan, MiniMax PAYG, Qwen, Ollama, LM Studio, OpenAI-compat, Vertex AI).
2. **`Geral` (13 cards):** API Keys shortcut, `NpmAutoUpdatePanel`, `E2eeSyncCard` (server/scopes/bind/port/auto-sync/QR/export-import `.omegasync`/peers/test/push/pull), Desktop/Tray/Quick-Ask shortcut/DPAPI unlock/Sleep lock/Whisper URL, UI Font, Chat width, Stale lane days, Voice (ElevenLabs/Cartesia/speed), `GoogleOAuthSetup`, `SovereignOfflineSection` (WinRT OCR, SAPI/Piper TTS, Local Models downloader), Ollama+Mgraph (re-seed w/ progress), Dreaming config, System toggles (compact subagents/MCPs, capability gate, Tool Script, session timeout, **Factory Reset**).
3. **`Licença`:** `LicensePanel` (portal/SSO/device login/key activate/refresh/deactivate/fingerprint).
4. **`Permissões`:** `PermissionsContent`.
5. **`Canais`:** Telegram, Omnichannel Webhook Server, Discord, Slack, WhatsApp, Recent Messages, `WebCompanionCard` (bind/port/remote toggle/token/QR).
6. **`Diagnóstico`:** `SystemHealthCard` (Auto-Heal) + `SystemDiagnosticsPanel` (export JSON, clear runtime cache, payload SHA-256 table, CLI/Vault summary).
- **LUMECLAW Gap:** Missing ~90% of Settings.

### 30. `HelpPage.tsx` (`help`) — LUMECLAW: **`PARTIAL`**
- Accent-insensitive search bar, 3 tabs (`Manual Completo` w/ 14 structured chapters & deep-link buttons, `Atalhos & Comandos` [7+7], `Solução de Problemas` [5 checklists w/ deep-links]).
- **LUMECLAW Gap:** Single static Markdown page with no search, no tabs, no deep-link action buttons, no troubleshooting cards.

---

## Part 6 — Anti-Mock Remediation Plan (6 Concrete Waves to Reach Real, Zero-Mock LUMECLAW)

> **Principle:** Stop adding placeholder cards. Every button shipped from here on must execute its **real** backend action, **never freeze** the Win32 UI thread, and persist real usable state.

| Wave | Goal | Deliverables (Zero Mocks) |
| :--- | :--- | :--- |
| **Wave A — Zero-Freeze Responsive Shell** | Make every click & paint instantaneous (`< 50 ms` frame time, `< 400 ms` boot) | Single persistent SQLite handle (open + apply schema **once** at startup, never 32x per click); move CLI discovery, HTTP calls, ConPTY, git diff, and repo scans off the UI thread (worker process / async poll via `ui_tick` + file/pipe/handle); real `AuthPage` login/setup (remove `"Desbloquear Direto"` bypass); real `Sidebar` pinned pages, `WorkspaceSwitcher` popover & session list; full `CommandPalette` search across pages/chats/skills/agents/workspaces. |
| **Wave B — Real Chat, Providers, Vault & Permissions** | Make the core daily loop actually work | Real **Vault** encrypted secret storage (`std/keychain` + DPAPI AES-256-GCM — store real API keys, never just hashes!) + `Testar conexão` + hygiene audit; real **Chat** invoking actual Codex CLI / Claude CLI / Ollama HTTP **streaming** / Kimi / Grok / OpenAI-compat with Cancel/Abort, queue, real `ProviderModelPicker`, `EffortPill`, `VisualDiffDrawer` (file/hunk revert), `CheckpointsDrawer` (rewind), real multi-tab ConPTY `TerminalDock`; real **Settings (`Orquestrador`, `Permissões`, `Diagnóstico`)**. |
| **Wave C — Real Agents, Skills, Kanban, Tasks & Scheduler** | Make organization & automation 100% real | Browse/search/filter/toggle/edit/delete ALL **107 seed agents** (`AgentFormModal` + `SyncAgentsModal` + `AcpRegistryPanel`); full **Skills** CRUD + split-pane editor + `OneClickCatalogModal`; full **Kanban** multi-board + filters + `CardModal` (all fields, 5 sections, attachments, history, deliver, archive); new **TasksPage**; full **SchedulerPage** (Agenda Kanban/Calendar, Task form builder, real daemon execution + session transcript review). |
| **Wave D — Real Arena, Usage/Codeburn, Pipeline, Workflows & MCP** | Replace every remaining orchestration mock | Real **Arena** (concurrent live provider execution + streaming + abort + history + continue-in-chat); real **Codeburn/Usage** (parse real CLI/ledger usage across 5 periods x 7 providers, Optimize, Compare, TUI — zero fake `+$0.05` buttons); real **Pipeline** wizard + live runner + Sprint/Round logs + metrics; real **Workflows** YAML/JSON Recipes editor/validator/runner + Cockpit + Gates; full **MCP Manager** (add/edit/delete/toggle/restart/JSON paste/OAuth PKCE). |
| **Wave E — Real Knowledge RAG, Memory (8 Tabs), Repos/ArchMap, Flight Recorder & Eval Lab** | Real intelligence & observability | Real **Knowledge** file/folder(`.gitignore`)/URL ingestion + chunk inspector + vector/BM25 hybrid search; full **Memory** 8 tabs (`Soul`, `User`, `Regras`, `L1` 50-line, `L2` supersede/dedup, `Resumos`, `Dreaming`, `Obsidian`); real **Repositories** multi-repo + CodeGraph + Sandbox policy + real scanned **ArchMap**; real **Flight Recorder** waterfall + Ed25519 seal + OTLP push + Time-Travel Fork; real **Eval Lab** suite runner + empirical leaderboard + procedural memory rules. |
| **Wave F — Real Cognitive OS v7, War-Room, A2A, Meetings, Browser/UIA & Channels** | Full `v7.1.0` frontier parity | Real **Worktree Race** (git worktrees + verify + merge); real **Darwin Gödel** (eval suites + prompt diff + promote/rollback); real **Night Shift**; real **Ambient DVR** (opt-in OCR + redaction); real **Tailscale Mesh** & Ed25519 chain; real **Calibration** & **Fleet Updater**; real **War-Room** editable DAG wave executor; real **A2A** server start/stop/QR/peers; real **Meetings** audio + Whisper + AI extract + publish; real **Browser / MCP Apps / Desktop UIA**; real **Channels** (Telegram/Discord/Slack/WhatsApp/Companion QR) & **Logs** (live stream + filters + CSV/JSON export). |
