# LUMECLAW — 9-Phase Execution Roadmap

> **Current Phase:** **`v1.0.0` FIRST-CLASS `claude-cli` + `agy` & `cf57c81` AUDIT ITEMS 1–9 — `PARTIAL` (2026-12-22): `29/32` Desktop routes (first-class `claude-cli` + `agy`, live `--discover-models` dynamic pickers with **`54` models across 5 CLIs** on host: `agy` 23, `claude-cli` 14 via zero-token `control_request` `initialize`, `codex` 9, `grok-cli` 4, `kimi-cli` 4; `DESC` rewind + git HEAD SHA checkpoint, async model-assisted compaction, expanded Night Shift + daemon scheduler, parallel 2–4 candidate Race w/ diff scoring, War Room parallel waves, distinct pipeline phases + artifact writer, `kb-search` composite PK/512-dim/500-chunk + async scope switch, upgraded ArchMap parser, per-device Keychain Ed25519 mesh receipt, honest `ui_disabled(true)` on Item 10 unhosted surfaces; `--headless-check` `boot_ms: 699` build / `789` installed, `--p0-self-test` `{"ok":true}`), `49` CLI commands, `10` PE64 executables (`lumeclaw-release.exe --manifest-all build` `10/10, certs_present: 2`; `2/10` `badge: "verified"`: `lumeclaw-archmap.exe` `6816347e...`, `lumeclaw-installer.exe` `65a6771f...`), `18` built-in skills, `release/LUMECLAW-Setup-1.0.0.exe` (`4,567,120` B, SHA-256 `5e1d029b9a01848c55745e4d97a4ae33bc6ce40cb25363f39933d941258ed812`, matched in `release/SHA256SUMS`, `DIR_STILL_EXISTS=False`, `LEFTOVER_COMPANION=0`). Note: `docs/11` Section 8 audited `fd70bbe`, not `cf57c81`.**
> **Master Tracking Document:** See **[MASTER_TRACKING.md](MASTER_TRACKING.md)** (including the full **"Known Limitations & Open Pendencies (NOT Completed)"** table).

## Open Pendencies & Known Limitations (NOT Done)

- **Never claim `DONE` for items below** — full details and status table live in [MASTER_TRACKING.md](MASTER_TRACKING.md):
  - `kimi-cli` (`2.4.1`) moved off `-p` argv to `kimi acp` stdin JSON-RPC, **but local OAuth grant returned invalid on `Dell-G3`**; `ollama` (`127.0.0.1:11434`) was offline during verification.
  - Unhosted surfaces explicitly disabled in UI (`ui_disabled(true)` with reasons): `Browser Visual / WebMCP DOM`, `Microfone / Whisper Local`, `Canais Omnichannel`, `Ambient DVR`, `Open Design Visual Canvas`, and `Rollout OTA / Blockmap`.
  - Desktop UI: `29/32` OmegaClaw routes (`Limpar` wraps at `1360px`); `11/29` external OAuth MCP servers not live-wired.
  - Formal binary certs: only `2/10` `badge: "verified"` (`lumeclaw-archmap.exe`, `lumeclaw-installer.exe`); `8/10` blocked by Lume `[K0014]`.
  - TOTP: `std/hash` `hmac_sha1` and Base32 decode are not constant-time in the key (**`pendência 571`**, CT HMAC planned after `2026.51.27`; `key_raw`/`key_b32` silences `[C0009]` without removing timing risk; `std/lcrypto_tls` `lcs_*` is CT today if migrating to SHA-256).
  - Lume toolchain open items: `pendência 564`, `pendência 571`, `7` unrelated stdlib test failures (`test_capture_gdi`, `test_capture_open_and_frames`, `test_calls_and_sessions_run_confined_node`, `test_every_language_runs_confined`, `test_run_flags_reach_the_compiler`, `test_isolated_c_when_installed`, `test_isolated_cpp_when_installed`, plus expected subprocess `test_stack_limit`), and post-`2026.51.26` items `426`–`436` / `442`–`444` (`std/pqc`, linear `qubit`).
  - Release & rollout pending: production Ed25519 signing (`kid 1494178398f756ce`) and tri-machine deploy (`NOTACER`, `950NBK`).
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
| **Phase 7** | Router, Arena, Sync, Omnichannel, Companion, Meetings & A2A **(DOMAIN CORE DONE)** | `runtime/router`, `protocols/{sync,channels,a2a}` | Router/Budget/Arena + E2EE Sync + Companion + Browser + A2A/Mesh PASS |
| **Phase 8** | v6/v7 Cognitive OS, Packaging, Signing & Tri-Machine Deploy **(COGNITIVE CORE DONE)** | `intelligence/cognitive-os`, `distribution/`, `verification/` | Eval Lab, War Room DAG, Darwin Gödel, Race, Auto-Calibration PASS |

---

### Zero-Rework Backend, Local AI, Live MCP, Migrator, Distribution & CLI Wave **(COMPLETED 2026-12-21)**
- [x] `core/db/repos.src` (real parameterized SQLite CRUD over `winsqlite3.dll` `3.53.4`), `core/db/fts_index.src` (PT-BR UTF-8 diacritic folding + query sanitizer + integer BM25), `core/db/legacy_migrator.src` (read-only migrator skipping `auth`/licensing/secrets).
- [x] `runtime/providers/live_drivers.src` (live CLI probe + SSRF-guarded `std/http` policy client), `runtime/local-ai/{embeddings,reranker,models_manager}.src` (`lume-local-hash-v1` exact squared-norm cosine, zero-Cohere hybrid reranker, constant-time SHA-256 model gate).
- [x] `mcp-servers/sqlite_backed_servers.src` (live SQLite + `Content-Length` framed MCP server w/ zero-arg `_meta` turn binding).
- [x] `intelligence/code-intel/archmap_engine.src` (edge normalizer + layer communities + tour JSON).
- [x] `distribution/{release_signer,fleet_updater,deploy_check}.src` (`SHA256SUMS`, Ed25519 manifest verify, differential `HTTP Range 206` chunk/apply proofs, tri-machine fleet check).
- [x] `core/lumeclaw_cli.src` -> compiled native **`build/lumeclaw-cli.exe` (`700,928` B / ~684 KB)** and live-tested (`--version`, `--health`, `--discover-clis`, `--init-db`, `--inspect-legacy`).
- [x] `verification/phase_backend_complete_gate.src` (`14/14` PASS, `86/86` `.src`, `CRLF_COUNT=0`, `0` new unsafe lines; committed `1b932ba`).
- [x] **Sovereign Edge Extensions (`90/90` `.src`, committed `4918462`):** `runtime/local-ai/gguf_inspector.src` (GGUF v2/v3 header parser + `QF_LIA` RAM estimator), `intelligence/cognitive-os/rlvr_collector.src` (opt-in RLVR oracle + redacted JSONL), `runtime/router/hardware_fit.src` (live `std/sysinfo` probe + `Local -> Mesh -> Cloud` placement), `runtime/local-ai/dlpack_finetune_spec.src` (zero-copy `std/cpython` `python_dlpack` job validator). All `4/4` PASS (`18s`, `0` unsafe lines).

### Frontier Architecture Wave **(COMPLETED 2026-12-21 — `100/100` `.src`, committed `35532ab`)**
- [x] **ADR-007 & Blueprint Docs:** Documented all 10 next-gen capabilities in `memory/DECISIONS.md` and `docs/03`–`08` + `core/telemetry/README.md`.
- [x] `core/security/taint_guard.src` (IPI firewall & monotonic `DataTrust` lattice, OWASP Agentic #1).
- [x] `core/security/policy_engine.src` (stratified Datalog policy-as-code via `use std/rules` + revocable JIT grants, 0 unsafe).
- [x] `runtime/router/context_compiler.src` (prefix-cache tier ordering, integer micro-USD savings, L1 anchor compaction).
- [x] `core/db/session_tape.src` (event-sourced hash-chained session tape, redacted payloads, crash-resume & fork proofs).
- [x] `core/telemetry/otel_genai.src` (portable W3C `traceparent` + OTLP GenAI JSON exporter, zero Docker / zero Linux syscalls).
- [x] `intelligence/code-intel/lsp_bridge.src` (LSP 3.17 framed JSON-RPC codec, 6-ecosystem server resolver, zero-error gate).
- [x] `verification/patch_certifier.src` (Ed25519 `"Verified Patch"` certificate bound to diff SHA-256).
- [x] `protocols/mcp/universal_importer.src` (zero-trust `.lumeskill` capability gate + 1-click importer for 7 rule/MCP formats + supply-chain scanner).
- [x] `protocols/a2a/acp_protocol.src` (Zed/JetBrains/Neovim ACP session FSM & JSON-RPC 2.0 codec).
- [x] `verification/phase_frontier_gate.src` (`10/10` `lume verify` PASS, `0` new unsafe lines, `CRLF_COUNT=0`, `100/100` project `.src`).
- [ ] Held for post-update Lume release: `lumeclaw daemon` 24/7 live loop, live LSP stdio wire loop, OTel Flamegraph UI, UIA-first Computer Use, and opt-in local Screen/Audio memory w/ `Ctrl+Shift+Esc` Panic Wipe.

### OmegaClaw `v7.1.0` Full Backend Parity Wave **(COMPLETED 2026-12-21 — `117/117` `.src` + `18` skills, committed `f2f38c2`)**
- [x] Closed all 16 backend parity gaps from forensic audit (`drive_engine`, `capability_gate`, `directory_trust`, `adversarial_guard`, `tool_output_pager`, `tool_script`, `autopilot`, `event_triggers`, `procedural_memory`, `night_shift_live_context`, `modular_packs`, `enrich_engine`, `artifact_engine`, `system_health`, `agents_catalog` [107 seed agents / 16 catalog items], `integrations_hub`).
- [x] Transplanted all **18 built-in skills** read-only into `skills/` (`35` text files rebranded to `LUMECLAW`, pure LF, zero Python/JS/TS scripts).
- [x] `verification/phase_parity_complete_gate.src` — **`17/17` `lume verify` PASS (`61s`, `0` from cache)**, `0` unsafe lines in project code (`14/17` clean even transitively), **`PROJ_SRC=117`**.

### ODSI Suite 2-in-1 & Ecosystem Extensions Wave **(COMPLETED 2026-12-21 — `126/126` `.src`, uncommitted)**
- [x] **ADR-008 & Specs:** Documented all 12 capabilities harvested read-only from `55 - OMEGACLAW` (`PLANO.md`, `PLANO-DETALHADO.md`, `openclaw-custom`, `openclaw-workspace`, `openclaw` MIT — zero secrets copied, `bridge.py` excluded) in `memory/DECISIONS.md` and `docs/04`, `05`, `07`, `08`.
- [x] `runtime/providers/omega_cli_runtime.src` (9th runtime `omega` + `--meta` loop + BRL cost cap + meta-harness picker), `core/auth/odsi_suite_license.src` (`omg1`, 7d offline, clock anti-rollback, 4 plans, staged rollout + busy-no-restart), `mcp-servers/odsi_personal_mcps.src` (7 Vault-only ODSI MCP guards incl. Coinbase Z3 cap & read-only Bitcoin), `protocols/mcp/mcp_2026_spec.src` (`2026-07-28` stateless discovery/elicitation/`tasks/get`/`cache-control`).
- [x] `core/security/kill_switch.src` (persistent Kill Switch + bypass-OFF + admin-ID allowlist incl. Signal), `intelligence/memory/heartbeat_and_import.src` (`HEARTBEAT.md` + safe `openclaw-workspace` importer), `orchestration/kanban/ticket_pr_bridge.src` (worktree ports `19000+slot*10` + certified PR gate), `core/telemetry/doctor_and_decisions.src` (`LC-DOC-001..008`, Decision Ledger, pairing, tenant isolation).
- [x] `verification/phase_odsi_suite_gate.src` — **`9/9` `lume verify` PASS (`38s`, first try)**, `0` unsafe lines in project code (`5/9` clean even transitively), **`PROJ_SRC=126`**.

### Post-`2026.51.26` Strategic Track — Post-Quantum & Quantum Readiness (`ADR-009`)
- [ ] **Phase 1 (Immediate Priority):** Adopt `std/pqc` (`ML-KEM-768/1024`, `ML-DSA-65/87`, optional `SLH-DSA`, constant-time `lume tv`) for hybrid TLS 1.3 (`X25519MLKEM768`) and hybrid signatures (`Ed25519 + ML-DSA-65`) across LUMECLAW releases, `omg1` licenses, E2EE Sync, and `"Verified Patch"` certificates.
- [ ] **Phase 2 (QEC / Real-Time):** Leverage `@realtime(max_us = ...)` + `lume stack` + WCET + GF(2) SIMD + `no_std` targets once delivered.
- [ ] **Phase 3 (`std/quantum`):** Verified linear `qubit` circuits (`own` no-cloning), OpenQASM 3.0/QIR emission (`qasm3-quantum` target already shipped!), and local statevector/Clifford simulator. *(Lume Ledger **`426`–`436`** — post-`2026.51.26`.)*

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
  - [x] Live subprocess stdio spawning/host client (`protocols/mcp/mcp_host_client.src`) and **18 live SQLite/FS servers** (ALL 10 `core` + ALL 8 `memory`, incl. path-guarded `jev-files`).
  - [ ] Remaining: 11 external OAuth/API-key integration server bodies (Vault-gated).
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
  - [x] `intelligence/code-intel/repo_scanner_engine.src` + `--scan-dir` on `lumeclaw-archmap.exe` (`CERT_VERIFIED` `kernel_verified: true, source_bound: true`) and `orchestration/workflows/embed_sandbox_vm.src` (`std/embed` step/byte-capped VM, `check=0`, `prove=0`).
  - [ ] Remaining: Louvain clustering and native canvas UI (`LumeDesign Studio`).

### Phase 7 — Router, Arena, Sync, Omnichannel, Companion, Meetings & A2A (`runtime/router/`, `protocols/`) **(DOMAIN CORE DONE 2026-12-21)**
- **Completed Deliverables:**
  - [x] `runtime/router/`: `classifier.src` (7 task kinds), `pricing_catalog.src` (exact integer micro-USD, zero IEEE-754 floats), `budget_guard.src` (daily/monthly caps, `warn`/`downgrade-free`/`block`, monotonic spend & hard-block proofs), `router.src` (5 strategies, manual override, failover-before-first-chunk proof), `arena.src` (`2..4` targets lifecycle + JSON).
  - [x] `protocols/sync/`: `sync_allowlist.src` (strict allowlist proof, `.conflict-<ts>.md`, Zip-Slip guard), `sync_crypto.src` (X25519 + SHA-256 + AES-256-GCM E2EE roundtrip).
  - [x] `protocols/channels/`: `web_companion.src` (constant-time Bearer, rate-limit proof, 8 API routes), `browser_agent.src` (SSRF guard, step cap, HTML strip).
  - [x] `protocols/a2a/`: `a2a_tasks.src` (FSM + Agent Card), `tailscale_mesh.src` (default-OFF `allowRemoteTools`, Tailscale allowed/metadata blocked, Ed25519 flight receipts).
  - [x] `protocols/sync/live_sync_engine.src`, `protocols/a2a/live_a2a_client.src`, `protocols/channels/companion_httpd.src` (**18 live routes** incl. `/api/sync/bundle`, `/api/a2a/tasks`, `/api/mcp/servers`, live E2E verified on `127.0.0.1:18135`), `meeting_audio.src` (`std/audio`), `ws_bridge.src` (`std/websocket`).
  - [ ] Remaining: live multi-machine tailnet sync & WebRTC/full meeting transcription pipeline.

### Phase 8 — v6/v7 Sovereign Cognitive OS, Packaging, Signing & Tri-Machine Deploy (`intelligence/cognitive-os/`, `distribution/`, `verification/`) **(COGNITIVE CORE DONE 2026-12-21)**
- **Completed Deliverables:**
  - [x] `intelligence/cognitive-os/`: `eval_lab.src` (5 assertions + score `%`), `war_room.src` (8 node kinds + Kahn DAG cycle proof), `darwin_godel.src` (4 mutation strategies + regression-blocking proof + rollback), `worktree_race.src` (Best-of-N `2..5` + winner rule + Ambient Recall opt-in default OFF), `auto_calibration.src` (health classifier + 1-click proposal FSM + atomic `calibration.json`).
  - [x] `verification/phase7_8_domain_gate.src`: cross-module gate (`12/12` PASS, **`72/72` cumulative `.src` files** verified!).
  - [x] Single-file double-click GUI installer **`release/LUMECLAW-Setup-1.0.0.exe`** (`3,872,658` B, Inno Setup 6, PT-BR/EN, all 10 icon-embedded PE64 binaries + 18 skills + official `assets/lumeclaw.ico` + uninstaller) & pure-Lume headless installer **`build/lumeclaw-installer.exe`** (`686,080` B).
  - [ ] Remaining: Ed25519 release signing (`kid 1494178398f756ce`), full `lume mcdc`/`safety-envelope`/`qualify`, and tri-machine live verification (`Dell-G3`, `NOTACER`, `950NBK`).
