# LUMECLAW

> **Status: `v1.0.0` First-Class `claude-cli` + `agy` & `cf57c81` Audit Items 1–9 Build — Lume `1.2.0 (edition 2026)` (`2026.51.26`, delivery `2d58656a`).**
> Built 100% natively with **Lume `1.2.0`** (`C:\Lume\bin\lume.exe`). Includes `180` `.src` files, `10` native PE64 binaries (`2/10` with `badge: "verified"` `.lcert`: `archmap` `6816347e...`, `installer` `65a6771f...`), `29` Desktop routes (first-class `claude-cli` + `agy`, live `--discover-models` dynamic pickers with **`54` models across 5 CLIs** on host: `agy` 23, `claude-cli` 14 via zero-token `control_request` `initialize`, `codex` 9, `grok-cli` 4, `kimi-cli` 4; `DESC` rewind + git HEAD SHA checkpoint, async model-assisted compaction, expanded Night Shift + daemon scheduler, parallel 2–4 candidate Race w/ diff scoring, War Room parallel waves, distinct pipeline phases + artifact writer, `kb-search` composite PK/512-dim/500-chunk + async scope switch, upgraded ArchMap parser, per-device Keychain Ed25519 mesh receipt, honest `ui_disabled(true)` on Item 10 unhosted surfaces), **`49` CLI commands**, `18` built-in skills, and `release/LUMECLAW-Setup-1.0.0.exe` (**`4,567,120` B**, SHA-256 `5e1d029b9a01848c55745e4d97a4ae33bc6ce40cb25363f39933d941258ed812`).
> **Honest status (NOT 100% parity):** This build closes `cf57c81` audit items 1–9 (distinct from `docs/11` Section 8, which audited `fd70bbe`), verified by `--p0-self-test` `{"ok":true}`, `--headless-check` `boot_ms:699` (build) / `789` (installed), `lumeclaw-release.exe --manifest-all build` `10/10, certs_present: 2`, `BUILD_HASH_ALL_MATCH=True`, `RELEASE_HASH_MATCH=True`, and silent E2E (`DIR_STILL_EXISTS=False`, `LEFTOVER_COMPANION=0`). **Open pendencies & Item 10 NOT-completed scope** (unhosted surfaces disabled via `ui_disabled(true)`: Browser Visual/WebMCP DOM, Microfone/Whisper Local, Canais Omnichannel, Ambient DVR, Open Design Visual Canvas, Rollout OTA/Blockmap; OS `winsqlite3.dll` without C `sqlite-vec`; pure-Lume parser without C `tree-sitter`; Kanban trigger targeting `main`; omnichannel SQLite table without gateway bus; `kimi-cli` local OAuth grant invalid on host; `ollama` offline; `11/29` external OAuth MCPs not live-wired; `8/10` binaries without `.lcert` due to `[K0014]`; non-CT `std/hash` `hmac_sha1` `pendência 571`; `pendência 564`; prod Ed25519 signing; tri-machine rollout; `std/pqc`/linear `qubit`) are explicitly tracked in **[MASTER_TRACKING.md](MASTER_TRACKING.md#known-limitations--open-pendencies-not-completed)** and **[ROADMAP.md](ROADMAP.md#open-pendencies--known-limitations-not-done)**. Never claim an item is done when it is partial or unverified.

**LUMECLAW** is a **100% Pure Lume** Sovereign Personal AI Operating System by **OMEGA DEEPTECH SYSTEMS INC (ODSI / OmegaLabs)**. It is engineered as a 1:1 functional clone of **OmegaClaw `v7.1.0`** ("Sovereign Fleet & Self-Calibrating OS"), rebuilt from first principles in **Lume** with formal compile-time verification (`OmniProof-v4`: `QF_LIA` / `QF_NIA` / `lcert` / `ltv` / `lsmt`), constant-time cryptography (`[C0011]`), the 4-Tier Atomic Memory Compactor, and a native desktop GUI — **with zero Electron, zero Chromium/WebView2, zero React, zero TypeScript/JavaScript, zero Node.js, zero Python, zero SQLite C DLL, and zero OpenSSL**.

---

## Reference Sources (Read-Only)

| Reference | Path | Role |
| :--- | :--- | :--- |
| **OmegaClaw `v7.1.0`** | `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\55 - OMEGACLAW\REFERENCIA\OMEGACLAW-main` | Functional specification baseline (32 UI pages, 36 IPC domains / 644+ handlers, 30 MCP servers, schema `v178`, 112+ tables, 6 pipelines, v6/v7 Cognitive OS, Ed25519 signing) |
| **Installed Lume (`1.2.0`)** | `C:\Lume\bin\lume.exe` (`C:\Lume\DELIVERY.txt = 2d58656a`, User `PATH = C:\Lume\bin`) | Authoritative installed toolchain (`lume 1.2.0 (edition 2026)`) — **do NOT touch or use** the outdated folder `53 - LUME` |

---

## Why 100% Pure Lume? (Parity & Advantages Over OmegaClaw `v7.1.0`)

| Dimension | OmegaClaw `v7.1.0` (Reference) | **LUMECLAW (100% Pure Lume Target)** |
| :--- | :--- | :--- |
| **Language & Runtime** | TypeScript + React 19 + Electron 33 + Node 24/22 | **100% Pure Lume** (`.src` / `.lume`) compiled to native machine code (`Zero-C`) |
| **Third-Party Runtimes** | Electron/Chromium, Node 24/22, `better-sqlite3` ABI-130, `node-pty`, `keytar`, `pnpm` | **NONE** — single native binary + direct OS kernel syscalls (`desktop/os-bridge/`) and user-installed external AI/Git CLIs via `std.process` |
| **Installer Footprint** | ~744 MB NSIS installer (`823.95 MB` unpacked) | Target: compact native PE32+ GUI / ELF64 / Mach-O binary with optional modular assets |
| **Desktop UI** | React 19 + Tailwind + XTerm + Sigma/Graphology in Chromium | Native `std/winsys` + `std/gui` / `std/gfx` / `@ui-layout` (`lume build --subsystem windows --manifest --icon --version-info`) |
| **Memory Architecture** | V8 garbage collector (hundreds of MB idle) | **4-Tier Atomic Memory Compactor** (`.rodata`, 63-bit unboxed ints, 7-byte SSO strings, `24 B` `Cons`, `32 B` records, demand-paged `LZ1` cold arenas) + affine ownership & Perceus reuse |
| **Persistence Engine** | SQLite 3 (`better-sqlite3` C++ addon) + `sqlite-vec` | Lume `1.2.0` `std/sqlite` (native OS `System32\winsqlite3.dll`, zero bundled DLL) + `std/persist` (`persist table[T]`) + `std/kv` + native inverted FTS + SIMD vector index |
| **Cryptography & TLS** | Node OpenSSL + Electron `safeStorage` | **`118` `@secret @no_alloc` `[C0011]` constant-time kernels** (`lcrypto_tls`, `lx509`, `std/tls`, `std/keychain`, `std/redact`, `std/webhook`, `std/oidc`) |
| **Financial & Budget Safety** | IEEE-754 JS `number` | Exact base-10 `decimal(p, s)` and currency-tagged `money[USD]` with `QF_LIA` bounds |
| **Concurrency Safety** | Async event loop + mutexes | Structured actors, `std/supervise`, `std/lane`, linear channels `chan[T]` (`[E0305]`), ranked locks (`[E0306]`), `/ pure` isolation (`[E0200]`) |
| **Verification & Assurance** | Vitest + Playwright + TypeScript `tsc` | `lume verify` (`check` + `test` + `prove` + `fmt`), `lume certify`, `lume tv`, `lume stack`, `lume mcdc`, `lume audit unsafe`, `lume fuzz`, and proof-carrying binaries (`--cert` / `--cert-thin`) |
| **Targets** | Win64 / macOS / Linux (Electron builds) | Native PE32+ GUI (`--subsystem windows`), ELF64 (`x86_64`/`aarch64`/`riscv64`), Mach-O 64 (`aarch64`/`x86_64`), WASM |

> **Identity & Namespace Mapping:** `OmegaClaw` -> **`LUMECLAW`**, `~/.omegaclaw/` -> **`~/.lumeclaw/`**, `omegaclaw-asset://` -> **`lumeclaw-asset://`**, `omegaclaw-*` MCPs -> **`lumeclaw-*`**, `OmegaDesign Studio` -> **`LumeDesign Studio`**, `omega-sdk` -> **`lume-sdk`**.

---

## Documentation Index

| Document | Description |
| :--- | :--- |
| [ARCHITECTURE.md](ARCHITECTURE.md) | 6-layer 100% Pure Lume architecture, concurrency/memory model, OS-bridge boundaries, and `~/.lumeclaw/` layout |
| [ROADMAP.md](ROADMAP.md) | 9-phase delivery plan (Phase 0 -> Phase 8) with concrete deliverables, Lume gates, and exit criteria |
| [MEMORY.md](MEMORY.md) | Top-level persistent handoff pointer (full memory in [memory/](memory/README.md)) |
| [memory/README.md](memory/README.md) | Project & AI engineer memory (`AGENT_MEMORY`, `LUME_1_2_0_KNOWLEDGE`, `DECISIONS`, `SESSIONS`) |
| [agents/README.md](agents/README.md) | LUMECLAW seed agent roster (`roster/`) and runtime Markdown memory templates (`memories/`) |
| [docs/01-OMEGACLAW-REFERENCE-INVENTORY.md](docs/01-OMEGACLAW-REFERENCE-INVENTORY.md) | Complete verified inventory of OmegaClaw `v7.1.0` (32 pages, 22 stores, 36 IPC files, 30 MCPs, 6 pipelines, 14 v7 modules, 112+ tables) |
| [docs/02-LUME-LANGUAGE-MAPPING.md](docs/02-LUME-LANGUAGE-MAPPING.md) | TypeScript/Electron/Node -> 100% Pure Lume translation guide, stdlib reuse map, and `[I0003]` OS-syscall policy |
| [docs/03-DATABASE-AND-PERSISTENCE.md](docs/03-DATABASE-AND-PERSISTENCE.md) | Pure-Lume B+Tree/MVCC/WAL/FTS/SIMD vector store, all 112+ `v178` tables across 12 domains, and `omegaclaw.db` importer |
| [docs/04-IPC-AND-PROTOCOL-CONTRACTS.md](docs/04-IPC-AND-PROTOCOL-CONTRACTS.md) | Typed internal command/event bus (36 domains, 644+ ops), MCP (stdio + Streamable HTTP + OAuth 2.1 PKCE + `ui://`), A2A/Mesh, WebMCP, A2UI, Web Companion 2.0 |
| [docs/05-SECURITY-CRYPTO-AND-VERIFICATION.md](docs/05-SECURITY-CRYPTO-AND-VERIFICATION.md) | `[C0011]` crypto, Vault/Auth/TOTP/DPAPI, ODSI Ed25519 licensing, SSRF/Permission/Adversarial/Sandbox guards, formal certification pipeline |
| [docs/06-DESKTOP-UI-AND-EXPERIENCE.md](docs/06-DESKTOP-UI-AND-EXPERIENCE.md) | 100% native Lume desktop GUI (`std.gui`/`@ui-layout`), widget toolkit, 32-page route map, Tray/Quick-Ask/Lock/Panic, theme & `pt-BR` parity |
| [docs/07-RUNTIMES-ORCHESTRATOR-AND-AI.md](docs/07-RUNTIMES-ORCHESTRATOR-AND-AI.md) | 8 orchestrator SDKs, 10 sub-agent runtimes, Auto-Router, Budget Guard, Arena 2x-4x, Local Sovereign AI, Closed-Loop Auto-Calibration |
| [docs/08-PIPELINES-SWARM-AND-COGNITIVE-OS.md](docs/08-PIPELINES-SWARM-AND-COGNITIVE-OS.md) | 6 structured pipelines, Dynamic Workflows, Recipes, Swarm, Kanban, Code Intel (Repo-Graph/Archmap/Reversa), v6/v7 Cognitive OS |
| [docs/09-TOOLCHAIN-READINESS-CHECKLIST.md](docs/09-TOOLCHAIN-READINESS-CHECKLIST.md) | Day-1 runbook to verify the latest installed Lume toolchain and bootstrap Phase 0 |

---

## Repository Structure

```text
59 - LUMECLAW/
├── README.md                          # Project overview, parity table, and index
├── ARCHITECTURE.md                    # 6-layer 100% Pure Lume architecture specification
├── ROADMAP.md                         # 9-phase delivery plan and formal gates
├── MEMORY.md                          # Top-level persistent handoff pointer
├── memory/                            # Project & AI engineer memory (ADRs, Lume 1.2.0 KB, logs)
├── agents/                            # LUMECLAW seed agent roster & runtime memory templates
│   ├── roster/                        # Seed agents blueprint (10 runtimes, allowlists, roles)
│   └── memories/                      # SOUL/RULES/BOOTSTRAP templates & memory tier spec
├── docs/                              # 9 deep technical specifications (01..09)
├── core/                              # Layer 6: Foundation, Auth, Crypto, Security, Persistence
│   ├── auth/                          # Auth, TOTP, DPAPI/Keychain unlock, ODSI licensing
│   ├── crypto/                        # [C0011] constant-time primitives, TLS 1.3, X.509v3, entropy
│   ├── security/                      # SSRF, path, webhook, permission, adversarial & sandbox guards
│   └── db/                            # Pure-Lume B+Tree/MVCC/WAL, FTS, SIMD vectors, omegaclaw.db importer
├── runtime/                           # Layer 3a: Multi-runtime execution, routing & local AI
│   ├── providers/                     # 8 orchestrator SDKs & 10 sub-agent runtime drivers
│   ├── router/                        # Auto-Router, failover, decimal/money[USD] Budget Guard, Arena
│   └── local-ai/                      # Native embeddings, reranker, lume_llm_core, OCR, STT/TTS, Voice
├── intelligence/                      # Layer 4: Memory, Knowledge, Code Intel & Cognitive OS
│   ├── memory/                        # Letta L0/L1/L2, Graphiti, Mem0, Dreaming, Obsidian, mgraph
│   ├── knowledge/                     # Local RAG chunking, ingestion, benchmarks & citations
│   ├── code-intel/                    # Repo-Graph, 15-lang Archmap + Louvain, Reversa/Ghidra
│   └── cognitive-os/                  # Autopilot, Triggers, Flight Recorder, Eval Lab, v7 engines
├── orchestration/                     # Layer 3b: Autonomous work execution engines
│   ├── pipelines/                     # 6 structured pipelines (incl. dev-v2 + LumeDesign Studio) & Harness
│   ├── workflows/                     # Conversational Dynamic Workflows & YAML/JSON Recipes
│   ├── swarm/                         # Parallel Swarm runner, worker bridge, outbox & receipts
│   └── kanban/                        # Native per-repo Kanban boards, cards, events & agent actor
├── protocols/                         # Layer 2 & 5: Messaging, tools, federation & remote UX
│   ├── ipc/                           # Typed in-process command/event bus (36 domains, 644+ ops)
│   ├── mcp/                           # MCP Host/Client (stdio, Streamable HTTP, OAuth 2.1, ui://, WebMCP)
│   ├── a2a/                           # A2A Protocol & Tailscale Compute Mesh + Ed25519 receipts
│   ├── sync/                          # E2EE Multi-PC Sync (Dell-G3 <-> NOTACER <-> 950NBK)
│   └── channels/                      # Omnichannel Gateway (Telegram/Discord/Slack/WA) & Web Companion 2.0
├── desktop/                           # Layer 1: 100% Native Lume Desktop Shell & GUI
│   ├── gui/                           # std.gui/@ui-layout widgets, 32 views, Tray, Quick-Ask, Panic HUD
│   └── os-bridge/                     # Minimal fail-closed [I0003] OS syscall bridge (Win32/POSIX/Darwin)
├── mcp-servers/                       # 30 built-in pure-Lume lumeclaw-* MCP servers
├── verification/                      # Formal proof harnesses, LTV, MC/DC, stack bounds & qualification
└── distribution/                      # Native packaging, Ed25519 release signing & differential updater
```

Each subsystem directory contains its own `README.md` detailing responsibility, OmegaClaw `v7.1.0` reference files, planned pure-Lume modules, contracts/OS-bridge boundaries, and verification gates.
