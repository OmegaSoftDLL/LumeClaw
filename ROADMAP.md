# LUMECLAW — 9-Phase Execution Roadmap

> **Current Phase:** `60/60` `.src` files verified — Orchestration & Code-Intel Core Done (uncommitted); Phases 1, 2, 4-Core, 5-Router-Intel committed (`d541302`, `422e4e1`, `6098295`, `ec91f22`). Next pure-Lume layers: `protocols/{sync,channels,a2a}/` & `intelligence/cognitive-os/`.
> **Target:** 100% Pure Lume functional clone of **OmegaClaw `v7.1.0`** with zero Electron/JS/TS/Node/Python/bundled-SQLite-DLL dependencies and formal verification at every milestone.

---

## Phase Overview

| Phase | Milestone | Primary Subsystems | Formal & Quality Gates |
| :--- | :--- | :--- | :--- |
| **Phase 0** | Toolchain Validation & Bootstrap **(DONE)** | `verification/`, root config, `core/lumeclaw_boot.src` | `lume --version`, `C:\Lume\VERSION.sha256`, `lume verify` PASS, LF hygiene |
| **Phase 1** | Core Foundation, Crypto, Security & Persistence **(DONE)** | `core/{auth,crypto,security,db}` | `lume verify` (`15/15` PASS), `lume audit unsafe` (`11/13` zero unsafe) |
| **Phase 2** | Typed Bus, Multi-Runtime Orchestrator & Worktrees **(DONE)** | `protocols/ipc`, `runtime/providers` | `lume verify` (`11/11` PASS), `lume audit unsafe` (`10/10` zero unsafe) |
| **Phase 3** | Native Desktop Shell & Core Workspace UI | `desktop/{gui,os-bridge}` | `lume build --subsystem windows` (`std/winsys`), `@ui-layout` conservation proof, cold-start check |
| **Phase 4** | MCP Host/Client, 30 Pure-Lume MCP Servers & Catalog **(CORE DONE)** | `protocols/mcp`, `mcp-servers/` | `lume verify` (`10/10` PASS), RFC 7636 PKCE, zero-arg `_meta` regression |
| **Phase 5** | Memory, Local RAG, Local Sovereign AI & Code Intel **(MEMORY + RAG DONE)** | `intelligence/{memory,knowledge,code-intel}`, `runtime/local-ai` | `tiers_and_decay`, `dreaming`, `obsidian_sync`, `mgraph`, `chunker`, `retriever`, `benchmark` PASS |
| **Phase 6** | Pipelines, Dynamic Workflows, Swarm & Kanban **(CORE DONE)** | `orchestration/*` | All 6 pipelines, Design Lock, `std/cron`+`std/tz`, Swarm outbox, Kanban guards PASS |
| **Phase 7** | Router, Arena, Sync, Omnichannel, Companion, Meetings & A2A **(ROUTER + BUDGET + ARENA DONE)** | `runtime/router`, `protocols/{sync,channels,a2a}` | Exact micro-USD `budget_guard`, `router` failover proofs, `arena` PASS |
| **Phase 8** | v6/v7 Cognitive OS, Packaging, Signing & Tri-Machine Deploy | `intelligence/cognitive-os`, `distribution/`, `verification/` | `lume mcdc`, `lume safety-envelope`, `lume qualify --verify`, Ed25519 release & deploy |

---

## Detailed Phase Breakdown

### Phase 0 — Latest Lume Toolchain Validation & Bootstrap **(COMPLETED 2026-12-21)**
- **Deliverables:**
  - [x] Executed [docs/09-TOOLCHAIN-READINESS-CHECKLIST.md](docs/09-TOOLCHAIN-READINESS-CHECKLIST.md) against `C:\Lume\bin\lume.exe` (`lume 1.2.0 (edition 2026)`, `C:\Lume\DELIVERY.txt = 36922f4e`, `37` target triples).
  - [x] Mapped shipped `1.2.0` modules (`std/winsys`, `std/sqlite`, `std/persist`, `std/kv`, `std/pty`, `std/keychain`, `std/password`, `std/webauthn`, `std/redact`, `std/confine`, `std/embed`, `std/http`/`httpd`/`tls`/`websocket`, `std/web` + `--target wasm32-web-dom`, `std/audio`, `std/cron`, `std/tz`, `std/rules`, `std/supervise`, `std/lane`, `std/sysinfo`).
  - [x] Created `lume.toml`, `.gitattributes` (pure LF `\n`), `.gitignore`, and `core/lumeclaw_boot.src`.
- **Exit Criteria:** `C:\Lume\VERSION.sha256` & `C:\Lume\DELIVERY.txt` recorded (note: `lume self verify` reports `MANIFEST.sha256 not found` in delivery `36922f4e`), `lume verify core/lumeclaw_boot.src` PASS (`check`, `test 3/3`, `prove 6/6`, `fmt`, `certify 6/6`), and `lume build --subsystem windows` builds cleanly (`165,376` B).

### Phase 1 — Core Foundation, Crypto, Security & Persistence (`core/`) **(COMPLETED 2026-12-21)**
- **Deliverables:**
  - [x] `core/crypto/ct_primitives.src`: verified wrappers over `std/lcrypto_tls` & `std/encoding` (`SHA-256`, `HMAC-SHA256`, constant-time equality, `AES-256-GCM`, `ChaCha20`, `X25519`, `Ed25519`, receipt hash-chain).
  - [x] `core/security/`: `ssrf_guard.src` (OmegaClaw parity, `::ffff:` dotted & hex, metadata always blocked), `path_guard.src` (NUL/UNC/traversal/Zip-Slip/sibling-prefix), `webhook_guard.src` (`GitHub`, `Stripe`, `Standard`, `Slack`, `WhatsApp`, `Discord Ed25519`, fail-closed `401`), `redactor.src` (`std/redact` + extra keys, zero `[W0001]`), `sandbox_policy.src` (`4` profiles, fail-safe `ReadOnly`, `std/confine` limits & probe).
  - [x] `core/auth/`: `auth_service.src` (Argon2id via `std/password` + monotonic lockout laws), `secrets_vault.src` (`std/keychain` Windows Credential Manager + owner-only `fs_write_private`/`fs_is_private`), `licensing.src` (pinned ODSI Dual-Key Ed25519 public keys `1494178398f756ce` / `d736ad6bd931802b` + license key `f57539c84dc7ab0f` + enforcement laws).
  - [x] `core/db/`: `atomic_json.src` (sync + atomic rename), `kv_store.src` (`std/kv`), `schema_v178.src` (OS `System32\winsqlite3.dll` via `std/sqlite` + `lchameleon`, 37 canonical tables across 12 domains, v178 `mcp_servers.description`, SHA-256 backup), `omegaclaw_importer.src` (strict `SQLITE_OPEN_READONLY` + `PRAGMA query_only=ON`).
  - [x] `verification/phase1_gate.src`: JSON phase gate report.
- **Gates:** `lume verify --jobs=2` **`15/15` PASS** (`check`, `test`, `prove`, `fmt`, `certify` in `2m25s`), `lume run verification/phase1_gate.src` exit `0`, `lume audit unsafe` (`11/13` zero unsafe lines), `CRLF_COUNT=0`.
- **Follow-up (optional hardening):** `lume tv` (`[C0010]`) & `lume stack` on `@no_alloc` crypto kernels, plus `lx509.src` X.509v3 wrapper and `std/persist` ledgers.

### Phase 2 — Typed Command Bus, Multi-Runtime Orchestrator & Worktrees (`protocols/ipc/`, `runtime/providers/`) **(COMPLETED 2026-12-21)**
- **Deliverables:**
  - [x] `protocols/ipc/`: `commands.src` (36-domain `IpcDomain` ADT, `Command`/`IpcResult`/`ErrorCode`), `events.src` (8 typed streaming event ADTs + JSON serializer), `channels.src` (bounded FIFO backpressure channel with `QF_LIA` capacity proofs), `dispatch.src` (exhaustive `[T1002]` `match` dispatcher + redacted diagnostic errors).
  - [x] `runtime/providers/`: `registry.src` (8 orchestrator SDKs, 10 sub-agent runtimes, 40m timeout budget), `stream_parsers.src` (Anthropic SSE, OpenAI SSE, JSON-RPC 2.0, SSRF-guarded endpoints), `chat_lanes.src` (parallel lanes, FIFO queue, idle-only switch + bounded handoff), `workspace_git.src` (CWD precedence, unified diff parser, monotonic backup rewind planner, live `git` CLI probe via `std/sh`), `model_discovery.src` (30m TTL + atomic `provider-models.json` cache), `usage_limits.src` (Codex/AGY parsers + `used + remaining == 100` conservation proof).
  - [x] `verification/phase2_gate.src`: cross-module composition gate (`domains: 36`, `sdks: 8`, `subagent_runtimes: 10`).
- **Gates:** `lume verify --jobs=2` **`11/11` PASS** (`check`, `test`, `prove`, `fmt`, `certify` in `1m02s`), `lume run verification/phase2_gate.src` exit `0`, `lume audit unsafe` (`10/10` zero unsafe lines in project code), `CRLF_COUNT=0`.

### Phase 3 — Native Desktop Shell & Core Workspace UI (`desktop/`)
- **Deliverables:**
  - `desktop/os-bridge/`: Win32 native window, message loop, DPI scaling, clipboard, System Tray, global hotkeys (`Ctrl+Shift+Space`, `Ctrl+L`, `Ctrl+Shift+Esc`), ConPTY, WinRT OCR, SAPI TTS, DPAPI, UI Automation (fail-closed `[I0003]` contracts).
  - `desktop/gui/`: Conservation-proven `@ui-layout` shell with 4 semantic sidebar groups (`Operação`, `Inteligência`, `Ferramentas`, `Sistema`), `Hoje` Mission Control, `Ctrl+K` Command Palette, native `Ajuda` menu (`F1`, `Ctrl+/`), Quick-Ask window, Auth/Onboarding wizard (5 SDK choices + "Decidir depois"), Chat view (streaming Markdown/code, telemetry strip, voice button `Alt+M`), Settings, Vault, Logs, Usage/Codeburn, Permissions, and native PTY terminal widget.
  - Top-level GUI recovery boundary (zero blank-screen crashes) and non-blocking cold start.
- **Gates:** `@ui-layout` `ui_split_conservation_law` proof, `lume build --subsystem windows` (`std/winsys`) build, cold-start smoke test (`< 500 ms` to interactive shell, `0` level-50 errors).
- **Exit Criteria:** Core desktop UX is usable end-to-end with Tray, Quick-Ask, Lock/Unlock, Chat, Terminal, Settings, and Vault working natively with zero Electron/WebView.

### Phase 4 — MCP Host/Client, 30 Pure-Lume MCP Servers & Skills Catalog (`protocols/mcp/`, `mcp-servers/`) **(CORE COMPLETED 2026-12-21)**
- **Deliverables:**
  - [x] `protocols/mcp/`: `turn_binding.src` (zero-arg `_meta.lumeclaw` invariant + fail-closed allowlist), `mcp_stdio.src` (`Content-Length` framing, pool clamp `5`, silent unconfigured skip), `mcp_http.src` (SSRF-guarded URL + SSE JSON-RPC parser), `oauth_pkce.src` (RFC 7636 Appendix B `S256` vector + RFC 8252 loopback guard), `mcp_apps.src` (`ui://` sandboxed declarative A2UI projection, zero JS/HTML), `webmcp.src` (SSRF-guarded adapter + step bounds), `catalog.src` (all `29` servers / `30` dirs w/ v178 `description`).
  - [x] `mcp-servers/`: `shared/server_core.src` (JSON-RPC 2.0 core + redacted errors), `core_registry.src` (4 `v6.0.1` zero-arg `_meta` regression tools + scope-isolated `kb_search`).
  - [x] `verification/phase4_mcp_gate.src`: cross-module MCP gate (`mcp_servers_catalog: 29`, `mcp_dirs: 30`).
  - [ ] Remaining: live subprocess stdio spawning/HTTP wire loops and remaining integration server bodies.
- **Gates:** `lume verify --jobs=2` **`10/10` PASS** (`8` cached), `lume run verification/phase4_mcp_gate.src` exit `0`, `lume audit unsafe` (`9/9` zero unsafe lines in project code), `CRLF_COUNT=0`.

### Phase 5 — Memory, Local RAG, Local Sovereign AI & Code Intelligence (`intelligence/`, `runtime/local-ai/`) **(MEMORY + RAG CORE DONE 2026-12-21)**
- **Completed Deliverables:**
  - [x] `intelligence/memory/`: `tiers_and_decay.src` (L0/L1/L2, 50-line L1 proof, `QF_LIA` piecewise decay, Graphiti temporal validity, Mem0 dedup), `dreaming.src` (quarantine gate + `10..500` turn interval + `UPDATE`/`REMOVE`-only rule), `obsidian_sync.src` (CRLF->LF, YAML quoting, wikilinks, loop suppression proof, `path_guard` traversal check), `mgraph.src` (deduped wikilink extractor + node JSON).
  - [x] `intelligence/knowledge/`: `chunker.src` (overlap bounds proof + `±1` citation expansion), `retriever.src` (strict `ScopeFilter` isolation + zero-Cohere lexical/phrase reranker + SSRF URL check + `.gitignore` skips), `benchmark.src` (`0..100%` scoring + `winner_strategy`).
  - [x] `verification/phase5_router_intel_gate.src`: cross-module gate (`12` modules, `13/13` PASS w/ `runtime/router/`).
  - [ ] Remaining: `intelligence/code-intel/` (Repo-Graph, 15-lang Archmap, Reversa), `runtime/local-ai/` (Whisper/Piper/WinRT OCR/SIMD vector store).

### Phase 6 — Pipelines, Dynamic Workflows, Swarm & Kanban (`orchestration/`) **(CORE COMPLETED 2026-12-21)**
- **Completed Deliverables:**
  - [x] `orchestration/pipelines/`: `pipeline_engine.src` (`6` pipelines, max `3` concurrent auditors, monotonic advance, `pipeline:sprint-round` JSON), `dev_v2_lock.src` (Design Lock w/ escape hatch proof, UI sprint guard, CSS/W3C DTCG export), `security_bug_dedup.src` (severity order, skeptical evidence gate proof, normalized dedup key).
  - [x] `orchestration/workflows/`: `recipes.src` (4 builtins, safe interpolation, live `std/cron` + `std/tz` scheduling), `workflow_runner.src` (state machine w/ terminal immutability + fail-closed capability gate).
  - [x] `orchestration/swarm/`: `outbox_delivery.src` (idempotency suppression, retry bounds, receipt hash-chain verification).
  - [x] `orchestration/kanban/`: `kanban_engine.src` (`1B..25MiB` attachment guard + `path_guard` traversal check + event JSON).
  - [x] `intelligence/code-intel/`: `archmap_langs.src` (`15` langs + import/def counters), `repo_graph.src` (staleness, turn budget, layer classifier), `reversa_guard.src` (`ELF`/`PE`/`WASM`/`Mach-O` magic + Zip-Slip guard).
  - [x] `verification/phase6_orch_codeintel_gate.src`: cross-module gate (`11/11` PASS, `10/10` zero unsafe lines).
  - [ ] Remaining: live subprocess runners, `std/embed` VM binding, Louvain clustering, and native canvas UI (`LumeDesign Studio`, Archmap graph).

### Phase 7 — Router, Arena, Sync, Omnichannel, Companion, Meetings & A2A (`runtime/router/`, `protocols/`) **(ROUTER + BUDGET + ARENA CORE DONE 2026-12-21)**
- **Completed Deliverables:**
  - [x] `runtime/router/`: `classifier.src` (7 task kinds), `pricing_catalog.src` (exact integer micro-USD, zero IEEE-754 floats), `budget_guard.src` (daily/monthly caps, `warn`/`downgrade-free`/`block`, monotonic spend & hard-block proofs), `router.src` (5 strategies, manual override, failover-before-first-chunk proof), `arena.src` (`2..4` targets lifecycle + JSON).
  - [ ] Remaining: `protocols/sync/` (E2EE ChaCha20-Poly1305/X25519 + strict allowlist), `protocols/channels/` (Omnichannel + Web Companion 2.0), `protocols/a2a/` (Agent Cards + Tailscale Mesh), Meeting Recorder, Visual Browser Agent.

### Phase 8 — v6/v7 Sovereign Cognitive OS, Packaging, Signing & Tri-Machine Deploy (`intelligence/cognitive-os/`, `distribution/`, `verification/`)
- **Deliverables:**
  - All v6/v7 Cognitive OS features: Unified Autopilot, Event Triggers, Visual Flight Recorder & Time-Travel Fork, Procedural Memory ("Aprenda Meu Jeito"), Eval Lab, Spatial War-Room DAG Canvas, Darwin Gödel Self-Evolution, Sleep-Time Compute / Night Shift, Speculative Worktree Racing (Best-of-N), Live Workspace Context Briefing, opt-in local Ambient Recall DVR, WebMCP adapters, A2UI native renderer, Sovereign Tailscale Compute Mesh (`mesh/tool-exec`) + Ed25519 verifiable flight receipts, Closed-Loop Auto-Calibration (`Frota & Calibração` tab, persisted `lastHealth`, 1-click approve/dismiss).
  - `distribution/`: Native Windows x64 Per-User & All-Users installers (plus Linux/macOS native packages), modular optional runtime packs, differential Ed25519 block-range Fleet Updater (`HTTP Range 206`), Ed25519 release signing (`kid 1494178398f756ce`), and signed verification manifest.
  - `verification/`: Full qualification campaign (`lume mcdc`, `lume safety-envelope` for critical kernels, `lume tv-rt`, `lume qualify`, `lume qualify --verify`).
- **Gates:** Zero mocks/placeholders audit, `lume qualify --verify` PASS, Ed25519 manifest signature verified, ABI-free native binary check.
- **Exit Criteria:** Tri-machine live verification on **`Dell-G3`** (Per-User), **`NOTACER`** (`100.74.196.89` / LAN, All-Users), and **`950NBK`** (`100.67.85.21`, Per-User) with `0` errors and clean `0`-process shutdown.
