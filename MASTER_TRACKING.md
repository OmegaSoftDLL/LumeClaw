# LUMECLAW — Master Tracking Document (Planned, Completed & Remaining)

> **Last Updated:** 2026-12-22
> **Release Marker:** `LUMECLAW_V1_0_0_WAVE8_AUDIT_REMEDIATED_2026_12_22`
> **Honest Parity Spec (Item-by-Item, Page-by-Page):** **[docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md](docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md)** — audit of ALL **32 OmegaClaw `v7.1.0` pages**, **73 IPC namespaces / 740 methods**, and the 6-Wave Plan (Waves A–F).
> **Independent Audit Report:** **[docs/11-AUDITORIA-ANTIGRAVITY-GAP-OMEGACLAW.md](docs/11-AUDITORIA-ANTIGRAVITY-GAP-OMEGACLAW.md)** — P0.1–P0.12, Wave 8 features (TOTP RFC 6238, 8 PTY tabs, chat queue/attachments/voice STT, auto `conversation_id` persistence, 6-tab Settings, real Worktree Race, Darwin-Gödel promote/rollback, Calibration proposals, fleet manifest check), clean JSONL streaming + real token usage for `codex`/`grok-cli`/`agy`, JSON `--ai-chat` for CLI providers (daemon-compatible), dynamic Datalog policy + real target paths, async `--seed-agents`, continuous daemon `--loop` (`max_ticks=0`), and matching `build/SHA256SUMS` + `release/SHA256SUMS` are verified. **See remaining honest gaps below (do not claim 100% Electron/WebView2 parity).**
> **Project Root (Isolated):** `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\59 - LUMECLAW` (`main`, `0` remotes, pure LF `\n`)
> **Parity Reference (Read-Only):** OmegaClaw `v7.1.0` (`55 - OMEGACLAW\REFERENCIA\OMEGACLAW-main`)
> **Authoritative Toolchain:** `C:\Lume\bin\lume.exe` — `lume 1.2.0 (edition 2026)`, `2026.51.26`, delivery `2d58656a` (`lume self verify`: `386` files, `manifest_verified: true`, `zero_c_required: true`)
> **Packaging Toolchain:** Inno Setup 6 (`6.7.3`)
> **Related Docs:** [ROADMAP.md](ROADMAP.md) · [ARCHITECTURE.md](ARCHITECTURE.md) · [MEMORY.md](MEMORY.md) · [memory/DECISIONS.md](memory/DECISIONS.md) · [memory/SESSIONS.md](memory/SESSIONS.md)

---

## 1. Executive Status Dashboard

| Metric | Planned | Completed / Verified | Status |
| :--- | :--- | :--- | :--- |
| Pure Lume source modules (`.src`) | 167+ | **180 `.src` on disk** (added `core/auth/totp_rfc6238.src`; deleted `views_intel.src` & `views_tools_sys.src`; 0 Electron/JS/TS/Node/Python/bundled DLL) | DONE |
| Native PE64 executables (`build/*.exe`) | 10 | **10 / 10** (all rebuilt with embedded `assets/lumeclaw.ico`, `NONZERO_ERR_COUNT=0`) | DONE |
| Single-file commercial installer (`release/`) | 1 | **`LUMECLAW-Setup-1.0.0.exe`** (`4,403,174` B / ~4.20 MB, SHA-256 `b971c095ebd0af7042f28585ce5469f5a1b1beae4c6b9fa79c896cb80af929a5`, matches `release/SHA256SUMS`; unsigned — prod Ed25519 signing pending) | PARTIAL |
| Desktop GUI pages (`std/uikit` + `std/uidraw`) | 32 (OmegaClaw `v7.1.0`) | **29 routes live** (`--headless-check` `ok:true, pages:29, agents_seeded:107, boot_ms:974` [`841` installed], `--p0-self-test` `{"ok":true}`); TOTP, 8 PTY tabs, chat queue/attach/voice, auto `conversation_id`, 6-tab Settings, real Worktree Race, Darwin-Gödel promote/rollback, calibration proposals, fleet manifest check wired. Lighter than Electron/WebView2 (see full open list below) | PARTIAL |
| SQLite schema (`System32\winsqlite3.dll`) | v178 (37 + ext tables) | **v178** (`37` base + `19` ext tables incl. `scheduled_task_meta` & `calibration_proposals`, single persistent handle) | DONE |
| Built-in skills (`skills/*/SKILL.md`) | 18 | **18 / 18** (rebranded to `LUMECLAW`, pure LF) | DONE |
| Seed agents catalog | 107 | **107 / 107** (17 groups, async `--seed-agents` in `boot-hydrate`) | DONE |
| MCP servers (catalog / live SQLite+FS) | 29 / 29 | **29 catalog / 18 live** (10 Core + 8 Memory; 11 external OAuth MCP servers NOT live-wired) | PARTIAL (18/29 live) |
| Native CLI commands (`lumeclaw-cli.exe`) | 40 | **40 / 40** (`--ai-stream`/`--ai-chat` live-verified for `codex`/`grok-cli`/`agy`; `kimi-cli` & `ollama` NOT live-verified in this build) | PARTIAL |
| Companion HTTP/SSE/A2A routes | 18 | **18 / 18** (port `18130`, Bearer CT, Prometheus) | DONE |
| Verification gates (`master`, `wave27`, `wave26`, `phase3`) | 4 | **4 / 4 EXIT 0** (updated to dynamic `desktop_pages: 29` and `cli_commands: 40`) | DONE |
| Binary formal certificate (`lume verify-binary`) | 10 | **2 / 10 `badge: "verified"`** (`lumeclaw-archmap.exe` `68e928c3...` & `lumeclaw-installer.exe` `65a6771f...`); other 8 built without `.lcert` (`[K0014]` in `lcrypto_tls.src`/`ote`/`vex` & `uibase.src`) | PARTIAL (Lume-blocked) |
| Production Ed25519 release signing (`kid 1494178398f756ce`) | 1 | Pending signing run on release host | PENDING |
| Tri-machine live deployment (`Dell-G3`, `NOTACER`, `950NBK`) | 3 | Silent install/uninstall E2E verified locally on `Dell-G3` | PENDING (rollout) |
| Post-Quantum & Quantum (`ADR-009`, Ledger `426`–`436`) | 3 phases | `qasm3-quantum` shipped; `std/pqc` & linear `qubit` pending Lume | BLOCKED (Lume roadmap) |

### Release `1.0.0` Artifact Summary (Rebuilt 2026-12-22)

- **Single-File Installer:** `release/LUMECLAW-Setup-1.0.0.exe`
  - Size: **`4,403,174` bytes (~4.20 MB)**
  - SHA-256: `b971c095ebd0af7042f28585ce5469f5a1b1beae4c6b9fa79c896cb80af929a5` (verified match in `release/SHA256SUMS` and `BUILD_HASH_ALL_MATCH=True`!)
  - Languages: **Brazilian Portuguese (`pt-BR`)** + **English**
  - Contents: All **10** icon-embedded PE64 binaries, `assets/lumeclaw.ico`, `build/SHA256SUMS` (11 entries, pure LF), `README.md`, and all **18** nested `skills/*/SKILL.md` skills + uninstaller
  - Silent Install/Uninstall E2E: **PASS** (`SILENT_INSTALL_EXIT=0`, `INSTALLED_EXES=10`, `INSTALLED_SKILLS=18`, `INSTALLED_CLI_VERSION command_count:40`, `INSTALLED_P0={"ok":true}`, `INSTALLED_HC ok:true, pages:29, agents_seeded:107, boot_ms:841, window_icon_large:true, window_icon_small:true`, `SILENT_UNINSTALL_EXIT=0`, `LEFTOVER_COMPANION=0`; note: `DIR_STILL_EXISTS=True` immediately at 800ms before Inno's temp uninstaller finished removing the empty dir)
- **Ready-to-Run Launcher:** `C:\Users\ricar\.omega\install-lumeclaw.ps1` (`ParseErrors=0`, `NonAscii=0`)
- **Official Brand Assets (`assets/`):** `lumeclaw.ico` (`67,864` B, 16–256 px), `lumeclaw-256.png` (`24,779` B), `lumeclaw.manifest.xml` (`PerMonitorV2`), `wizard-sidebar.bmp`, `wizard-small.bmp`

### Live Agent Verification & Honest Remaining Limitations (2026-12-22)

- **Live `lumeclaw-cli.exe --ai-stream` & `--ai-chat` Verified on Windows (clean JSONL, zero banners/warnings):**
  - **`codex`:** `Oi` + `{"ok":true,"tokens_in":20619,"tokens_out":5,"usage_reported":true,"conversation_id":"01a29f23-9ba6-7931-99c3-0d2cd84ca2c3"}` (`exec --skip-git-repo-check --json - < file 2>nul`, zero prompt on argv).
  - **`grok-cli`:** `oi` + `{"ok":true,"tokens_in":63446,"tokens_out":52,"usage_reported":true,"conversation_id":"01a29f23-b7b4-7e11-aab1-135280a7b512"}` (`--prompt-file file --output-format stream-json`, zero prompt on argv).
  - **`agy` (`--ai-stream`):** `oi` + `{"ok":true,"tokens_in":32862,"tokens_out":85,"usage_reported":true,"conversation_id":"7cb15662-53d1-4a71-83ab-8f18ac289c95"}` (`{"event":"user","message":{"content":...}}\r\n`, zero temp files).
  - **`agy` (`--ai-chat`, JSON for daemon):** `{"ok":true,"provider":"agy","text":"oi\n","tokens_in":32858,"tokens_out":76,"usage_reported":true,"conversation_id":"7fbea219-330b-43bb-8426-bcfd9a4d8526","err":""}`.
  - **`kimi-cli`:** JSONL parser updated for `--output-format stream-json`, **still passes prompt via `-p <prompt>` on argv** (no `--prompt-file` flag in `kimi 2.4.1`), and local auth grant is currently invalid on this machine (`The provided authorization grant is invalid`).
  - **`ollama`:** Local server (`127.0.0.1:11434`) was offline during this verification run.
- **Lume Toolchain Items:** `pendência 564` (Windows MSYS `/c/...` path fix planned after `2026.51.27`; `lc_ajob_win_path`/`lc_aie_win_path` active); `[C0009]` `std/hash` `hmac_sha1` tainted by `secret_*` parameter names (renamed to `key_raw`/`key_b32`, final OTP check uses `lc_crypto_ct_eq`); 6 unrelated stdlib test failures (`test_capture_open_and_frames`, `test_calls_and_sessions_run_confined_node`, `test_every_language_runs_confined`, `test_run_flags_reach_the_compiler`, `test_isolated_c_when_installed`, `test_isolated_cpp_when_installed` / `test_stack_limit`).
- **Remaining Honest Product Scope Notes (vs Electron OmegaClaw `v7.1.0`):** No embedded Chromium/WebView2, no WinRT OCR (Ambient DVR uses PowerShell window titles), no local Whisper binary (voice STT posts to OpenAI/Groq Whisper API with Keychain key), channel toggles persist flags (continuous external bot polling needs valid Vault bot tokens), `8/10` binaries lack `verified` `.lcert` due to `[K0014]` in Lume stdlib (`lcrypto_tls.src`/`ote`/`vex` & `uibase.src`), and `Limpar` wraps to a second Chat toolbar row at 1360px width.

### Known Limitations & Open Pendencies (NOT Completed)

> **Honesty Mandate (2026-12-22):** Never mark any item below as `DONE` or complete until it is implemented, live-verified, and free of the listed caveat.

| # | Area | Status | Exact Limitation / Pending Work |
| :--- | :--- | :--- | :--- |
| 1 | **`kimi-cli` (`2.4.1`)** | `NOT VERIFIED` | Still passes prompt via `-p <prompt>` on argv (`kimi 2.4.1` has no `--prompt-file` flag); local auth grant on `Dell-G3` returned invalid (`The provided authorization grant is invalid`), so live execution was NOT verified. |
| 2 | **`ollama` local** | `NOT VERIFIED` | Local server (`127.0.0.1:11434`) was offline during verification; not live-tested in this build. |
| 3 | **Omnichannel (`Telegram`, `Discord`, `Slack`, `WhatsApp`)** | `PARTIAL` | Settings toggles persist SQLite flags + Keychain token slots only; there is NO live continuous polling/webhook daemon yet. |
| 4 | **Voice STT (`--audio-transcribe`)** | `PARTIAL` | Requires an OpenAI or Groq API key in the OS Keychain; there is NO local Whisper binary and NO live microphone capture inside the GUI. |
| 5 | **Browser & Apps** | `PARTIAL` | SSRF-guarded HTTP fetch + declarative `ui://` projection only; NO embedded Chromium/WebView2 runtime (cannot render full JS apps). |
| 6 | **Ambient DVR** | `PARTIAL` | On-demand PowerShell foreground window titles only; NO continuous capture daemon and NO WinRT OCR. |
| 7 | **Desktop UI vs OmegaClaw `v7.1.0`** | `PARTIAL` | `29` routes vs OmegaClaw's `32` pages; `Limpar` wraps to a 2nd Chat toolbar row at `1360px`; deeper Electron/WebView2 workflows remain lighter/partial. |
| 8 | **Binary Formal Certificates (`lume verify-binary`)** | `BLOCKED (Lume)` | Only **`2/10`** (`lumeclaw-archmap.exe`, `lumeclaw-installer.exe`) have `badge: "verified"`; the other **`8/10`** lack `.lcert` due to Lume `[K0014]` in `lcrypto_tls.src`/`ote`/`vex` and `uibase.src`. |
| 9 | **TOTP (`core/auth/totp_rfc6238.src`)** | `PARTIAL (Caveat)` | `std/hash` `hmac_sha1` and Base32 decode are **NOT constant-time** in the key — confirmed by Lume dev (**`pendência 571`**, CT HMAC planned after `2026.51.27`). Renaming `key_raw`/`key_b32` suppresses `[C0009]` but NOT the timing risk; only final 6-digit OTP comparison uses constant-time `lc_crypto_ct_eq` (constant-time alternative today: `std/lcrypto_tls` `lcs_*`, e.g., SHA-256 TOTP). |
| 10 | **External MCP Servers (`11/29`)** | `NOT DONE` | `18/29` local SQLite/FS MCP servers are live; `11/29` external OAuth/third-party MCP adapters are NOT live-wired. |
| 11 | **Lume Toolchain Open Items** | `BLOCKED (Lume)` | `pendência 564` (Windows MSYS `/c/...` paths — fix planned after `2026.51.27`), **`pendência 571`** (constant-time `std/hash` HMAC planned after `2026.51.27`), `6` unrelated stdlib test failures (`std/capture`, `std/confine`, `test_stack_limit`), and post-`2026.51.26` roadmap items `426`–`436` / `442`–`444` (`std/pqc`, hybrid TLS 1.3, linear `qubit`, etc.). |
| 12 | **Production Ed25519 Signing** | `PENDING` | Release installer (`release/LUMECLAW-Setup-1.0.0.exe`) is NOT signed with production Ed25519 release key (`kid 1494178398f756ce`) yet. |
| 13 | **Tri-Machine Fleet Rollout** | `PENDING` | Tested locally on `Dell-G3` only; rollout to `NOTACER` (`100.74.196.89`) and `950NBK` (`100.67.85.21`) has NOT been executed yet. |
| 14 | **Silent Uninstall E2E Timing** | `MINOR CAVEAT` | `DIR_STILL_EXISTS=True` was observed at 1200ms after `unins000.exe` exited, before Inno Setup's temp uninstaller finished removing the empty install directory. |
| 15 | **`uisoft` Password Bullet Glyph** | `MINOR CAVEAT` | Password/secret fields are masked (`ui_input_with(..., password: 1)` + eye toggle), but in software renderer `uisoft`, `std/uitext`'s `•` bullet renders as `□` rectangles. |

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
| 1 | `lumeclaw-desktop.exe` | 6,352,896 | `f595ad86...` | Win32 GUI (`PE_SUBSYSTEM=2`), 29 routes, `PerMonitorV2`, `--p0-self-test` OK, `window_icon_large/small: true` |
| 2 | `lumeclaw-companion.exe` | 2,696,192 | `548861bc...` | HTTP/SSE/A2A/Sync server (`18` routes, port `18130`, Bearer CT) |
| 3 | `lumeclaw-cli.exe` | 2,566,144 | `3c8e058b...` | Sovereign CLI (**37 commands**, live-tested `agy`/`codex`/`grok-cli` `--ai-stream`, `--otlp-push`, `--git-revert`) |
| 4 | `lumeclaw-mcp.exe` | 1,007,616 | `caed861b...` | Framed/raw JSON-RPC 2.0 MCP host (**18 live SQLite/FS servers**) |
| 5 | `lumeclaw-daemon.exe` | 2,315,264 | `9f374256...` | Due-cron `--tick` & `--loop` daemon (60s idempotency, KS halt) |
| 6 | `lumeclaw-rag.exe` | 845,824 | `671c68e6...` | Scope-isolated local RAG ingest/search |
| 7 | `lumeclaw-orchestrator.exe` | 760,832 | `55dd76be...` | 6 pipelines, Kanban, Swarm receipts, Worktree Race |
| 8 | `lumeclaw-release.exe` | 696,320 | `aaa25f31...` | `--manifest-all` & fleet checker |
| 9 | `lumeclaw-installer.exe` | 686,080 | `65a6771f...` | Pure-Lume headless installer/uninstaller |
| 10 | `lumeclaw-archmap.exe` | 302,080 | `68e928c3...` | `--scan-file` + `--scan-dir`, **`CERT_VERIFIED` (`kernel_verified: true, source_bound: true`)** |

---

## 5. MCP Servers (29 Catalog / 18 Live), 18 Skills, 37 CLI Cmds & 18 Companion Routes

- **Core MCP Live (10/10):** `lumeclaw-kanban`, `lumeclaw-agents`, `lumeclaw-skills`, `lumeclaw-pipeline-control`, `lumeclaw-swarm`, `lumeclaw-dynamic-workflows`, `lumeclaw-preview`, `lumeclaw-telegram`, `lumeclaw-toolscript`, `lumeclaw-user-question`.
- **Memory MCP Live (8/8):** `memory-search`, `knowledge-base`, `graph-search`, `repo-graph`, `local-agents`, `local-llm`, `jev-files` (path-guarded), `skills`.
- **External Integration Catalog (11/11 cataloged, Vault-gated):** OAuth/API-key integrations defined in `protocols/mcp/catalog.src` (awaiting live user credentials in Vault for online calls).
- **Built-in Skills (18/18):** `context-cleanup`, `design-taste-frontend`, `design-visual-alto-nivel`, `dreaming`, `frontend-design`, `mcp-builder`, `pdf`, `pptx`, `redesign-projetos-existentes`, `reverse-engineer-anything`, `revisao-de-decisoes`, `skill-creator`, `stitch-design-taste`, `ui-brutalista-industrial`, `ui-minimalista`, `ui-premium-veo3`, `webapp-testing`, `xlsx`.
- **CLI Commands (37/37):** `--a2a-discover`, `--a2a-submit`, `--agents-catalog`, `--agy-status`, `--ai-chat`, `--ai-stream`, `--ambient-snapshot`, `--chat-stream`, `--conpty-exec`, `--decision-add`, `--discover-clis`, `--doctor`, `--git-diff`, `--git-revert`, `--git-worktrees`, `--hardware-fit`, `--health`, `--help`, `--init-db`, `--inspect-legacy`, `--kill-switch`, `--ks-persist`, `--mcp-catalog`, `--metrics`, `--migrate-legacy`, `--otlp-push`, `--policy-eval`, `--probe-sse`, `--provider-test`, `--repo-scan`, `--session-tape`, `--sync-bundle-verify`, `--taint-check`, `--tape-append`, `--vault-audit`, `--version`, `--win32-env`.
- **Companion Routes (18/18):** `GET /`, `GET /health`, `GET /.well-known/agent.json`, `GET /api/status`, `GET /api/agents`, `GET /api/mcp`, `GET /api/mcp/servers`, `GET /api/doctor`, `GET /api/kill-switch`, `POST /api/kill-switch`, `POST /api/policy/eval`, `POST /api/taint/check`, `POST /api/tape/append`, `POST /api/decisions`, `GET /api/stream/heartbeat`, `POST /api/sync/bundle`, `POST /api/a2a/tasks`, `GET /metrics`.

---

## 6. LUMECLAW v1.0.0 vs OmegaClaw v7.1.0

| Criterion | LUMECLAW v1.0.0 | OmegaClaw v7.1.0 |
| :--- | :--- | :--- |
| Installer size | **`4,350,191` B (~4.15 MB)** | `~744 MB` |
| Runtime stack | **100% Pure Lume PE64** | Electron + Chromium + Node.js |
| Rendering engine | **Direct2D/DirectWrite native (`uisoft` + `uidraw`)** | Browser DOM |
| SQLite engine | **OS `System32\winsqlite3.dll` (zero bundled DLL)** | Bundled native addon |
| Formal verification | **SMT (`lume prove`) + `verify-binary` (`archmap` verified)** | Runtime JS/TS tests |
| Desktop routes | **29 routes (`PARTIAL` vs 32 full OmegaClaw pages — see `docs/11` Sec 5)** | 32 canonical pages |
| Branded single-file setup | **Inno Setup 6 LZMA2, PT-BR/EN, `lumeclaw.ico`, `release/SHA256SUMS` matched** | NSIS Electron installer |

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
