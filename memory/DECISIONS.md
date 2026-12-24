# Architecture Decision Records (ADRs) — LUMECLAW

---

## ADR-001: Official Name & Namespace (`LUMECLAW`)
- **Date:** 2026-12-21 · **Status:** Accepted
- **Decision:** Name the project **LUMECLAW** (`~/.lumeclaw/`, `lumeclaw-asset://`, `lumeclaw-*` MCP servers, `LumeDesign Studio`, `lume-sdk`, `LUMECLAW.md`).

## ADR-002: 100% Pure Lume Mandate ("Lume gera Lume")
- **Date:** 2026-12-21 · **Status:** Accepted
- **Decision:** Build every layer in Lume (`1.2.0 (edition 2026)`). Ban Electron, Chromium/WebView2, React, TS/JS, Node.js, Python, bundled SQLite C DLLs, and OpenSSL. Only Lume's native `std/*` OS bridges and user-installed external CLIs (`git`, `codex`, `claude`, `agy`, `kimi`, `grok`, optional `ghidra`) are allowed.

## ADR-003: Authoritative Lume Toolchain (`C:\Lume`, Off-Limits `53 - LUME`)
- **Date:** 2026-12-21 · **Status:** Accepted
- **Decision:** Use **`C:\Lume\bin\lume.exe`** (`lume 1.2.0 (edition 2026)`, delivery `36922f4e`) exclusively. Never touch, read, or modify the outdated folder `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\53 - LUME`.

## ADR-004: Hybrid Native Storage (`std/sqlite` OS DLL + `std/persist` + `std/kv`)
- **Date:** 2026-12-21 · **Status:** Accepted
- **Decision:** Use Lume `1.2.0` `std/sqlite` (via Windows built-in `System32\winsqlite3.dll`, zero bundled DLL/ABI-130 drift) for relational `v178` parity and read-only `omegaclaw.db` import, paired with `std/persist` (`persist table[T]`) for verified high-assurance ledgers (`ai_spend_ledger`, `flight_receipts`, `audit_log`), `std/kv` for lightweight configs, and native inverted FTS + SIMD vector indexes.

## ADR-005: Native Windows GUI (`std/winsys` + `--subsystem windows`) & Pure-Lume Web Companion (`std/web`)
- **Date:** 2026-12-21 · **Status:** Accepted
- **Decision:** Render desktop UI natively with `lume build --subsystem windows` + `std/winsys` + `@ui-layout` (`ui_split_conservation_law`), and deliver **Web Companion 2.0** via `std/httpd` + `std/websocket` + `std/web` (`--target wasm32-web-dom`, ~34 KB gzipped, zero third-party JS).

## ADR-006: Lume `1.2.0` Native Sandbox & Concurrency Model
- **Date:** 2026-12-21 · **Status:** Accepted
- **Decision:** Use `scope s` + `chan[T]` + `select` for single-process cooperative concurrency, `std/lane` / `std/par` / `std/supervise` for multi-core parallelism and restarts, `std/embed` (step & memory limits) for Dynamic Workflows, and `std/confine` (`confine_box()`) for Workspace Sandboxing.

## ADR-007: Sovereign Frontier Architecture (10 Next-Gen Capabilities)
- **Date:** 2026-12-21 · **Status:** Accepted
- **Decision:** Elevate LUMECLAW beyond OmegaClaw `v7.1.0` and mainstream GitHub coding agents across 10 capabilities — implementing the 9 zero-rework pure-Lume engines immediately (`90 -> 100` verified `.src` files) and reserving live I/O/UI counterparts for the next Lume release:
  1. **IPI Taint Tracking Firewall (`core/security/taint_guard.src`):** Monotonic `DataTrust` lattice blocking unapproved write/destructive/egress tools on tainted turns (OWASP Agentic #1).
  2. **Prefix-Cache Context Compiler (`runtime/router/context_compiler.src`):** Deterministic tier ordering (`System -> Tools -> Repo -> History`), exact micro-USD cache savings, and L1 anchor compaction.
  3. **Time-Travel Session Tape (`core/db/session_tape.src`):** Event-sourced hash-chained replay log with redacted payloads, durable crash-resume proofs, and session forking.
  4. **Policy-as-Code & JIT Grants (`core/security/policy_engine.src`):** Stratified Datalog rules with negation via `use std/rules` (0 unsafe) plus time-bounded revocable JIT capability grants.
  5. **LSP 3.17 Bridge (`intelligence/code-intel/lsp_bridge.src`):** Pure-Lume JSON-RPC framing & multi-language server resolver (`lume lsp`, `rust-analyzer`, `tsserver`, `pyright`, `gopls`, `clangd`); live stdio wire loop post-update.
  6. **Decoupled Daemon + GUI (`lumeclaw daemon` — post-update):** Headless 24/7 service (`< 10 MB` RAM) executing cron/webhooks/auto-review independently from the native GUI over local/Tailscale Mesh.
  7. **Proof-Carrying Patches (`verification/patch_certifier.src`):** Ed25519 `"Verified Patch"` certificate bound to diff SHA-256, requiring 0 LSP errors, 0 failed tests/proofs, 0 secrets, and bounded diff size.
  8. **Local OpenTelemetry GenAI (`core/telemetry/otel_genai.src`):** Portable W3C `traceparent` & OTLP JSON exporter with secret redaction (zero Docker, zero Linux syscalls); Flamegraph UI post-update.
  9. **Zero-Trust `.lumeskill` + Universal Rules/MCP Importer (`protocols/mcp/universal_importer.src`):** Signature- and capability-gated skill activation plus 1-click import for `AGENTS.md`, `CLAUDE.md`, `.cursorrules`, `.github/copilot-instructions.md`, `SKILL.md`, and `mcp.json` with supply-chain risk flagging.
  10. **ACP Protocol (`protocols/a2a/acp_protocol.src`) + UIA-First Computer Use & Opt-in Local Screen/Audio Memory (post-update):** Zed/JetBrains/Neovim ACP state machine & JSON-RPC codec now; Windows UI Automation tree-first control & Screenpipe-style local OCR/audio memory with `Ctrl+Shift+Esc` Panic Wipe post-update.

## ADR-008: ODSI Suite "2-in-1", Personal MCPs, MCP `2026-07-28` & Ecosystem Extensions
- **Date:** 2026-12-21 · **Status:** Accepted
- **Decision:** Adopt 12 capabilities harvested read-only from `55 - OMEGACLAW` (`PLANO.md`, `PLANO-DETALHADO.md`, `openclaw-custom`, `openclaw-workspace`, `openclaw` MIT — **zero secrets copied, `bridge.py` excluded**), implementing 8 zero-rework pure-Lume engines + gate immediately (`117 -> 126` verified `.src` files):
  1. **9th Runtime `Omega CLI` + `--meta` + BRL Cap (`runtime/providers/omega_cli_runtime.src`):** Calls user-installed `omega` via ACP/stream-json, repeats turns until `--meta` criteria pass (bounded attempts), enforces BRL centavos cap, and exposes meta-harness runtime picker.
  2. **ODSI Suite `omg1` License + Staged Auto-Update (`core/auth/odsi_suite_license.src`):** 7-day offline grace, clock anti-rollback guard, 4 plans (`teste` 14d, `pro`, `equipe`, `empresa` w/ Modelos ODSI), `latest`/`beta` staged rollout (`stagingPercentage`), `minVersion`, and busy-no-restart guard.
  3. **7 Personal/ODSI MCPs (`mcp-servers/odsi_personal_mcps.src`):** Vault-only guards for `lumeclaw-home-assistant` (writes need approval), `lumeclaw-coinbase` (read-only default + Vault flag + human approval + Z3 cap), `lumeclaw-finance` (Yahoo/B3/Sheets), `lumeclaw-bitcoin` (strictly read-only), `lumeclaw-monitor` (fixed command list + thermal guard), `lumeclaw-brave`, and `lumeclaw-n8n`.
  4. **MCP `2026-07-28` Spec (`protocols/mcp/mcp_2026_spec.src`):** Stateless `server/discover`, multi-turn `elicitation/create`, async `tasks/get`, and bounded `cache-control` headers.
  5. **Global Kill Switch + Bypass-OFF + Channel Admin-ID Allowlist (`core/security/kill_switch.src`):** Persistent halt across all runtimes, bypass OFF by default, constant-time admin-ID filtering across Telegram, Discord, WhatsApp, Slack, and Signal.
  6. **Autonomous `HEARTBEAT.md` + Safe `openclaw-workspace` Importer (`intelligence/memory/heartbeat_and_import.src`):** Interval-gated checks that notify only when findings > 0 and quiet mode is OFF, plus path-guarded/redacted import excluding `.env`, `auth`, and `.py`.
  7. **Ticket → Kanban → Worktree Port → Certified PR Bridge (`orchestration/kanban/ticket_pr_bridge.src`):** Isolated per-worktree port allocation (`19000 + slot*10`) and conflict-free/certified PR readiness gate across GitHub, Linear, Jira, and `@omega`.
  8. **Doctor `LC-DOC-*`, Decision Ledger, Device Pairing & Multi-Tenant Isolation (`core/telemetry/doctor_and_decisions.src`):** Stable remediation codes (`LC-DOC-001..008`), redacted Decision Ledger, expiring constant-time device pairing, and `QF_LIA` tenant isolation.
  9. **Post-update live integrations:** Signal transport, LAN mDNS (`bonjour`), sanitized `proxy-capture`, `context7`/`OfficeCLI`/`googleworkspace/cli` connectors, live benchmark UI, and live `n8n` / `Omega CLI` wire loops.

## ADR-009: Post-Quantum Cryptography (PQC) & Quantum Computing Roadmap (Post-`2026.51.26`)
- **Date:** 2026-12-21 · **Status:** Accepted — **Lume Ledger `426`–`436`** (post-`2026.51.26`)
- **Confirmed Lume Dev Delivery Order:** (1) `SHA-3`/`SHAKE` → `ML-KEM`, `ML-DSA`, hybrid TLS 1.3; (2) kernel primitives 1–4 + real-time + full ARM64/RISC-V; (3) `std/quantum`; (4) microkernel & VirtIO last.
- **Already Shipped in `2026.51.25` (`36922f4e`):** `@freestanding` on `x86_64` (QEMU), `own` pages, `mmio_volatile_*`, `@interrupt`, `@bound(cycles: N)`, `lume stack`, and target `qasm3-quantum`.
- **Decision:** Keep Lume `2026.51.26` as Priority #1 for LUMECLAW desktop/runtime completion, and adopt the 3-phase quantum/PQC track as ledger items `426`–`436` ship:
  1. **Phase 1 — Certified Post-Quantum Cryptography (`std/pqc`, immediate commercial priority):** Constant-time `@secret @no_alloc` + `lume tv` implementations of **ML-KEM-768/1024 (FIPS 203)**, **ML-DSA-65/87 (FIPS 204)**, and optional **SLH-DSA (FIPS 205)**, plus hybrid TLS 1.3 (`X25519MLKEM768`) and hybrid signatures (`Ed25519 + ML-DSA-65`) for LUMECLAW releases, `omg1` licenses, E2EE Sync, and `"Verified Patch"` certificates.
  2. **Phase 2 — Deterministic Real-Time Control / QEC:** `@realtime(max_us = ...)` profile over `@no_alloc` + `lume stack` + auditable WCET, fixed SIMD & GF(2) bit-ops (`popcnt`, `ctz`, `clmul`) for QEC decoders (Surface Code / Union-Find / qLDPC), and bare-metal `no_std` targets (ARM Cortex-R / RISC-V / FPGA-softcore) via `lume tv` + `safety-envelope`.
  3. **Phase 3 — Verified Quantum Circuits (`std/quantum`):** Strictly linear `qubit` type enforcing the no-cloning theorem over `own` (no implicit copy or silent drop), Silq-inspired reversibility/uncomputation checks, **OpenQASM 3.0** & **QIR** emission backends, and a local statevector/Clifford simulator (`std/tensor` + GPU) for `lume test`.

## ADR-010: First-Class `claude-cli` + `agy` Providers, Zero-Token Discovery & `cf57c81` Audit Hardening
- **Date:** 2026-12-22 · **Status:** Accepted (commit `02c5796`)
- **Context:** Ricardo Bueno explicitly clarified that both `claude-cli` (Claude Code CLI) and `agy` (Antigravity CLI) are first-class LLM/orchestrator providers inside the LUMECLAW product — while the builder agent (AGY) must continue to respect the Claude token-exhaustion rule by never sending inference/chat prompts to `claude.exe` during automated verification. In parallel, the external audit of `cf57c81` (distinct from `docs/11` Section 8, which audited `fd70bbe`) listed 9 code gaps plus honest Item 10 unhosted limits.
- **Decision:**
  1. **First-Class Providers:** Expose `claude-cli` and `agy` alongside all other providers via the shared 17-provider picker (`lc_dth_provider_options()`) + `max` effort across Chat, Settings, Arena, Scheduler, Usage/Codeburn, SubAgents, and `--discover-models`. Both transmit prompts over stdin JSONL (zero prompt on argv).
  2. **Zero-Token Live Discovery:** Discover `claude-cli` models via `control_request` `subtype: "initialize"` over `os_run_input_capture_timeout` (avoiding ConPTY wrapping/truncation of the ~189 KB response), live-verified at `14` models (`claude-opus-5-6`, `claude-fable-5-2`, `claude-sonnet-5-6`, `claude-haiku-5-5`, ...). Total live catalog: `54` models across `5` CLIs (`agy` 23, `claude-cli` 14, `codex` 9, `grok-cli` 4, `kimi-cli` 4).
  3. **`cf57c81` Audit Items 1–9:** `DESC` rewind + real `.git/HEAD` SHA checkpoint; async model-assisted compaction (`compact:<sid>`); expanded Night Shift (7 trust markers, failed `flight_runs`, `audit_log` warnings, Vault hygiene, daemon scheduler); parallel 2–4 candidate `std/pty` Race w/ diff-based scoring + dirty-tree refusal; War Room parallel topological waves (`lc_dgb_kahn_waves`, `wr_active_jobs`); distinct pipeline phases (`architecture-review` 1..11, `development-v2` 1..17, `bug` 1..9) + real disk artifact writes; `kb-search` composite `PRIMARY KEY (chunk_id, provider)` / `512` dims / `500` chunks + async scope switch; pure-Lume multi-lang ArchMap parser (`80`/`120` caps); and per-device Keychain Ed25519 mesh receipt (`lct_os_random(32)` -> `MESH_DEVICE_ED25519_SEED_HEX`).
  4. **Honest Item 10 Policy:** Never stub or mock unhosted surfaces; keep them explicitly disabled (`ui_disabled(true)`) with clear reasons in UI (visual Chromium/WebMCP DOM, microphone/local Whisper, Telegram/Discord/Slack/WhatsApp bots, ambient OCR/DVR, Open Design canvas, signed fleet blockmap), and document OS `winsqlite3.dll` (no C `sqlite-vec`), pure-Lume ArchMap (no C `tree-sitter`), Kanban trigger targeting `main`, and omnichannel table without gateway bus.

## ADR-011: Upgrade to Lume `2026.51.30` (`std/totp`, `std/pq`, `std/ocr`, `std/oauth` & `hash_version: 2` `.lcert`)
- **Date:** 2026-12-24 · **Status:** Accepted
- **Context:** Lume `2026.51.30 (2e4a3b63)` delivered fixes for `pendência 564`, `pendência 571`, incremental `[R0200]` `_tyann_`, all 6–7 stdlib + 5 `embed.src` test failures, `[K0014]` in `lcrypto_tls.src`/`uibase.src`, and shipped `std/pq`, `std/tlskx`, `std/totp`, `std/ocr`, and `std/oauth`.
- **Decision:**
  1. **Constant-Time TOTP (`std/totp`):** Delegate `core/auth/totp_rfc6238.src` code generation, `+/-30s` verification, CSPRNG secret creation, and URI building directly to `std/totp`.
  2. **Hybrid Post-Quantum Cryptography (`core/crypto/pqc_hybrid.src`, `ADR-009` Phase 1):** Pair constant-time Ed25519 with FIPS 204 `ML-DSA-65` (fail-closed dual verify) using per-device Keychain seeds (`PQC_DEVICE_MLDSA65_SEED_HEX`), enable `ML-KEM-768` self-checks + NIST `pq_kat()` (`26/26`), inherit TLS 1.3 `X25519MLKEM768` from `std/tlskx`, and wire hybrid seals into Flight Recorder, Mesh dispatch, `--pqc-status`, and `lumeclaw-release.exe --manifest-all`.
  3. **On-Demand WinRT Screen OCR (`std/ocr`):** Upgrade `--ambient-snapshot` to capture primary screen via `win_capture_open(0)` + `ocr_pixels`, add `--ocr-file`, and enable opt-in manual OCR capture in Cognitive OS while honestly keeping continuous 24/7 DVR disabled.
  4. **Native OAuth 2.0 PKCE (`protocols/mcp/mcp_oauth_client.src`):** Wire `std/oauth` for the 11 external MCPs (Google OAuth2+PKCE fail-closed until `GOOGLE_OAUTH_CLIENT_ID` is stored in OS Keychain).
  5. **`hash_version: 2` Binary Certificates:** Drop legacy v1 `.lcert` files; ship `.lcert` ONLY when `lume verify-binary` returns `badge: "verified"` (`3/10`: `archmap`, `installer`, `release`). Report the remaining 10 `std/deflate` `runtime_checked` obligations blocking `cli`/`desktop` `verify-binary` to the Lume dev.
