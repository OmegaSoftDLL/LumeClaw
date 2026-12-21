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
