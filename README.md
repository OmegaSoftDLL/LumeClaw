<div align="center">
  <img src="assets/lumeclaw-256.png" alt="LUMECLAW Logo" width="128" />

  # LUMECLAW

  **100% Pure Lume Sovereign Personal AI Operating System**  
  *OMEGA DEEPTECH SYSTEMS INC (ODSI / OmegaLabs)*

  ![Version](https://img.shields.io/badge/release-v1.0.0-6D28D9?style=flat-square)
  ![100% Pure Lume](https://img.shields.io/badge/language-100%25%20Pure%20Lume-6D28D9?style=flat-square)
  ![Lume Toolchain](https://img.shields.io/badge/Lume-1.2.0%20(2026.51.33)-10B981?style=flat-square)
  ![Certificates](https://img.shields.io/badge/.lcert%20v2-10%2F10-10B981?style=flat-square)
  ![PQC](https://img.shields.io/badge/PQC-ML--KEM--768%20%2B%20ML--DSA--65-7C3AED?style=flat-square)
  ![Tests](https://img.shields.io/badge/tests-0%20failures-10B981?style=flat-square)
  ![CI](https://github.com/OmegaSoftDLL/LumeClaw/actions/workflows/ci.yml/badge.svg)
  ![License](https://img.shields.io/badge/license-Apache--2.0-10B981?style=flat-square)
</div>

---

> [!IMPORTANT]
> - **100% Written in the [Lume](https://github.com/OmegaSoftDLL/Lume) Programming Language:** Every module (`.src`), native Win64 GUI, CLI, daemon, MCP host/servers, cryptography, persistence, and verification gate is written **100% in Lume**. Zero Electron, Chromium/WebView2, React, TypeScript/JavaScript, Node.js, Python, bundled SQLite C DLL, or OpenSSL — **enforced automatically by CI (`hygiene-and-policy`)**.
> - **Open Collaboration, Owner-Only Merges into `main`:** Anyone is welcome to fork this repository, open Issues and Discussions, and submit Pull Requests under the **[Apache License, Version 2.0](LICENSE)**. **Merging into `main` is restricted exclusively to `@OmegaSoftDLL`** (`auto-merge` is disabled, CODEOWNERS review and green CI are required, and only `@OmegaSoftDLL` holds write/merge permissions).

**LUMECLAW** is a native, sovereign Personal AI Operating System built with **Lume `1.2.0 (edition 2026)` — `2026.51.33 (202ffb92)`**, targeting functional parity with **OmegaClaw `v7.1.0`** without heavy web/runtime stacks.

> [!NOTE]
> **Honest Scope (`v1.0.0`):** Core backend, CLI, daemon, cryptography, persistence, and desktop workflows run natively and pass **0 test failures**. Several surfaces without a hosted runtime remain explicitly **disabled in the UI (`ui_disabled(true)`)** with clear explanations rather than mocked: continuous 24/7 Ambient DVR (on-demand WinRT OCR is live), visual Chromium/WebMCP DOM, live microphone / local Whisper, continuous omnichannel polling bots, Open Design visual canvas, and signed OTA blockmap rollout. Production Ed25519 release signing and tri-machine rollout remain pending. See **[MASTER_TRACKING.md](MASTER_TRACKING.md#known-limitations--open-pendencies-not-completed)** for the full status matrix.

---

## Release `v1.0.0` Highlights

| Capability | Status | Details |
| :--- | :--- | :--- |
| **Native Desktop Shell** | Live (`29` routes) | Built with `std/uikit` + `std/uidraw` (`--subsystem windows`), `PerMonitorV2` manifest, embedded icon, round password dots verified in `std/uisoft`, 2-row Chat toolbar, non-blocking 60 ms async job poller |
| **Headless CLI** | Live (`54` commands) | `--discover-models`, `--ai-stream`, `--pqc-status`, `--ambient-snapshot`, `--ocr-file`, `--mcp-oauth-*`, `--race-worktree`, `--night-shift`, `--kb-search`, `--mesh-dispatch`, and more |
| **Multi-Provider AI & Discovery** | Live (`54` models / `5` CLIs) | First-class **`claude-cli`** (`14` models via zero-token `control_request` `initialize`), **`agy`** (`23`), **`codex`** (`9`), **`grok-cli`** (`4`), **`kimi-cli`** (`4`), plus HTTP/SSE/NDJSON providers |
| **Post-Quantum Cryptography** | Live (`26/26` NIST KATs) | Native `std/pq`: **`ML-KEM-768`** (FIPS 203), hybrid **`Ed25519 + ML-DSA-65`** (FIPS 204) seals in Flight Recorder & Mesh receipts, **`SLH-DSA`** (FIPS 205), TLS 1.3 **`X25519MLKEM768`** (`std/tlskx`) |
| **Auth Gate & Secrets Vault** | Live | Argon2id (`std/password`) with persistent lockout, native constant-time **`std/totp`** (RFC 6238), OS Keychain (`std/keychain`) with masked inputs & eye toggles |
| **Ambient Screen OCR** | Live (on-demand) | Native WinRT `Windows.Media.Ocr` (`std/ocr`) + `std/winsys` screen capture (`1920x1080`), secret redaction, SHA-256 hash stored in SQLite |
| **MCP Ecosystem & OAuth 2.0** | Partial (`18` live + `11` OAuth/key) | `18/29` local SQLite/FS MCP servers live + native `std/oauth` PKCE client for the 11 external integrations (Google OAuth2+PKCE awaits `GOOGLE_OAUTH_CLIENT_ID` in Vault) |
| **Persistence & Catalogs** | Live (`schema v178`) | OS `System32\winsqlite3.dll` (zero bundled DLL), single persistent handle, `107` seed agents, `18` built-in `SKILL.md` skills, `18` Companion HTTP/SSE routes |
| **Verification & Assurance** | Live (`0` failures) | `totp` `12/12`, `pqc_hybrid` `12/12`, `mcp_oauth` `5/5`, `cli` `80/80`, `daemon` `60/60`, `wave26` `8/8`, `wave27` `7/7`, `master` `10/10`, `0` `[W0013]` warnings, `MANIFEST-ALL` `complete:true` |

---

## Certified Native Binaries (`10/10` `.lcert` `hash_version: 2`)

All 10 Windows PE64 executables are built with **Lume `1.2.0 (edition 2026)` — `2026.51.33 (202ffb92)`** and include embedded `assets/lumeclaw.ico` and proof-carrying `.lcert` (`hash_version: 2`) certificates:

| Binary | Role | Size | SHA-256 | Certificate (`lume verify-binary`) |
| :--- | :--- | ---: | :--- | :--- |
| `lumeclaw-archmap.exe` | 15-lang repo scanner & architecture graph | `343,040` B | `34c57ea4...c851d7` | **`verified`** |
| `lumeclaw-installer.exe` | Native installation & integrity checker | `774,656` B | `4dfb540b...fd2c9` | **`verified`** |
| `lumeclaw-release.exe` | Manifest builder (`--manifest-all`) & fleet gate | `784,896` B | `56570f03...b2ac8d` | **`verified`** |
| `lumeclaw-orchestrator.exe` | Pipeline & orchestration runner | `939,520` B | `c9168587...195dd0` | **`verified`** |
| `lumeclaw-rag.exe` | Local RAG chunking & retrieval CLI | `968,704` B | `cafbd159...05586` | **`verified`** |
| `lumeclaw-mcp.exe` | JSON-RPC 2.0 MCP server bridge | `1,130,496` B | `3dd5936c...0ae6e25` | **`verified`** |
| `lumeclaw-companion.exe` | HTTP/SSE/A2A Companion (`18` routes) | `3,042,816` B | `88d2a5c8...61ef73` | **`verified-except`** * |
| `lumeclaw-cli.exe` | Headless CLI (`54` commands) | `3,720,704` B | `124ecad1...3cd82a` | **`verified-except`** * |
| `lumeclaw-daemon.exe` | Cron, triggers & Night Shift daemon | `2,989,568` B | `43afbf1d...58315` | **`verified-except`** * |
| `lumeclaw-desktop.exe` | Native Win64 Desktop GUI (`29` routes) | `8,199,680` B | `366d70f9...e006c6` | **`verified-except`** * |

*\* Accepted via `--except=inflate_gives_the_bytes_of_the_stream,deflate_stands_for_its_input` (two `std/deflate` decompression round-trip obligations; all other obligations are proven).*

---

## Quick Start

### 1. Download Release `v1.0.0` (Windows x64)

Download from **[Releases → `v1.0.0`](https://github.com/OmegaSoftDLL/LumeClaw/releases/tag/v1.0.0)** (both packages bundle **`LICENSE`**, **`NOTICE`**, **`README.md`**, **`18` skills**, and all **`10` `.lcert`** certificates):

| Package | Size | SHA-256 |
| :--- | ---: | :--- |
| **`LUMECLAW-Setup-1.0.0.exe`** (Inno Setup installer, Apache-2.0 dialog, `pt-BR` / `en`) | `5,877,962` B (~5.61 MB) | `e16706e2d0504e3c658acb308bd723f5f5599d77dbffe1915073c1ff6fb2d74a` |
| **`LUMECLAW-1.0.0-win64-binaries-and-lcerts.zip`** (10 `.exe` + 10 `.lcert` + `LICENSE` + `NOTICE` + 18 skills) | `10,501,087` B (~10.01 MB) | `e1e9482e6b44eaabd650630b08c9275e8a67c5b2df04fc7a447ff4bf68ebc8da` |
| **`SHA256SUMS-v1.0.0.txt`** | `1,154` B | Combined checksum manifest (13 entries) |
| **`build-SHA256SUMS.txt`** (`SHA256SUMS`) | `952` B | Individual binary & icon checksums (11 entries) |

### 2. Verify Checksums & Formal Certificates

```powershell
# Verify installer SHA-256
Get-FileHash .\LUMECLAW-Setup-1.0.0.exe -Algorithm SHA256

# Verify strict proof-carrying binary certificate
lume verify-binary .\lumeclaw-archmap.exe

# Verify binaries using std/deflate (HTTP gzip)
lume verify-binary --except=inflate_gives_the_bytes_of_the_stream,deflate_stands_for_its_input .\lumeclaw-desktop.exe
```

### 3. Build & Test from Source

Requires **Lume `1.2.0 (edition 2026)` — `2026.51.33 (202ffb92)`** on `PATH` and **Inno Setup 6** (optional, for the installer):

```powershell
git config core.hooksPath .githooks
lume self verify
lume test core/auth/totp_rfc6238.src
lume test core/crypto/pqc_hybrid.src
lume test protocols/mcp/mcp_oauth_client.src
lume test core/lumeclaw_cli.src
lume test orchestration/workflows/lumeclaw_daemon.src
lume run verification/lumeclaw_master_gate.src
lume build --cert --subsystem windows --icon assets/lumeclaw.ico desktop/lumeclaw_desktop.src -o build/lumeclaw-desktop.exe
```

---

## Architecture (6 Layers, 100% Pure Lume)

```text
LUMECLAW/
├── core/              # Layer 6: Auth (Argon2id + std/totp), PQC/CT crypto, security guards, SQLite v178
├── runtime/           # Layer 3a: Multi-provider drivers (agy, claude-cli, codex, grok, kimi), router, local AI
├── intelligence/      # Layer 4: L0/L1/L2 memory, local RAG, 15-lang ArchMap, Cognitive OS v7
├── orchestration/     # Layer 3b: 6 pipelines, dynamic workflows, daemon, swarm, Kanban, 107 agents
├── protocols/         # Layer 2 & 5: IPC bus, MCP + std/oauth PKCE, A2A/Mesh (PQC), E2EE Sync, Companion
├── desktop/           # Layer 1: Native Win64 GUI (29 routes), ConPTY (8 tabs), Win32 OS bridge
├── mcp-servers/       # Built-in pure-Lume lumeclaw-* MCP servers (18 live SQLite/FS)
├── skills/            # 18 built-in SKILL.md agent skills
├── verification/      # Formal verification gates (wave26, wave27, master_gate) & patch certifier
├── distribution/      # Native installer, release manifest gate, Inno Setup script
├── assets/            # Official icon, PerMonitorV2 manifest, wizard artwork
├── docs/              # Technical specs (01–10) & external audit baseline (11)
└── memory/            # Persistent project ADRs, Lume KB, session logs
```

---

## Documentation & Governance

| Document | Purpose |
| :--- | :--- |
| [ARCHITECTURE.md](ARCHITECTURE.md) | 6-layer pure-Lume architecture & OS-bridge boundaries |
| [MASTER_TRACKING.md](MASTER_TRACKING.md) | Live status dashboard, release hashes & honest open limitations |
| [ROADMAP.md](ROADMAP.md) | Phase plan, gates & post-quantum roadmap (`ADR-009`–`ADR-011`) |
| [SECURITY.md](SECURITY.md) | Security model, cryptographic guarantees & private vulnerability reporting |
| [CONTRIBUTING.md](CONTRIBUTING.md) | 100% Pure Lume mandate, open PR workflow, owner-only merge rule |
| [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) | Community & contributor standards |
| [LICENSE](LICENSE) | Apache License, Version 2.0 |
| [NOTICE](NOTICE) | Apache-2.0 copyright and attribution notice |
| [memory/DECISIONS.md](memory/DECISIONS.md) | Architecture Decision Records (`ADR-001` through `ADR-011`) |
| [memory/LUME_1_2_0_KNOWLEDGE.md](memory/LUME_1_2_0_KNOWLEDGE.md) | Lume `1.2.0` (`2026.51.25`–`.33`) technical knowledge base |

---

<div align="center">
  <sub>Copyright © 2026 <strong>OMEGA DEEPTECH SYSTEMS INC (ODSI / OmegaLabs)</strong>. Licensed under the <a href="LICENSE">Apache License, Version 2.0</a>.</sub>
</div>
