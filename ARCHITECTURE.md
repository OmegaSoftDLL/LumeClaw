# LUMECLAW — 6-Layer System Architecture

> **Core Mandate:** **100% Pure Lume (`Lume gera Lume`).**
> Zero Electron, zero Chromium/WebView2, zero React, zero TypeScript/JavaScript, zero Node.js, zero Python, zero bundled SQLite DLL, zero OpenSSL. Built natively on **Lume `1.2.0 (edition 2026)`** (`C:\Lume`) using shipped `std/*` modules and `--subsystem windows`.

---

## 1. Layered Architecture Overview

```text
+==================================================================================+
| LAYER 1: DESKTOP SHELL & 100% NATIVE GUI  (desktop/gui/, desktop/os-bridge/)     |
|  std.gui / std.gfx / @ui-layout (ui_split_conservation_law)                      |
|  32 Views · Virtualized Chat · War Room DAG & Archmap Canvas · Native PTY        |
|  LumeDesign Studio · A2UI Native Renderer · Tray · Quick-Ask · Lock · Panic HUD  |
+=========================================+========================================+
                                          | Typed in-process messages (0 JSON overhead)
+=========================================v========================================+
| LAYER 2: TYPED INTERNAL COMMAND & EVENT BUS  (protocols/ipc/)                    |
|  36 domains · 644+ typed Request/Response commands · Typed streaming event bus   |
|  Zero untyped fire-and-forget channels · Compile-time exhaustive dispatch        |
+=====================+========================+========================+==========+
                      |                        |                        |
+---------------------v----+    +--------------v----------+    +--------v----------+
| LAYER 3a: RUNTIME & AI   |    | LAYER 3b: ORCHESTRATION |    | LAYER 4:          |
| (runtime/)               |    | (orchestration/)        |    | INTELLIGENCE &    |
| · 8 Orchestrator SDKs    |    | · 6 Structured Pipelines|    | COGNITIVE OS      |
| · 10 Sub-Agent Runtimes  |    |   + LumeDesign Lock     |    | (intelligence/)   |
| · Parallel Lanes & CWD   |    | · Harness Loop          |    | · Memory L0/L1/L2 |
| · Worktrees/Checkpoints  |    | · Dynamic Workflows &   |    | · Graphiti / Mem0 |
| · Auto-Router & Failover |    |   Declarative Recipes   |    | · Dreaming/mgraph |
| · money[USD] Budget Guard|    | · Parallel Swarm        |    | · Local RAG + FTS |
| · Arena 2x–4x            |    | · Native Kanban Boards  |    | · Repo-Graph      |
| · Local AI / Voice / OCR |    |                         |    | · Archmap 15-lang |
+---------------------+----+    +--------------+----------+    | · Reversa/Ghidra  |
                      |                        |               | · v6/v7 Cognitive |
+=====================v========================v===============v===================+
| LAYER 5: SOVEREIGN PROTOCOLS & BUILT-IN MCP SERVERS  (protocols/, mcp-servers/)  |
|  MCP Host/Client (stdio · Streamable HTTP · OAuth 2.1 PKCE S256 · ui:// · WebMCP)|
|  30 Pure-Lume lumeclaw-* MCP Servers · A2A + Tailscale Mesh (mesh/tool-exec)     |
|  E2EE Multi-PC Sync · Omnichannel Gateway · Web Companion 2.0 HTTP/SSE           |
+=========================================+========================================+
                                          |
+=========================================v========================================+
| LAYER 6: VERIFIED CORE, SECURITY & PERSISTENCE  (core/)                          |
|  @secret @no_alloc [C0011] Crypto (lcrypto_tls.src, lx509.src, NIST SP 800-90B)  |
|  Auth · TOTP · OS Vault (DPAPI/Keychain) · ODSI Dual-Key Ed25519 Licensing       |
|  SSRF / Path / Webhook / Permission / Adversarial Guards · Sandbox Profiles      |
|  Pure-Lume db.src B+Tree/MVCC/WAL · persist table[T] · SIMD Vectors · v178 Schema|
+=========================================+========================================+
                                          | Minimal fail-closed [I0003] syscalls
+-----------------------------------------v----------------------------------------+
| HOST OS KERNEL (Win32 / POSIX / Darwin)  &  USER-INSTALLED CLIs (std.process)    |
| Windowing · Audio · Clipboard · DPAPI · Tailscale · git / codex / claude / agy   |
+----------------------------------------------------------------------------------+
```

---

## 2. Layer Responsibilities

### Layer 1 — Desktop Shell & Native GUI (`desktop/`)
- **Entry Target (Lume `1.2.0`):** `lume build --subsystem windows --manifest --icon --version-info` (PE32+ Subsystem 2, `use std/winsys` with 400 Win32 functions), plus native Linux ELF64 and macOS Mach-O 64 builds.
- **Pure-Lume UI Engine (`desktop/gui/`):** Built on `std.gui`, `std.gfx`, and conservation-proven `@ui-layout` (`ui_split_conservation_law`). Renders all 32 workspace views natively with software/hardware framebuffer composition, crisp dark sovereign violet theme, font atlas, Markdown/code highlighting, interactive DAG/graph canvases (War Room, Archmap, Memory Graph), Kanban columns, visual diff, PTY terminal grid, Codeburn charts, `LumeDesign Studio` vector studio, and native `A2UI` widget projection.
- **Native Shell Services (`desktop/gui/`):** System Tray, minimize-to-tray, single-instance lock, native top application menu & `Ajuda` (`F1`, `Ctrl+/`), `Ctrl+K` Command Palette, Global Quick-Ask (`Ctrl+Shift+Space`), manual/sleep lock (`Ctrl+L`), and emergency Desktop Automation panic overlay (`Ctrl+Shift+Esc`).
- **OS Syscall Bridge (`desktop/os-bridge/`):** The **only** module permitted to invoke raw OS kernel APIs (Win32 GDI/HWND/Tray/Hotkeys/DPAPI/WinRT OCR/SAPI/ConPTY/UIA, POSIX X11/Wayland/evdev/PTY/Keyring, Darwin Cocoa/Keychain). Every boundary wraps values in `unverified[T]` validated by `[I0003]` `QF_LIA` contracts before promotion.

### Layer 2 — Typed Internal Command & Event Bus (`protocols/ipc/`)
- Replaces Electron's `ipcMain.handle` / `ipcRenderer.invoke` with an in-process, zero-serialization, statically typed Lume message bus covering all **36 OmegaClaw domains (644+ commands)**.
- Every command is a typed ADT request returning a typed `Result[Resp, LumeClawError]` — compile-time exhaustiveness guarantees zero missing handlers and zero untyped fire-and-forget channels.
- Streaming events (LLM token deltas, terminal output, pipeline progress, telemetry, live quota pushes) flow over typed bounded linear channels (`[E0305]`).

### Layer 3 — Multi-Runtime Execution & Orchestration (`runtime/`, `orchestration/`)
- **Providers (`runtime/providers/`):** 8 orchestrator SDKs (`claude`, `claude-compat`, `codex`, `omega`/`lume-sdk`, `kimi`, `grok`, `cursor`, `agy`) and 10 sub-agent runtimes implemented over native `net.src` + `lcrypto_tls.src` HTTP/TLS 1.3 streaming clients and `std.process` CLI drivers.
- **Router & Arena (`runtime/router/`):** Task classifier, 5 strategies (`smart-balanced`, `cost-first`, `quality-first`, `speed-local-first`, `manual`), ordered transient failover before first emitted chunk, exact `decimal`/`money[USD]` daily/monthly Budget Guard (`warn` / `downgrade-free` / `block`), and `2x–4x` parallel Multi-Model Arena.
- **Local AI (`runtime/local-ai/`):** Native SIMD embeddings, zero-Cohere lexical+semantic local reranker, optional `lume_llm_core.src` 1-bit/ternary/LFM3 inference, SHA-256 verified on-demand model manager, local OCR, Whisper STT, Piper/SAPI TTS, and hands-free Voice Companion with VAD & barge-in.
- **Workspaces & Time Travel (`runtime/`, `core/db/`):** Unified workspace CWD precedence (`worktree > repo-graph > active workspace > fallback`), isolated Git worktrees per lane, 3-way merge rollback, and non-intrusive `GIT_INDEX_FILE` chat checkpoints (`both` / `chat-only` / `code-only`).
- **Orchestration (`orchestration/`):** 6 structured pipelines (`development`, `development-v2` 17-phase + `LumeDesign Studio` & Design Lock, `feature`, `security` 7-auditor parallel, `architecture-review` 11-phase, `bug` 9-phase 3-agent parallel), Harness Planner/Coder/Evaluator loop, conversational Dynamic Workflows & YAML/JSON Recipes, Parallel Swarm, and Native Kanban.

### Layer 4 — Intelligence & Sovereign Cognitive OS (`intelligence/`)
- **Memory (`intelligence/memory/`):** `SOUL.md`, `RULES.md`, `USER.md`, `MEMORY.md`, `BOOTSTRAP.md`, `LUMECLAW.md`, Letta `L0`/`L1`/`L2` tiers, Graphiti temporal validity (`valid_until`/`superseded_by`), Mem0 atomic deduplication, Turn-Based & Gate Dreaming, Obsidian bidirectional sync (`[[wikilinks]]`), Memory Graph (`mgraph`), and Procedural Memory ("Aprenda Meu Jeito").
- **Knowledge (`intelligence/knowledge/`):** Local RAG with AST/Code & Markdown chunking, 4-mode ingestion (File, Folder `.gitignore`, URL, Text), Global/Workspace/Agent scope isolation, Chunk Inspector, `±1` citation expansion, and benchmark suite.
- **Code Intelligence (`intelligence/code-intel/`):** Pure-Lume Repo-Graph/CodeGraph, 15-language Archmap parser + Louvain community detection + architecture tours, and binary analysis powered by `lume_reversa_engine.src` (plus optional external Ghidra CLI when configured).
- **Cognitive OS (`intelligence/cognitive-os/`):** Unified Autopilot, Event Triggers, Visual Flight Recorder & Time-Travel Fork, Eval Lab, Closed-Loop Auto-Calibration, Spatial War-Room DAG Canvas, Darwin Gödel Self-Evolution, Sleep-Time Compute / Night Shift, Speculative Worktree Racing (Best-of-N), Live Workspace Context Briefing, and opt-in local Ambient Recall DVR.

### Layer 5 — Sovereign Protocols & Built-In MCP Servers (`protocols/`, `mcp-servers/`)
- **MCP (`protocols/mcp/`):** Pure-Lume MCP Host/Client supporting `stdio`, Streamable HTTP, OAuth 2.1 PKCE S256, zero-arg `_meta` turn binding, `resources/list`/`read` for `ui://` MCP Apps (projected natively to `@ui-layout` without untrusted JS execution), and WebMCP adapters.
- **30 Built-In MCP Servers (`mcp-servers/`):** Native pure-Lume binaries/modules mirroring all 30 OmegaClaw MCP servers (`lumeclaw-agents`, `lumeclaw-kanban`, `lumeclaw-pipeline-control`, `lumeclaw-dynamic-workflows`, `lumeclaw-swarm`, `lumeclaw-skills`, `lumeclaw-telegram`, `lumeclaw-preview`, `lumeclaw-toolscript`, `lumeclaw-user-question`, `memory-search`, `knowledge-base`, `repo-graph`, `graph-search`, `local-agents`, `local-llm`, `excalidraw`, `gateway`, `remote-bridge`, `google-*`, `elevenlabs`, `nano-banana`, `jev-files`, `shopify`, `youtube`, `skills`).
- **Federation, Sync & Channels (`protocols/a2a/`, `protocols/sync/`, `protocols/channels/`):** A2A Agent Card discovery, Tailscale Compute Mesh (`mesh/tool-exec` + Ed25519 flight receipts), E2EE Multi-PC Sync (excluding auth/licensing), Omnichannel Gateway (Telegram, Discord, Slack, WhatsApp — fail-closed `401`), and Web Companion 2.0 (`std/httpd` + `std/websocket` + `std/web` `--target wasm32-web-dom`, ~34 KB gzipped).

### Layer 6 — Verified Core, Security & Persistence (`core/`)
- **Cryptography (`core/crypto/`):** Pure-Lume `@secret @no_alloc` `[C0011]` kernels from `lcrypto_tls.src` and `lx509.src` (branch-free `cmov` lowering, `[C0010]` machine CT check, `lstack` bounded stack, NIST SP 800-90B OS entropy health check).
- **Auth, Vault & Licensing (`core/auth/`):** Password hashing + TOTP, opt-in DPAPI/Keychain device unlock, sleep/manual lock, OS Vault with pure-Lume encrypted fallback, and ODSI Dual-Key Ed25519 Licensing (`kid 1494178398f756ce` primary + `kid d736ad6bd931802b` legacy).
- **Security Guards (`core/security/`):** SSRF Guard (`public-only` & `allow-lan-no-metadata`), strict path/NUL/UNC guards, webhook HMAC/Ed25519 verifiers, Permission Guard, Dual-Model Adversarial Guard, Workspace Sandbox Profiles, and panic abort guard.
- **Persistence (`core/db/`):** `std/sqlite` (native OS `System32\winsqlite3.dll`, zero bundled DLL, `table[T].in_db(sqlite_source(db), ...)`) + `std/persist` (`persist table[T]`) + `std/kv` + inverted FTS + AVX2/AVX-512 SIMD vector index + crash-safe atomic write-sync/rename JSON stores + read-only `omegaclaw.db` importer.

---

## 3. Concurrency, Memory & Boot Architecture

- **Memory Discipline:** Leverages Lume's **4-Tier Atomic Memory Compactor** (`.rodata` singletons, 63-bit unboxed ints, 7-byte inline SSO strings, `24 B` `Cons`, `32 B` shared-shape records, demand-paged `LZ1` cold arenas for archived logs/conversations/RAG chunks) plus affine `own`/`&T`/`&mut T` and Perceus reuse.
- **Concurrency Safety (Lume `1.2.0` Execution Model):** Each Lume process executes on **1 OS thread**. Cooperative race-free concurrency inside a process uses `scope s` + `s.spawn` + typed channels `chan[T]` + `select`. True multi-core parallelism runs across **worker processes with zero-copy shared buffers** (`std/lane` with linear ownership handoff, `std/par`, `par for`, and Erlang-style supervision via `std/supervise`). Pure domain logic carries `/ pure` (`[E0200]`), and locked resources enforce ascending ranks (`[E0306]`).
- **Non-Blocking Cold Start:** Main thread initializes persistence header check, Tray, Quick-Ask, and GUI frame immediately (`target < 500 ms`), while MCP discovery, model sync, Reversa/CodeGraph warm-up, and background schedulers run on supervised worker scopes.
- **Zero-Crash Guarantee:** Checked signed 64-bit arithmetic traps cleanly on overflow; recoverable errors propagate as typed `Result[T, E]` values with a top-level GUI recovery view (preventing blank-screen crashes).

---

## 4. Runtime Data Directory (`~/.lumeclaw/`)

```text
~/.lumeclaw/
├── SOUL.md                    # Agent identity and persona
├── RULES.md                   # Safety and operational rules
├── USER.md                    # User profile (filled during onboarding)
├── MEMORY.md                  # Working memory (L1/L2)
├── BOOTSTRAP.md               # Initial onboarding ritual
├── LUMECLAW.md                # Consolidated runtime context
├── agents/                    # Sub-agent definitions & snapshots
├── skills/                    # Installed & learned procedural skills
├── conversations/             # Archived transcripts (eligible for LZ1 compaction)
├── background/                # Isolated CWD for scheduler & omnichannel runs
├── worktrees/                 # Isolated per-lane Git worktrees
├── runtime-cache/             # Optional downloaded local AI models & verified packs
└── data/
    ├── lumeclaw.wal           # Pure-Lume ACID write-ahead log & B+Tree storage (schema v178)
    ├── vectors.idx            # SIMD vector index (memories & knowledge chunks)
    ├── fts.idx                # Native inverted full-text search index
    ├── .secrets               # Encrypted fallback Vault store (when OS keychain unavailable)
    ├── device-unlock.enc      # Opt-in DPAPI/Keychain trust token
    ├── provider-models.json   # Atomic cached live model discovery catalog
    ├── logs/                  # Structured JSONL logs with panic/crash capture
    └── receipts/              # Ed25519-signed verifiable flight receipts
```

See [docs/03-DATABASE-AND-PERSISTENCE.md](docs/03-DATABASE-AND-PERSISTENCE.md) for the complete `v178` table mapping and optional read-only migration from `~/.omegaclaw/data/omegaclaw.db`.
