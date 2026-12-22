# LUMECLAW — Master Tracking Document (Planned, Completed & Remaining)

> **Last Updated:** 2026-12-22
> **Release Marker:** `LUMECLAW_V1_0_0_DEEP_AUDIT_26PAGE_VERIFIED_167_SRC`
> **Project Root (Isolated):** `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\59 - LUMECLAW` (`main`, `0` remotes, pure LF `\n`)
> **Parity Reference (Read-Only):** OmegaClaw `v7.1.0` (`55 - OMEGACLAW\REFERENCIA\OMEGACLAW-main`)
> **Authoritative Toolchain:** `C:\Lume\bin\lume.exe` — `lume 1.2.0 (edition 2026)`, `2026.51.26`, delivery `2d58656a` (`lume self verify`: `386` files, `manifest_verified: true`, `zero_c_required: true`)
> **Packaging Toolchain:** Inno Setup 6 (`6.7.3`)
> **Related Docs:** [ROADMAP.md](ROADMAP.md) · [ARCHITECTURE.md](ARCHITECTURE.md) · [MEMORY.md](MEMORY.md) · [memory/DECISIONS.md](memory/DECISIONS.md) · [memory/SESSIONS.md](memory/SESSIONS.md)

---

## 1. Executive Status Dashboard

| Metric | Planned | Completed / Verified | Status |
| :--- | :--- | :--- | :--- |
| Pure Lume source modules (`.src`) | 167 | **167 / 167** (0 Electron/JS/TS/Node/Python/bundled DLL) | DONE |
| Native PE64 executables (`build/*.exe`) | 10 | **10 / 10** (all with embedded `assets/lumeclaw.ico`) | DONE |
| Single-file commercial installer (`release/`) | 1 | **`LUMECLAW-Setup-1.0.0.exe`** (`4,079,318` B / ~3.89 MB) | DONE |
| Desktop GUI pages (`std/uikit` + `std/uidraw`) | 26 | **26 / 26** (4 groups, accented PT-BR, SQLite v178) | DONE |
| SQLite schema (`System32\winsqlite3.dll`) | v178 (37 tables) | **v178** (`37` tables, WAL, FK, zero bundled DLL) | DONE |
| Built-in skills (`skills/*/SKILL.md`) | 18 | **18 / 18** (rebranded to `LUMECLAW`, pure LF) | DONE |
| Seed agents catalog | 107 | **107 / 107** (17 groups, INSERT-ONLY reconciliation) | DONE |
| MCP servers (catalog / live SQLite+FS) | 29 / 18 live | **29 catalog / 18 live** (10 Core + 8 Memory; 11 external Vault-gated) | CORE DONE |
| Native CLI commands (`lumeclaw-cli.exe`) | 26 | **26 / 26** (all live-tested) | DONE |
| Companion HTTP/SSE/A2A routes | 18 | **18 / 18** (port `18130`, Bearer CT, Prometheus) | DONE |
| Verification gates (`master`, `wave27`, `wave26`, `phase3`) | 4 | **4 / 4 PASS** (`master 10/10`, `wave27 7/7`, `wave26 8/8`, `phase3 ready`) | DONE |
| Binary formal certificate (`lume verify-binary`) | 10 | **1 / 10 `source_bound`** (`lumeclaw-archmap.exe`); 9 pending Lume stdlib fixes | PARTIAL (Lume-blocked) |
| Production Ed25519 release signing (`kid 1494178398f756ce`) | 1 | Pending signing run on release host | PENDING |
| Tri-machine live deployment (`Dell-G3`, `NOTACER`, `950NBK`) | 3 | Silent install/uninstall E2E verified locally on `Dell-G3` | PENDING (rollout) |
| Post-Quantum & Quantum (`ADR-009`, Ledger `426`–`436`) | 3 phases | `qasm3-quantum` shipped; `std/pqc` & linear `qubit` pending Lume | BLOCKED (Lume roadmap) |

### Release `1.0.0` Artifact Summary

- **Single-File Installer:** `release/LUMECLAW-Setup-1.0.0.exe`
  - Size: **`4,079,318` bytes (~3.89 MB)**
  - SHA-256: `dc20fe586849fc9ee3c63bbea86a65f718d73306f49eab76818217289f7322c6`
  - Languages: **Brazilian Portuguese (`pt-BR`)** + **English**
  - Contents: All **10** icon-embedded PE64 binaries, `assets/lumeclaw.ico`, `build/SHA256SUMS` (11 entries), `README.md`, and all **18** nested `skills/*/SKILL.md` skills + uninstaller
  - Silent Install/Uninstall E2E: **PASS** (`INSTALLED_EXES=10`, `INSTALLED_SKILLS=18`, `INSTALLED_HC ok:true, pages:26, window_icon_large:true, window_icon_small:true`, `INSTALLED_MF 10/10 complete:true`, `DIR_STILL_EXISTS=False`)
- **Ready-to-Run Launcher:** `C:\Users\ricar\.omega\install-lumeclaw.ps1` (`ParseErrors=0`, `NonAscii=0`)
- **Official Brand Assets (`assets/`):** `lumeclaw.ico` (`67,864` B, 16–256 px), `lumeclaw-256.png` (`24,779` B), `lumeclaw.manifest.xml` (`PerMonitorV2`), `wizard-sidebar.bmp`, `wizard-small.bmp`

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
| **Deep Audit 26-Page Fix** | Accented PT-BR across all 26 pages, split draft/result states per page, real SQLite Kanban reload/delete, spend-by-provider chart + Budget Guard, interactive Arena/Darwin-Gödel/Race/Auto-Cal/Vault SHA-256/PIN/Sync E2EE/Prometheus/Browser fetch/A2UI/18 MCP `tools/list`, CLI count JSON fix, sidebar Lanes, searchable `Ctrl+K` palette, chat toolbar 1-row fit, `:memory:` Kanban seed fix | DONE (current commit) | `lume check --full` 6/6, `lume verify` `app_state` + `desk_theme_and_db`, `test_lc_desk_*` 4/4, 6+2 PNG screenshots audited, `master 10/10`, Setup E2E PASS |

---

## 3. Complete 26-Page Desktop Matrix (`lumeclaw-desktop.exe`)

All 26 pages use the authentic OmegaClaw `zinc-950/900/800 + violet-600/400` dark theme, collapsible sidebar (`232px <-> 60px`), global shortcuts (`Ctrl+K`, `F1`, `Ctrl+L`, `Alt+M`), searchable Command Palette (`Ctrl+K`), accented PT-BR copy, and real SQLite `v178` persistence (`%LOCALAPPDATA%\LUMECLAW\lumeclaw.db`).

### Group 1 — Operação (6 pages, `desktop/gui/views_ops.src`)

| # | Route ID | Label (PT-BR) | Backend & SQLite Wiring | Status |
| :--- | :--- | :--- | :--- | :--- |
| 1 | `hoje` | Hoje (Mission Control) | Editable workspace (`settings.workspace_dir`), Night Shift scan, Autopilot bar (`st.autopilot_draft`), KPI tiles, WASAPI probe | DONE |
| 2 | `chat` | Chat | 3 Lanes (`L1`–`L3` + sidebar switcher), `Local` / `Ollama` / `CLI` backends, Checkpoints drawer (`chat_checkpoints`), Myers Diff dock, ConPTY TerminalDock, Clear archive (`activity_log`), slash cmds | DONE |
| 3 | `meetings` | Reuniões | Live `std/audio` WASAPI mute probe, redacted meeting notes persisted in `activity_log` (`st.meeting_draft`) | DONE |
| 4 | `pipeline` | Pipeline | 6 templates, Design Lock guard (`dev_v2_lock.src`), `harness_projects` CRUD (`st.pipe_draft`), `"Avançar Round"` (`harness_rounds`) | DONE |
| 5 | `dynamic-workflow` | Workflows | 4 builtin recipes, `dynamic_workflow_definitions` (`st.wf_draft`), `"Executar Receita"` (`dynamic_workflow_runs`), `std/embed` VM caps | DONE |
| 6 | `kanban` | Kanban | 4 columns (`Backlog`, `Desenvolvimento`, `Testes`, `Concluído`), reload from `kanban_cards`, custom add (`st.kanban_draft`), move, delete selected (`lc_desk_db_delete_card`) | DONE |

### Group 2 — Inteligência (11 pages, `desktop/gui/views_intel.src`)

| # | Route ID | Label (PT-BR) | Backend & SQLite Wiring | Status |
| :--- | :--- | :--- | :--- | :--- |
| 7 | `arena` | Arena 2x-4x | `arena.src` lifecycle, dedicated `st.arena_prompt`, working `"Iniciar Batalha"`, 3 response cards, persisted winner vote (`activity_log`) | DONE |
| 8 | `war-room` | War-Room Canvas | 8-stage acyclic DAG (`std/uicanvas`), interactive node selection | DONE |
| 9 | `cognitive-os` | Cognitive OS v7 | 4 interactive tabs: Night Shift scan, Darwin-Gödel (`lc_dg_should_promote` / `lc_dg_rollback`), Worktree Race (`lc_race_pick_winner` + persisted Ambient Recall toggle), Auto-Calibração (`lc_cal_classify_health` / Approve / Reject) | DONE |
| 10 | `a2a` | Federação A2A | Live SSRF-guarded Agent Card discover (`/.well-known/agent.json`) & task submit (`POST /api/a2a/tasks`), E2EE allowlist badges, remote-tools toggle | DONE |
| 11 | `agents` | SubAgentes | 107 seed agents summary (`agents_catalog.src`), custom CRUD in `agents` (`st.agent_draft`) | DONE |
| 12 | `skills` | Skills | Real loader for all **18** `skills/<slug>/SKILL.md` files (resolves cwd and `<exe_dir>/skills/`) | DONE |
| 13 | `knowledge` | Conhecimento | Scope selector (`workspace` / `global` / `agent`), dedicated `st.kb_draft` & `st.kb_query`, `knowledge_chunks` insert & search | DONE |
| 14 | `memory` | Cérebro | Tier selector (`L0` / `L1` / `L2`), dedicated `st.mem_draft` & `st.mem_query`, `semantic_memories` filter, Obsidian LF & wikilink preview | DONE |
| 15 | `repositories` | Repositórios | Editable workspace path, recursive `repo_scanner_engine` JSON, interactive ArchMap (`std/uicanvas`), live `git status`/`git diff` Myers (`std/uidiff`) | DONE |
| 16 | `flight-recorder` | Flight Recorder | `flight_runs` list + add trace, `chat_checkpoints` list, Session Tape & Audit counters | DONE |
| 17 | `eval-lab` | Eval Lab | Dedicated `st.policy_probe`/`st.taint_probe`/`st.eval_draft`, JIT toggle, isolated result buffers, `eval_suites` CRUD | DONE |

### Group 3 — Ferramentas (5 pages, `desktop/gui/views_tools_sys.src`)

| # | Route ID | Label (PT-BR) | Backend & SQLite Wiring | Status |
| :--- | :--- | :--- | :--- | :--- |
| 18 | `mcp` | MCP Servers | Selector buttons for ALL **18 live servers** (10 Core + 8 Memory), live JSON-RPC 2.0 `tools/list` AND `tools/call` with `_meta.lumeclaw` | DONE |
| 19 | `browser` | Browser & Apps | Dedicated `st.ssrf_probe`/`st.ssrf_result`, SSRF-checked fetch + zero-JS `lc_ba_strip_tags`, A2UI `ui://` projection (`lc_uiapp_project`) | DONE |
| 20 | `design` | LumeDesign | Zinc/Violet swatches, Design Lock toggle, CSS Variables & W3C DTCG JSON exporters (`dev_v2_lock.src`) | DONE |
| 21 | `usage` | Codeburn | Real per-provider SQLite spend chart (`codex`/`claude`/`ollama`/`gemini`/`kimi`/`grok`), provider record buttons, `budget_guard.src` + persisted daily cap | DONE |
| 22 | `scheduler` | Agendador | Live `std/cron` 5-field validation (`lc_rec_next_cron_run`), `scheduled_tasks` CRUD | DONE |

### Group 4 — Sistema (4 pages, `desktop/gui/views_tools_sys.src`)

| # | Route ID | Label (PT-BR) | Backend & SQLite Wiring | Status |
| :--- | :--- | :--- | :--- | :--- |
| 23 | `vault` | Vault | Fail-closed redaction on Lock/KS, SHA-256 secret metadata CRUD (NEVER cleartext), custom Lock PIN change (`ct_pin_diff_mask` persisted in SQLite) | DONE |
| 24 | `logs` | Logs | `"Atualizar Logs"`, live `"Métricas Prometheus"` (`std/observe` 0.0.4), `audit_log` list, live JSON telemetry snapshot | DONE |
| 25 | `settings` | Configurações | 4 tabs: Geral & SDK (Ollama persist, 6 SDKs, real JSON CLI count), Canais & Companion, Segurança & KS, **Sync E2EE** live X25519+AES-256-GCM test | DONE |
| 26 | `help` | Ajuda (F1) | Full accented PT-BR manual, global shortcuts, 4-group index, LUMECLAW vs OmegaClaw comparison table | DONE |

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

### Bucket A — Ready / No Compiler Blocker (Post-1.0 Operational & Optional Extensions)

- [ ] **Production Ed25519 Release Signing:** Sign `release/LUMECLAW-Setup-1.0.0.exe` and `build/SHA256SUMS` with ODSI dual-key `kid 1494178398f756ce` (external signing key, never committed).
- [ ] **Tri-Machine Live Rollout:** Install and smoke-test `LUMECLAW-Setup-1.0.0.exe` on `Dell-G3` (Per-User), `NOTACER` (`100.74.196.89`, All-Users), and `950NBK` (`100.67.85.21`, Per-User).
- [ ] **11 External OAuth/API-Key MCP Server Implementations:** Live provider adapters (GitHub, Linear, Slack, Google Workspace, Notion, Postgres, etc.) using user-supplied Vault credentials.
- [ ] **Live Multi-Machine Tailscale Sync & WebRTC/Meetings Transcription:** Wire `live_sync_engine` daemon loop across real Tailnet peers and integrate local Whisper/Piper binary pipelines for full offline voice-to-text/TTS.
- [ ] **Advanced Code-Intel & UI Enhancements:** Louvain community clustering in `archmap_engine.src`, live LSP 3.17 stdio wire loop (`lsp_bridge.src`), OTel GenAI Flamegraph view inside `Flight Recorder`, UIA-first Computer Use driver, and opt-in local Screen/Audio memory with `Ctrl+Shift+Esc` Panic Wipe.
- [ ] **Quality Qualification Extras:** Full `lume mcdc` / `safety-envelope` / `qualify` reports across critical security/crypto modules.
- [ ] **Interactive `Kanban` Board Tuning:** Expose horizontal column-width control in `std/uiboard` or compact card labels so all 4 columns sit without horizontal scroll at `1360x840`.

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
