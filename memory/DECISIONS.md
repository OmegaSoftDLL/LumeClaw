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
