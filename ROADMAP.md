# LUMECLAW — 9-Phase Execution Roadmap

> **Current Phase:** Phase 4 Core MCP Complete (`10/10` `.src` files verified; Phases 1–2 committed at `d541302`, `422e4e1`) — Continuing on Lume-upgrade-independent pure-Lume layers (`intelligence/` or `runtime/router/`).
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
| **Phase 5** | Memory, Local RAG, Local Sovereign AI & Code Intel | `intelligence/{memory,knowledge,code-intel}`, `runtime/local-ai` | Scope isolation, decay/temporal proofs, SIMD recall accuracy, 15-lang Archmap parity |
| **Phase 6** | Pipelines, Dynamic Workflows, Swarm & Kanban | `orchestration/*` | All 6 pipelines + `LumeDesign Studio` lock, workflow sandbox, swarm receipt proofs |
| **Phase 7** | Router, Arena, Sync, Omnichannel, Companion, Meetings & A2A | `runtime/router`, `protocols/{sync,channels,a2a}` | `money[USD]` budget bounds, failover tests, E2EE roundtrip, webhook `401` fail-closed |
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

### Phase 5 — Memory, Local RAG, Local Sovereign AI & Code Intelligence (`intelligence/`, `runtime/local-ai/`)
- **Deliverables:**
  - `intelligence/memory/`: `SOUL`/`RULES`/`USER`/`MEMORY`/`BOOTSTRAP`/`LUMECLAW.md`, Letta `L0`/`L1`/`L2`, Graphiti temporal validity, Mem0 atomic dedup, Gate & Turn-Based Dreaming, Obsidian bidirectional sync (`[[wikilinks]]`, CRLF-safe, loop-free watcher), Memory Graph (`mgraph` canvas view).
  - `intelligence/knowledge/`: Local RAG (AST/Code & Markdown chunking, 4-mode upload, Global/Workspace/Agent scope isolation, Chunk Inspector, `±1` citations, benchmark dashboard).
  - `runtime/local-ai/`: Local hash/SIMD embeddings, zero-Cohere native local reranker, optional `lume_llm_core.src` inference, SHA-256 verified Local Model Manager, WinRT OCR, Whisper STT, Piper/SAPI TTS, hands-free Voice Companion (VAD + barge-in + screen awareness).
  - `intelligence/code-intel/`: Pure-Lume Repo-Graph/CodeGraph, 15-language Archmap parser + Louvain communities + tour generator + native graph canvas, and `lume_reversa_engine.src` binary lifter + optional external Ghidra CLI bridge.
- **Gates:** Cross-scope RAG isolation proofs, Obsidian YAML/CRLF roundtrip tests, local reranker ranking tests, memory decay & temporal validity `QF_LIA` proofs.
- **Exit Criteria:** All Intelligence pages (`Memory`, `Graph`, `Knowledge`, `Repositories`, `Archmap`) operate natively with full local sovereignty.

### Phase 6 — Pipelines, Dynamic Workflows, Swarm & Kanban (`orchestration/`)
- **Deliverables:**
  - `orchestration/pipelines/`: All 6 structured pipelines (`development`, `development-v2` 17-phase + `LumeDesign Studio` vector canvas & Design Lock + W3C DTCG/CSS/Tailwind/WCAG/SVG export, `feature`, `security` 7-auditor parallel + skeptical validators, `architecture-review` 11-phase, `bug` 9-phase 3-agent parallel) + Harness Planner/Coder/Evaluator loop.
  - `orchestration/workflows/`: Conversational Dynamic Workflows (authored & verified in Lume `std/embed` sandbox with step/memory limits!), gates, narrator, cockpit (`Stream`/`Execution`/`Cost`/`Outputs`/`Timeline`), `pipeline:sprint-round` events, and declarative YAML/JSON Workflow Recipes.
  - `orchestration/swarm/`: Parallel Swarm runner, generic roles, worker bridge, delivery outbox, aggregation policy, receipts.
  - `orchestration/kanban/`: Native per-repo Kanban boards, cards, attachments, events, drag/move actions, and agent actor.
- **Gates:** Design Lock immutability & escape-hatch tests, sandbox escape refusal tests, swarm receipt & outbox recovery tests, Kanban `nosniff`/path guards.
- **Exit Criteria:** End-to-end execution of at least one full sprint across Pipeline, Dynamic Workflow, Swarm, and Kanban views.

### Phase 7 — Router, Arena, Sync, Omnichannel, Companion, Meetings & A2A (`runtime/router/`, `protocols/`)
- **Deliverables:**
  - `runtime/router/`: Auto-Router (5 strategies, classifier, failover), exact `decimal`/`money[USD]` Budget Guard with `QF_LIA` spend-limit proofs, Multi-Model Arena (`2x–4x` parallel streaming + voting + Continue in Chat), Dual-Model Adversarial Guard.
  - `protocols/sync/`: E2EE Multi-PC Sync (ChaCha20-Poly1305 + X25519 + QR pairing + `.lumesync` export/import + `.conflict-<ts>.md` merge + strict allowlist excluding licensing/auth).
  - `protocols/channels/`: Omnichannel Gateway (Telegram, Discord, Slack HMAC, WhatsApp — fail-closed `401`) and Web Companion 2.0 (`std/httpd` + `std/websocket` + `std/web` `--target wasm32-web-dom` client, ~34 KB gzipped, 256-bit constant-time Bearer token, IP rate limit, remote approvals/gates/diffs).
  - Local Meeting Recorder (`std/audio` WASAPI `"mic"` + `"loopback"` -> STT + action items + memory hooks), native projected Visual Browser Agent (strict `http:`/`https:` allowlist, SSRF guard, auto-hide), and A2A Protocol Agent Cards + task dispatch.
- **Gates:** `lume prove` on `money[USD]` Budget Guard math, fail-closed `401` webhook matrix, E2EE roundtrip & allowlist exclusion proofs, rate-limiter tests.
- **Exit Criteria:** Sync pairs cleanly between two LUMECLAW nodes without leaking secrets or license data; Budget Guard enforces hard blocks with zero floating-point drift.

### Phase 8 — v6/v7 Sovereign Cognitive OS, Packaging, Signing & Tri-Machine Deploy (`intelligence/cognitive-os/`, `distribution/`, `verification/`)
- **Deliverables:**
  - All v6/v7 Cognitive OS features: Unified Autopilot, Event Triggers, Visual Flight Recorder & Time-Travel Fork, Procedural Memory ("Aprenda Meu Jeito"), Eval Lab, Spatial War-Room DAG Canvas, Darwin Gödel Self-Evolution, Sleep-Time Compute / Night Shift, Speculative Worktree Racing (Best-of-N), Live Workspace Context Briefing, opt-in local Ambient Recall DVR, WebMCP adapters, A2UI native renderer, Sovereign Tailscale Compute Mesh (`mesh/tool-exec`) + Ed25519 verifiable flight receipts, Closed-Loop Auto-Calibration (`Frota & Calibração` tab, persisted `lastHealth`, 1-click approve/dismiss).
  - `distribution/`: Native Windows x64 Per-User & All-Users installers (plus Linux/macOS native packages), modular optional runtime packs, differential Ed25519 block-range Fleet Updater (`HTTP Range 206`), Ed25519 release signing (`kid 1494178398f756ce`), and signed verification manifest.
  - `verification/`: Full qualification campaign (`lume mcdc`, `lume safety-envelope` for critical kernels, `lume tv-rt`, `lume qualify`, `lume qualify --verify`).
- **Gates:** Zero mocks/placeholders audit, `lume qualify --verify` PASS, Ed25519 manifest signature verified, ABI-free native binary check.
- **Exit Criteria:** Tri-machine live verification on **`Dell-G3`** (Per-User), **`NOTACER`** (`100.74.196.89` / LAN, All-Users), and **`950NBK`** (`100.67.85.21`, Per-User) with `0` errors and clean `0`-process shutdown.
