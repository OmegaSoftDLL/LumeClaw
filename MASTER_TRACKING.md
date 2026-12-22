# LUMECLAW — Master Tracking Document (Planned, Completed & Remaining)

> **Last Updated:** 2026-12-22
> **Release Marker:** `LUMECLAW_WAVES_A_TO_F_AUDIT_REMEDIATED_2026_12_22`
> **Honest Parity Spec (Item-by-Item, Page-by-Page):** **[docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md](docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md)** — full audit of ALL **32 OmegaClaw `v7.1.0` pages**, **73 IPC namespaces / 740 methods**, root-cause analysis of UI freezes/mocks, and 6-Wave Anti-Mock Plan (Waves A–F).
> **Independent Audit Report Remediated:** **[docs/11-AUDITORIA-ANTIGRAVITY-GAP-OMEGACLAW.md](docs/11-AUDITORIA-ANTIGRAVITY-GAP-OMEGACLAW.md)** — P0.1–P0.12 + second-audit 9 defects fixed, rebuilt, tested, and packaged into `release/LUMECLAW-Setup-1.0.0.exe`.
> **Project Root (Isolated):** `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\59 - LUMECLAW` (`main`, `0` remotes, pure LF `\n`)
> **Parity Reference (Read-Only):** OmegaClaw `v7.1.0` (`55 - OMEGACLAW\REFERENCIA\OMEGACLAW-main`)
> **Authoritative Toolchain:** `C:\Lume\bin\lume.exe` — `lume 1.2.0 (edition 2026)`, `2026.51.26`, delivery `2d58656a` (`lume self verify`: `386` files, `manifest_verified: true`, `zero_c_required: true`)
> **Packaging Toolchain:** Inno Setup 6 (`6.7.3`)
> **Related Docs:** [ROADMAP.md](ROADMAP.md) · [ARCHITECTURE.md](ARCHITECTURE.md) · [MEMORY.md](MEMORY.md) · [memory/DECISIONS.md](memory/DECISIONS.md) · [memory/SESSIONS.md](memory/SESSIONS.md)

---

## 1. Executive Status Dashboard

| Metric | Planned | Completed / Verified | Status |
| :--- | :--- | :--- | :--- |
| Pure Lume source modules (`.src`) | 167+ | **180 `.src` on disk** (modular Wave A–F architecture; deleted `views_intel.src` & `views_tools_sys.src`; 0 Electron/JS/TS/Node/Python/bundled DLL) | DONE |
| Native PE64 executables (`build/*.exe`) | 10 | **10 / 10** (all rebuilt with embedded `assets/lumeclaw.ico`, `BUILD_ALL_FAIL=0`) | DONE |
| Single-file commercial installer (`release/`) | 1 | **`LUMECLAW-Setup-1.0.0.exe`** (`4,354,602` B / ~4.15 MB, SHA-256 `bc686fb2...`) | DONE |
| Desktop GUI pages (`std/uikit` + `std/uidraw`) | 32 (OmegaClaw `v7.1.0`) | **29 routes live** (`--headless-check` `ok:true, pages:29, agents_seeded:107, boot_ms:643`, `--p0-self-test` `{"ok":true}`); Waves A–F implemented; partial gaps remain (see honest caveats below) | PARTIAL (Honest) |
| SQLite schema (`System32\winsqlite3.dll`) | v178 (37 + ext tables) | **v178** (`37` base + `18` ext tables incl. `scheduled_task_meta`, single persistent handle) | DONE |
| Built-in skills (`skills/*/SKILL.md`) | 18 | **18 / 18** (rebranded to `LUMECLAW`, pure LF) | DONE |
| Seed agents catalog | 107 | **107 / 107** (17 groups, INSERT-ONLY reconciliation) | DONE |
| MCP servers (catalog / live SQLite+FS) | 29 / 18 live | **29 catalog / 18 live** (10 Core + 8 Memory; 11 external Vault-gated) | CORE DONE |
| Native CLI commands (`lumeclaw-cli.exe`) | 36 | **36 / 36** (incl. `--ai-stream [conv_id]`, `--agy-status` via `agy usage --json`, `--git-revert`) | DONE |
| Companion HTTP/SSE/A2A routes | 18 | **18 / 18** (port `18130`, Bearer CT, Prometheus) | DONE |
| Verification gates (`master`, `wave27`, `wave26`, `phase3`) | 4 | **4 / 4 EXIT 0** (note: older gate scripts still print static historical counters `cli_commands:26`, `desktop_pages:26`, `total_verified_files:167`) | DONE |
| Binary formal certificate (`lume verify-binary`) | 10 | **1 / 10 `badge: "verified"`** (`lumeclaw-archmap.exe`, SHA-256 `68e928c3...`); other 9 built without `--cert` | PARTIAL (Lume-blocked) |
| Production Ed25519 release signing (`kid 1494178398f756ce`) | 1 | Pending signing run on release host | PENDING |
| Tri-machine live deployment (`Dell-G3`, `NOTACER`, `950NBK`) | 3 | Silent install/uninstall E2E verified locally on `Dell-G3` | PENDING (rollout) |
| Post-Quantum & Quantum (`ADR-009`, Ledger `426`–`436`) | 3 phases | `qasm3-quantum` shipped; `std/pqc` & linear `qubit` pending Lume | BLOCKED (Lume roadmap) |

### Release `1.0.0` Artifact Summary (Rebuilt 2026-12-22)

- **Single-File Installer:** `release/LUMECLAW-Setup-1.0.0.exe`
  - Size: **`4,354,602` bytes (~4.15 MB)**
  - SHA-256: `bc686fb248917be027d85716cf3463ae7f3ba33714fb563f89dae5885678e049`
  - Languages: **Brazilian Portuguese (`pt-BR`)** + **English**
  - Contents: All **10** icon-embedded PE64 binaries, `assets/lumeclaw.ico`, `build/SHA256SUMS` (11 entries, pure LF), `README.md`, and all **18** nested `skills/*/SKILL.md` skills + uninstaller
  - Silent Install/Uninstall E2E: **PASS** (`INSTALL_EXIT=0`, `E2E_EXE_COUNT=10`, `E2E_SKILL_COUNT=18`, `E2E_HAS_SHA256SUMS=True`, `E2E_HC_EXIT=0 ok:true, pages:29, agents_seeded:107, boot_ms:803, window_icon_large:true, window_icon_small:true`, `E2E_P0_EXIT=0 {"ok":true}`, `E2E_CLI_VERSION command_count:36`, `E2E_CLI_AGY_STATUS ok:true, remaining_pct:77`, `E2E_CLI_VAULT_AUDIT ok:true`, `UNINSTALL_EXIT=0`, `DIR_STILL_EXISTS=False`, `LEFTOVER_COMPANION=0`)
- **Ready-to-Run Launcher:** `C:\Users\ricar\.omega\install-lumeclaw.ps1` (`ParseErrors=0`, `NonAscii=0`)
- **Official Brand Assets (`assets/`):** `lumeclaw.ico` (`67,864` B, 16–256 px), `lumeclaw-256.png` (`24,779` B), `lumeclaw.manifest.xml` (`PerMonitorV2`), `wizard-sidebar.bmp`, `wizard-small.bmp`

### Honest Remaining Limitations (Verified 2026-12-22)

- **CLI Chat Streaming (`ai_live_exec.src`):** `agy`, `codex`, `kimi-cli`, and `grok-cli` now stream live over `std/pty` (`pty_read_max` + `emit`/`flush`, zero temp files for `agy`, early exit on `event=="result"`). However, `codex`, `kimi-cli`, and `grok-cli` return raw PTY chunks with no structured token usage (`usage_reported: false`).
- **AGY Conversation Resume:** `--conversation <id>` is wired in `ai_live_exec.src`, `lumeclaw_cli.src` (`--ai-stream` 10th arg), and `desk_tick_and_helpers.src`; `st.chat_conv_id` exists in state, though automatic capture/persistence of `conversation_id` across turns/restarts in the desktop UI is not yet wired.
- **AGY Quota Probe:** Fixed to use `agy usage --json` (verified live on `agy 1.6.2`: `remaining_pct: 77`).
- **Binary Formal Certs:** Only `build/lumeclaw-archmap.exe` is certified (`badge: "verified"`, `kernel_verified: true`, `source_bound: true`). The other 9 PE64 binaries were built without `--cert`.
- **Visual Polish:** 4 screenshots (`v7_hoje.png`, `v7_chat.png`, `v7_flight-recorder.png`, `v7_scheduler.png`) verified clean with zero tofu `□` glyphs; minor cosmetic note: Scheduler `id (ex.: sc-101)` placeholder clips the closing `)` at `width(140)`.
- **Historical Gate Counters:** `phase_wave26_gate`, `phase_wave27_gate`, and `lumeclaw_master_gate` exit `0` but still print hardcoded legacy counters (`cli_commands: 26`, `desktop_pages: 26`, `total_verified_files: 167`).
- **Unrelated Lume Stdlib Tests:** `lume test` reports 5–6 unrelated stdlib failures (`std/confine`, `std/capture`, `test_stack_limit`) while all `test_lc_*` project tests pass.

---

## 2. Complete Phase & Wave Execution Tracker

| Phase / Wave | Scope | Result | Verification |
| :--- | :--- | :--- | :--- |
| **Phase 0** | Toolchain check, `lume.toml`, `.gitattributes`, `core/lumeclaw_boot.src` | DONE | `lume verify` `1/1`, console + GUI smoke |
| **Phase 1** | Core crypto, security, auth, licensing, SQLite `v178`, read-only importer (`13` modules) | DONE (`d541302`) | `lume verify` `15/15`, `phase1_gate` ok |
| **Phase 2** | Typed IPC bus (36 domains) & multi-runtime providers (`10` modules) | DONE (`422e4e1`) | `lume verify` `11/11`, `phase2_gate` ok |
| **Phase 3** | Desktop models, GUI components, ConPTY/Win32 bridge, **26-page OmegaClaw Desktop** | DONE (this wave) | `phase3_desktop_model_gate` ready, 6+2 PNG screenshots audited, `--headless-check` ok |
| **Phase 4** | MCP host/client, `turn_binding`, PKCE, A2UI, catalog (`29`), **18 live SQLite/FS servers** | CORE DONE (`6098295`, `f244cfc`) | `lume verify` `10/10` + live JSON-RPC `tools/list` & `tools/call` |
| **Phase 5** | Memory (L0/L1/L2, Dreaming, Obsidian LF), Local RAG, Embeddings/Reranker, Code-Intel | CORE DONE (`ec91f22`, `1b932ba`) | `lume verify` `13/13`, scoped RAG `w1: 8 / w2: 0` |
| **Phase 6** | 6 Pipelines, Design Lock, Dynamic Workflows (`std/embed` VM), Swarm, Kanban | DONE (`b578a5c`, `9fbf2d3`) | `lume verify` `11/11`, `embed_sandbox_vm` `6/6` SMT proven |
| **Phase 7** | Router, Budget Guard, Arena, E2EE Sync (`live_sync_engine`), Companion 18 routes, A2A, WASAPI Audio, WebSocket | DONE (`cc6d493`, `6afd37a`) | `lume verify` `12/12`, live loopback TCP `18130`–`18135` |
| **Phase 8** | Cognitive OS v7 (Eval Lab, War-Room DAG, Darwin-Gödel, Worktree Race, Auto-Calibration), Installer & Release Gate | CORE DONE (`a66e12e`) | `lumeclaw-installer.exe` + `LUMECLAW-Setup-1.0.0.exe` E2E PASS |
| **Backend Wave** | SQLite repos, FTS PT-BR, legacy migrator, live drivers, `lumeclaw-cli.exe` (`14` files) | DONE (`1b932ba`) | `lume verify` `14/14` |
| **Sovereign Edge** | GGUF inspector, `hardware_fit` (`std/sysinfo`), RLVR collector, DLPack fine-tune spec | DONE (`4918462`) | `lume verify` `4/4`, live Dell-G3 probe |
| **Frontier Wave** | Taint IPI guard, Datalog policy engine, context compiler, session tape, OTel GenAI, LSP bridge, patch certifier, `.lumeskill` importer, ACP | DONE (`35532ab`) | `lume verify` `10/10`, `100/100` `.src` |
| **OmegaClaw `v7.1.0` Parity** | 16 missing backend engines + 18 built-in skills + 107 seed agents | DONE (`f2f38c2`) | `lume verify` `17/17`, `117/117` `.src` |
| **ODSI Suite 2-in-1** | `omega` CLI runtime, `omg1` license, 7 personal MCP guards, MCP `2026-07-28`, Kill Switch, Heartbeat, Ticket/PR bridge, Doctor | DONE (`eb33db5`) | `lume verify` `9/9`, `126/126` `.src` |
| **Hardening & Wave 26** | `std/observe` Prometheus, `lume tv`/`lume stack` CT kernels, 12-view GUI, ConPTY, Win32 bridge, SSE streaming, Audio, WebSocket | DONE (`baf41be`–`b568d60`) | `phase_wave26_gate` `8/8 ok`, `156/156` `.src` |
| **Wave 27 / Release `1.0.0`** | 18 live MCP, `std/embed` VM, recursive repo scanner, official app/window icon, live Sync/A2A, 18 routes, 26 CLI cmds, 10 binaries, Setup `1.0.0` | DONE (`f244cfc`–`5b8d44e`) | `phase_wave27_gate` `7/7 ok`, `167/167` `.src` |
| **Deep Audit 26-Page Fix** | Accented PT-BR, split draft/result states, SQLite CRUD helpers, Setup E2E | UI SHELLS ONLY (`f0b1abf`) | User caught real gap: UI freezes (sync CLI/DB/HTTP on main thread) + mock handlers; see forensic audit below |
| **Forensic Page-by-Page Audit** | 6 parallel read-only audits of ALL **32 OmegaClaw `v7.1.0` pages** + **73 IPC namespaces / 740 methods** + live LUMECLAW boot/SQLite/click root-cause diagnosis | DONE (current commit) | [docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md](docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md) + 6-Wave Anti-Mock Plan (A–F) |

---

## 3. Complete 26-Page Desktop Matrix — Honest Forensic Rating (vs OmegaClaw `v7.1.0`)

> **Important Correction (2026-12-22):** Earlier builds counted static UI shells and SQLite row-insert forms as `"DONE"`. The forensic audit in **[docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md](docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md)** accurately rates every page against OmegaClaw `v7.1.0`'s real interactive workflows.

### Group 1 — Operação (6 pages, `desktop/gui/views_ops.src` + missing `TasksPage`)

| # | Route ID | Label (PT-BR) | Current Reality in LUMECLAW Desktop | Honest Rating |
| :--- | :--- | :--- | :--- | :--- |
| 1 | `hoje` | Hoje (Mission Control) | Workspace input + Night Shift scan + Autopilot bar (just forwards to Chat) + KPIs. Missing Budget pill, `AutopilotCommandBar` planner, `SystemHealthCard` Auto-Heal, `EventTriggersPanel`, Live Voice. | **`PARTIAL`** |
| 2 | `chat` | Chat | `"Local"` echoes `"Persistido em SQLite"`; `"CLI"` only probes `--version` & echoes prompt! `"Ollama"` blocks UI thread 12s (`stream: false`). Missing streaming, abort, `ProviderModelPicker`, `ActivityPanel`, `ArtifactPanel`, `MissionControlGrid`, voice, attachments, real multi-tab PTY. | **`PARTIAL`/`MOCK`** |
| 3 | `meetings` | Reuniões | Single text box saving to `activity_log`. Zero mic recording, zero import, zero Whisper/STT, zero AI extraction, zero action items, zero publish to MEMORY/Knowledge/Kanban. | **`MOCK`** |
| 4 | `pipeline` | Pipeline | Inserts dummy row in `harness_projects` & bumps counter. Zero 3-step wizard, zero AI runner, zero sprints/Coder/Evaluator streams, zero 7-auditor/3-analyst panels, zero docs/metrics/Drive. | **`MOCK`** |
| 5 | `dynamic-workflow` | Workflows | Inserts dummy rows & hardcoded `"completed"`. Zero YAML/JSON Recipes editor/validator/runner, zero Cockpit, zero Gates, zero recovery/abort/resume. | **`MOCK`** |
| 6 | `kanban` | Kanban | 1 board (`main`), basic add/move/delete. Missing multi-board CRUD, filters, archived, `CardModal` (fields/5 sections/attachments/`AttachmentViewer`/history/deliver). | **`PARTIAL`** |
| — | `tasks` | Minhas Tasks (`TasksPage`) | Not present in Desktop GUI. | **`MISSING`** |

### Group 2 — Inteligência (11 pages, `desktop/gui/views_intel.src` + missing `GraphPage`)

| # | Route ID | Label (PT-BR) | Current Reality in LUMECLAW Desktop | Honest Rating |
| :--- | :--- | :--- | :--- | :--- |
| 7 | `arena` | Arena 2x-4x | Prints hardcoded strings (`"[Codex / arena.src]..."`). Zero parallel LLM calls, zero streaming, zero abort, zero history, zero copy/continue. | **`MOCK`** |
| 8 | `war-room` | War-Room Canvas | Static hardcoded 8-node canvas. Cannot add/edit/connect/save nodes or execute Kahn DAG waves. | **`MOCK`** |
| 9 | `cognitive-os` | Cognitive OS v7 | Darwin-Gödel uses hardcoded `80->86%`, Race uses hardcoded `1,88,0,99`, Calibration uses hardcoded `0%, 42ms`; Ambient is a boolean string; Mesh & Frota tabs missing. | **`MOCK`/`MISSING`** |
| 10 | `a2a` | Federação A2A | 2 raw HTTP probe buttons (`18130`). Cannot start/stop/config local A2A server, no exposed agents, no token/QR, no peer registry, no task history. | **`PARTIAL`** |
| 11 | `agents` | SubAgentes | Static seed-count string + 1 Name input. Cannot browse/search/edit/toggle/delete ANY of the 107 seed agents; missing `AgentFormModal`, `SyncAgentsModal`, `AcpRegistryPanel`. | **`MOCK`** |
| 12 | `skills` | Skills | Read-only viewer of 18 disk `SKILL.md` files. Missing create/edit/raw-edit+preview/delete/categories/`OneClickCatalogModal`. | **`PARTIAL`** |
| 13 | `knowledge` | Conhecimento | Raw SQL `LIKE` search only. Missing PDF/DOCX/folder(`.gitignore`)/URL upload, chunking, embeddings/vectors/RRF/HyDE, `ChunkInspectorModal`, Benchmark, Config. | **`PARTIAL`** |
| 14 | `memory` | Cérebro | Missing 7 of 8 tabs (`Soul`, `User`, `Regras`, `L1`, `Resumos`, `Dreaming`, `Obsidian`). Only basic insert/filter on `semantic_memories`. | **`MOCK`/`PARTIAL`** |
| — | `graph` | Memory Graph (`GraphPage`) | Not present in Desktop GUI. | **`MISSING`** |
| 15 | `repositories` | Repositórios | Single path input running `repo_scanner_engine` / `git diff`. Missing multi-repo registry, CodeGraph, SavingsMetrics, `ArchmapGenerateModal`, `WorkspaceSandboxCard`. | **`PARTIAL`** |
| — | `archmap` | ArchMap (`ArchmapPage`) | Static hardcoded 8-node canvas. Zero real graph/ELK/Louvain/drill-down/search/PathFinder/CodeViewer. | **`MOCK`** |
| 16 | `flight-recorder` | Flight Recorder | Inserts dummy `"desktop-trace-N"` text rows. Zero waterfall spans, zero Ed25519 seal, zero OTLP export/push, zero Time-Travel Fork. | **`MOCK`** |
| 17 | `eval-lab` | Eval Lab | Saves empty `"{}"` eval suite row (standalone Policy/Taint testers work, disconnected from chat). Missing suite runner, judge, leaderboard, procedural candidates. | **`MOCK`/`PARTIAL`** |

### Group 3 — Ferramentas (5 pages, `desktop/gui/views_tools_sys.src`)

| # | Route ID | Label (PT-BR) | Current Reality in LUMECLAW Desktop | Honest Rating |
| :--- | :--- | :--- | :--- | :--- |
| 18 | `mcp` | MCP Servers | Read-only JSON-RPC test against 18 built-in handlers. Missing add/edit/delete/toggle/restart, JSON paste, Vault env vars, Streamable HTTP/PKCE OAuth, SDK list, REA/Ghidra, Catalog. | **`PARTIAL`** |
| 19 | `browser` | Browser & Apps | 1 SSRF check + 1 GET tag-strip + static A2UI JSON. Missing embedded browser, profiles, visual goal loop, WebMCP, `ui://` host, Desktop UIA Automation tab. | **`MOCK`/`PARTIAL`** |
| 20 | `design` | LumeDesign | 5 static swatches + CSS/DTCG text boxes. Missing OmegaDesign studio, locked viewer, WCAG 2.1 checker, TSX/Tailwind export, escape hatch. | **`MOCK`** |
| 21 | `usage` | Codeburn | Fake `+$0.05`/`+$0.03`/`+$0.02` buttons inserting dummy rows. Zero real Codeburn/CLI analytics, 5 periods, Optimize, Compare, TUI. | **`MOCK`** |
| 22 | `scheduler` | Agendador | Bare cron string input saving `"Cron #N"`. Missing Agenda Kanban/Calendar, Task form builder, prompt/subagent, run history/review, sessions rail, Tasks tab. | **`MOCK`** |

### Group 4 — Sistema (4 pages, `desktop/gui/views_tools_sys.src` + missing `Auth`/`Permissions`)

| # | Route ID | Label (PT-BR) | Current Reality in LUMECLAW Desktop | Honest Rating |
| :--- | :--- | :--- | :--- | :--- |
| 23 | `vault` | Vault | **Discards real secret values** and saves `sha256:` hash string in `settings`! Unusable for real API keys. Missing Keychain/DPAPI encryption, built-in catalog, `Testar conexão`, hygiene audit. | **`MOCK`** |
| — | `permissions` | Permissões (`PermissionsPage`) | Not present in Desktop GUI (`Bypass total` + 12 tool switches). | **`MISSING`** |
| 24 | `logs` | Logs | Static dump of last 10 `audit_log` rows + manual Prometheus snapshot. Missing live streaming, filters, expandable rows, CSV/JSON export, Sistema ring buffer tab. | **`PARTIAL`** |
| 25 | `settings` | Configurações | Missing ~90% of real Settings (12 external providers, Compaction, Jev x3, Swarm, Vision, Router/Budget/Adversarial Guard, Updater, Sync server/peers, Voice, Google OAuth, Offline OCR/TTS/Models, Dreaming, Factory Reset, License, Permissions, Channels, Diagnostics/Auto-Heal). | **`MOCK`/`PARTIAL`** |
| 26 | `help` | Ajuda (F1) | Single static Markdown text. Missing accent-insensitive search, 3 tabs, 14 deep-linked chapters, 5 troubleshooting cards. | **`PARTIAL`** |

---

## 4. Ten Native PE64 Binaries (`build/SHA256SUMS`, 11 entries incl. `lumeclaw.ico`)

All 10 executables are compiled with `--icon assets/lumeclaw.ico` (`67,864` B, 16–256 px) and zero external runtime dependencies.

| # | Binary | Bytes | SHA-256 (prefix) | Purpose & Verification |
| :--- | :--- | ---: | :--- | :--- |
| 1 | `lumeclaw-desktop.exe` | 5,735,424 | `eceb2698...` | Win32 GUI (`PE_SUBSYSTEM=2`), 26 pages, `PerMonitorV2` manifest, `window_icon_large/small: true` |
| 2 | `lumeclaw-companion.exe` | 2,696,192 | `548861bc...` | HTTP/SSE/A2A/Sync server (`18` routes, port `18130`, Bearer CT, `.lcert`) |
| 3 | `lumeclaw-cli.exe` | 2,394,624 | `842cccc6...` | Sovereign CLI (**26 commands**, `.lcert`) |
| 4 | `lumeclaw-mcp.exe` | 1,007,616 | `caed861b...` | Framed/raw JSON-RPC 2.0 MCP host (**18 live SQLite/FS servers**, `.lcert`) |
| 5 | `lumeclaw-daemon.exe` | 986,112 | `d9c5c622...` | Cron + heartbeat daemon (`--tick`, `--loop`, cross-binary KS, `.lcert`) |
| 6 | `lumeclaw-rag.exe` | 845,824 | `671c68e6...` | Scope-isolated local RAG ingest/search (`.lcert`) |
| 7 | `lumeclaw-orchestrator.exe` | 760,832 | `55dd76be...` | 6 pipelines, Kanban, Swarm receipts, Worktree Race (`.lcert`) |
| 8 | `lumeclaw-release.exe` | 696,320 | `aaa25f31...` | `--manifest-all` (10/10 verified) & fleet checker (`.lcert`) |
| 9 | `lumeclaw-installer.exe` | 686,080 | `65a6771f...` | Pure-Lume headless installer/uninstaller (`.lcert`) |
| 10 | `lumeclaw-archmap.exe` | 302,080 | `68e928c3...` | `--scan-file` + `--scan-dir`, **`CERT_VERIFIED` (`kernel_verified: true, source_bound: true`)** |

---

## 5. MCP Servers (29 Catalog / 18 Live), 18 Skills, 26 CLI Cmds & 18 Companion Routes

- **Core MCP Live (10/10):** `lumeclaw-kanban`, `lumeclaw-agents`, `lumeclaw-skills`, `lumeclaw-pipeline-control`, `lumeclaw-swarm`, `lumeclaw-dynamic-workflows`, `lumeclaw-preview`, `lumeclaw-telegram`, `lumeclaw-toolscript`, `lumeclaw-user-question`.
- **Memory MCP Live (8/8):** `memory-search`, `knowledge-base`, `graph-search`, `repo-graph`, `local-agents`, `local-llm`, `jev-files` (path-guarded), `skills`.
- **External Integration Catalog (11/11 cataloged, Vault-gated):** OAuth/API-key integrations defined in `protocols/mcp/catalog.src` (awaiting live user credentials in Vault for online calls).
- **Built-in Skills (18/18):** `context-cleanup`, `design-taste-frontend`, `design-visual-alto-nivel`, `dreaming`, `frontend-design`, `mcp-builder`, `pdf`, `pptx`, `redesign-projetos-existentes`, `reverse-engineer-anything`, `revisao-de-decisoes`, `skill-creator`, `stitch-design-taste`, `ui-brutalista-industrial`, `ui-minimalista`, `ui-premium-veo3`, `webapp-testing`, `xlsx`.
- **CLI Commands (26/26):** `--a2a-discover`, `--a2a-submit`, `--agents-catalog`, `--chat-stream`, `--conpty-exec`, `--decision-add`, `--discover-clis`, `--doctor`, `--hardware-fit`, `--health`, `--help`, `--init-db`, `--inspect-legacy`, `--kill-switch`, `--ks-persist`, `--mcp-catalog`, `--metrics`, `--migrate-legacy`, `--policy-eval`, `--probe-sse`, `--session-tape`, `--sync-bundle-verify`, `--taint-check`, `--tape-append`, `--version`, `--win32-env`.
- **Companion Routes (18/18):** `GET /`, `GET /health`, `GET /.well-known/agent.json`, `GET /api/status`, `GET /api/agents`, `GET /api/mcp`, `GET /api/mcp/servers`, `GET /api/doctor`, `GET /api/kill-switch`, `POST /api/kill-switch`, `POST /api/policy/eval`, `POST /api/taint/check`, `POST /api/tape/append`, `POST /api/decisions`, `GET /api/stream/heartbeat`, `POST /api/sync/bundle`, `POST /api/a2a/tasks`, `GET /metrics`.

---

## 6. LUMECLAW v1.0.0 vs OmegaClaw v7.1.0

| Criterion | LUMECLAW v1.0.0 | OmegaClaw v7.1.0 |
| :--- | :--- | :--- |
| Installer size | **`4,079,318` B (~3.89 MB)** | `~744 MB` (~191x larger) |
| Runtime stack | **100% Pure Lume PE64** | Electron + Chromium + Node.js |
| Rendering engine | **Direct2D/DirectWrite native** | Browser DOM |
| SQLite engine | **OS `System32\winsqlite3.dll` (zero bundled DLL)** | Bundled native addon |
| Formal verification | **SMT (`lume prove`) + CT (`lume tv`) + `verify-binary`** | Runtime JS/TS tests |
| Desktop pages | **26 / 26 parity** (all wired to real SQLite/engines) | 26 canonical pages |
| Branded single-file setup | **Inno Setup 6 LZMA2, PT-BR/EN, `lumeclaw.ico`** | NSIS Electron installer |

---

## 7. Complete Remaining Backlog

### Bucket A — Critical Anti-Mock Desktop Waves (Immediate Priority, Zero Compiler Blocker)

See full specification in **[docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md](docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md#part-6--anti-mock-remediation-plan-6-concrete-waves-to-reach-real-zero-mock-lumeclaw)**:

- [ ] **Wave A — Zero-Freeze Responsive Shell:** Single persistent SQLite handle (eliminate 32+ open/DDL/close cycles per boot & click), async CLI discovery (remove `3,995 ms` boot freeze), background worker/async I/O off the Win32 `uikit_run` loop, real `AuthPage` login/setup (remove `"Desbloquear Direto"` bypass), real `Sidebar` pinned pages/`WorkspaceSwitcher`/sessions, full `CommandPalette`.
- [ ] **Wave B — Real Chat, Providers, Vault & Permissions:** Encrypted DPAPI/Keychain **Vault** (store usable secrets, never hashes!), live streaming **Chat** invoking real Codex/Claude/Ollama/Kimi/Grok/OpenAI-compat + Abort + `ProviderModelPicker` + `VisualDiffDrawer` + `CheckpointsDrawer` + multi-tab ConPTY, real `Settings` (`Orquestrador`, `Permissões`, `Diagnóstico`).
- [ ] **Wave C — Real Agents (107), Skills Editor, Kanban `CardModal`, Tasks & Scheduler:** Full CRUD/filter/sync/ACP on 107 seed agents, Skills create/edit/preview/catalog, Kanban multi-board + `CardModal` + attachments + deliver, `TasksPage`, full `SchedulerPage` (Agenda + Calendar + daemon runner + review).
- [ ] **Wave D — Real Arena, Codeburn/Usage, Pipeline, Workflows & MCP Manager:** Real concurrent streaming Arena, real CLI/token Codeburn analytics (zero fake `+$0.05` buttons), real Pipeline runner/sprints/auditors, real Workflows YAML/JSON recipes + cockpit + gates, real MCP add/edit/toggle/restart/OAuth/catalog.
- [ ] **Wave E — Real Knowledge RAG, Memory (8 Tabs), Repos/ArchMap, Flight Recorder & Eval Lab:** Real file/folder/URL ingestion + vector/BM25 hybrid search + chunk inspector, all 8 Memory tabs (incl. Obsidian), multi-repo CodeGraph + real scanned ArchMap, Flight Recorder waterfall/OTLP/Fork, Eval Lab runner/leaderboard/procedural rules.
- [ ] **Wave F — Real Cognitive OS v7, War-Room, A2A Server, Meetings, Browser/UIA & Channels:** Real Worktree Race, Darwin-Gödel, Night Shift, Ambient DVR, Tailscale Mesh, Calibration/Fleet Updater, editable War-Room DAG wave runner, local A2A server start/stop/QR, Meetings audio+Whisper+AI extract+publish, Browser/MCP Apps/Desktop UIA, live Channels & Logs streaming/export.

### Bucket A2 — Operational Rollout & Packaging

- [ ] **Production Ed25519 Release Signing:** Sign `release/LUMECLAW-Setup-1.0.0.exe` and `build/SHA256SUMS` with ODSI dual-key `kid 1494178398f756ce` (external signing key, never committed).
- [ ] **Tri-Machine Live Rollout:** Install and smoke-test `LUMECLAW-Setup-1.0.0.exe` on `Dell-G3` (Per-User), `NOTACER` (`100.74.196.89`, All-Users), and `950NBK` (`100.67.85.21`, Per-User).
- [ ] **11 External OAuth/API-Key MCP Server Implementations:** Live provider adapters using real encrypted Vault credentials.
- [ ] **Quality Qualification Extras:** Full `lume mcdc` / `safety-envelope` / `qualify` reports across critical security/crypto modules.

### Bucket B — Blocked on Future Lume Compiler / Stdlib Releases

- [ ] **Post-Quantum Cryptography (`ADR-009`, Ledger `426`–`436`):** `std/pqc` (`ML-KEM-768/1024`, `ML-DSA-65/87`, optional `SLH-DSA`, `SHA-3`/`SHAKE`), hybrid TLS 1.3 (`X25519MLKEM768`), and hybrid signatures (`Ed25519 + ML-DSA-65`) for releases, `omg1` licenses, E2EE Sync, and `"Verified Patch"` certs.
- [ ] **Quantum Readiness (`std/quantum`):** Verified linear `qubit` circuits (`own` no-cloning), OpenQASM 3.0/QIR integration (`qasm3-quantum` target already shipped), local statevector/Clifford simulator.
- [ ] **Full `source_bound` `--cert` on 10 / 10 Binaries:** Blocked by Lume stdlib `lcrypto_tls.src` (`[K0014]`: `lct_tls13_seq_next`, `lct_k_eqbit`) and `uibase.src` (`ui_min`, `ui_max`, `ui_abs` `checked: false`).
- [ ] **Cross-Platform Desktop Packaging:** macOS AppKit runtime (untested in Lume `2026.51.26`) and Linux X11 desktop binary builds.
- [ ] **Kernel / OS Roadmap Items `442`–`444`:** UEFI real boot, `--target x86_64-linux-elf` on Windows, interrupt handler calling heap functions.
- [ ] **Tracked Lume `2026.51.26` (`2d58656a`) Compiler / Stdlib Notes:**
  1. `lcaas` incremental `_tyann_` AST marker leak (`lumec.src:256`; `lume check --full` passes).
  2. `C:\Lume\compiler\stage1\embed.src`: 5 internal stdlib `test_lsi_diff_*` test failures on Windows.
  3. `[L0002]` `\u` escape misattributed to `json.src:5:54`.
  4. `{name}` string interpolation error misattributed to `uikit.src:595:14`.
  5. `lume run file.src -- <args>` not forwarding CLI args to `os_arg_at(1)`.
  6. `std/process` tests leaving untracked `std_process_stdin_probe` in cwd.
