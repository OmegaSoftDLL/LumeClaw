# LUMECLAW — Master Tracking Document (Planned, Completed & Remaining)

> **Last Updated:** 2026-12-25
> **Release Marker:** `LUMECLAW_V1_0_0_LUME_2026_51_33_APACHE2_PUBLIC_2026_12_25`
> **Public Repository & License:** **`https://github.com/OmegaSoftDLL/LumeClaw`** (**Public**, **Apache License 2.0**, `100% Pure Lume`, CI `hygiene-and-policy`, open PR collaboration with merges into `main` exclusively by `@OmegaSoftDLL`)
> **Honest Parity Spec (Item-by-Item, Page-by-Page):** **[docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md](docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md)** — audit of ALL **32 OmegaClaw `v7.1.0` pages**, **73 IPC namespaces / 740 methods**, and the 6-Wave Plan (Waves A–F).
> **Independent Audit Baseline:** **[docs/11-AUDITORIA-ANTIGRAVITY-GAP-OMEGACLAW.md](docs/11-AUDITORIA-ANTIGRAVITY-GAP-OMEGACLAW.md)** — committed verbatim (`a6df019`). Rebuilt & certified on **Lume `2026.51.33 (202ffb92)`**: **`10 / 10` `.lcert` (`hash_version: 2`)** — **`6/10` `badge: "verified"`** (`archmap`, `installer`, `release`, `orchestrator`, `rag`, `mcp`) + **`4/10` `badge: "verified-except"`** (`companion`, `cli`, `daemon`, `desktop` accepting only `inflate_gives_the_bytes_of_the_stream,deflate_stands_for_its_input`), round password dots verified in `std/uisoft`, 0 test failures (`totp` `12/12`, `pqc_hybrid` `12/12`, `mcp_oauth` `5/5`, `cli` `80/80`, `daemon` `60/60`, `wave26` `8/8`, `wave27` `7/7`, `master` `10/10`), packaged in `release/LUMECLAW-Setup-1.0.0.exe` (**`5,877,962` B**, SHA-256 `e16706e2d0504e3c658acb308bd723f5f5599d77dbffe1915073c1ff6fb2d74a`).
> **Project Root (Isolated):** `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\59 - LUMECLAW` (`main...origin/main`, pure LF `\n`)
> **Parity Reference (Read-Only):** OmegaClaw `v7.1.0` (`55 - OMEGACLAW\REFERENCIA\OMEGACLAW-main`)
> **Authoritative Toolchain:** `C:\Lume\bin\lume.exe` — `lume 1.2.0 (edition 2026)`, **`2026.51.33`**, delivery **`202ffb92`** (`lume self verify`: `435` files, `manifest_verified: true`, `zero_c_required: true`)
> **Packaging Toolchain:** Inno Setup 6 (`6.7.3`)
> **Related Docs:** [ROADMAP.md](ROADMAP.md) · [ARCHITECTURE.md](ARCHITECTURE.md) · [MEMORY.md](MEMORY.md) · [memory/DECISIONS.md](memory/DECISIONS.md) · [memory/SESSIONS.md](memory/SESSIONS.md)

---

## 1. Executive Status Dashboard

| Metric | Planned | Completed / Verified | Status |
| :--- | :--- | :--- | :--- |
| Pure Lume source modules (`.src`) | 167+ | **182 `.src` on disk** (`100% Pure Lume`, enforced by CI + `.gitattributes` Linguist rules; 0 Electron/JS/TS/Node/Python/bundled DLL) | DONE |
| Native PE64 executables (`build/*.exe`) | 10 | **10 / 10** (all rebuilt w/ `--cert` on Lume `2026.51.33 (202ffb92)` & embedded `assets/lumeclaw.ico`, `0` `[W0013]` warnings) | DONE |
| Single-file commercial installer (`release/`) | 1 | **`LUMECLAW-Setup-1.0.0.exe`** (`5,877,962` B / ~5.61 MB, SHA-256 `e16706e2d0504e3c658acb308bd723f5f5599d77dbffe1915073c1ff6fb2d74a`; Apache-2.0 `LicenseFile`, bundles `LICENSE` + `NOTICE` + `10` `.lcert` + `18` skills; unsigned — prod Ed25519 signing pending) | PARTIAL |
| Desktop GUI pages (`std/uikit` + `std/uidraw`) | 32 (OmegaClaw `v7.1.0`) | **29 routes live** (`--p0-self-test` `{"ok":true}`, round password dots verified in `std/uisoft`, 2-row Chat toolbar, `CLI 54 comandos`, `Manter últimos N turnos:`, hybrid `Ed25519+ML-DSA-65` Flight seal, on-demand WinRT Screen OCR `std/ocr`, external MCP OAuth 2.0 PKCE `std/oauth`, constant-time `std/totp`; honest `ui_disabled(true)` remains on continuous DVR 24/7, visual Chromium/WebMCP DOM, mic/local Whisper, omnichannel bots, Open Design canvas, and signed OTA blockmap) | PARTIAL |
| SQLite schema (`System32\winsqlite3.dll`) | v178 (37 + ext tables) | **v178** (`37` base + `19` ext tables incl. `scheduled_task_meta` & `calibration_proposals`, single persistent handle) | DONE |
| Built-in skills (`skills/*/SKILL.md`) | 18 | **18 / 18** (rebranded to `LUMECLAW`, pure LF) | DONE |
| Seed agents catalog | 107 | **107 / 107** (17 groups, async `--seed-agents` in `boot-hydrate`) | DONE |
| MCP servers (catalog / live SQLite+FS) | 29 / 29 | **29 catalog / 18 live SQLite+FS + 11 OAuth/API-key status & PKCE client (`std/oauth`)** (Google OAuth2+PKCE awaits `GOOGLE_OAUTH_CLIENT_ID` in Vault) | PARTIAL |
| Native CLI commands (`lumeclaw-cli.exe`) | 54 | **54 / 54** (incl. `--ocr-file`, `--pqc-status`, `--mcp-oauth-{status,login,logout}`, WinRT `--ambient-snapshot`, hybrid PQC `--mesh-dispatch`) | DONE |
| Companion HTTP/SSE/A2A routes | 18 | **18 / 18** (port `18130`, Bearer CT, Prometheus) | DONE |
| Verification gates (`master`, `wave27`, `wave26`) | 3 active | **3 / 3 active gates PASS EXIT 0** (`wave26` `8/8`, `wave27` `7/7`, `master` `10/10`, `lume_delivery: "202ffb92"`; `totp` `12/12`, `pqc_hybrid` `12/12`, `mcp_oauth` `5/5`, `cli` `80/80`, `daemon` `60/60`, **0 failures**) | DONE |
| Binary formal certificate (`lume verify-binary`) | 10 | **10 / 10 certified (`hash_version: 2`, `2026.51.33`)**: **`6/10` `badge: "verified"`** + **`4/10` `badge: "verified-except"`** (`--except=inflate_gives_the_bytes_of_the_stream,deflate_stands_for_its_input`) | DONE (v2 certified) |
| GitHub Governance & CI | Public Apache-2.0 | **`OmegaSoftDLL/LumeClaw` public Apache-2.0**, `ci.yml` (`hygiene-and-policy`), Dependabot, Secret Scanning + Push Protection, Branch Protection (owner-only `@OmegaSoftDLL` merge, `allow_auto_merge: false`), `.gitattributes` Linguist 100% Lume | DONE |
| Production Ed25519 release signing (`kid 1494178398f756ce`) | 1 | Pending signing run on release host | PENDING |
| Tri-machine live deployment (`Dell-G3`, `NOTACER`, `950NBK`) | 3 | Silent install/uninstall E2E verified locally on `Dell-G3` | PENDING (rollout) |
| Post-Quantum & Quantum (`ADR-009`, Ledger `426`–`436`) | 3 phases | **Phase 1 SHIPPED (`std/pq` `ML-KEM-768`, `Ed25519+ML-DSA-65`, `SLH-DSA`, TLS 1.3 `X25519MLKEM768`, `26/26` NIST KATs)**; linear `qubit` & real-time QEC pending | PARTIAL (Phase 1 DONE) |

### Release `1.0.0` Artifact Summary (Rebuilt 2026-12-25 on Lume `2026.51.33`)

- **Single-File Installer:** `release/LUMECLAW-Setup-1.0.0.exe`
  - Size: **`5,877,962` bytes (~5.61 MB)**
  - SHA-256: `e16706e2d0504e3c658acb308bd723f5f5599d77dbffe1915073c1ff6fb2d74a` (matches `release/SHA256SUMS`, pure LF)
  - Languages: **Brazilian Portuguese (`pt-BR`)** + **English** (displays Apache-2.0 `LicenseFile`)
  - Contents: All **10** icon-embedded PE64 binaries + all **10** `hash_version: 2` `.lcert` files + `LICENSE` + `NOTICE` + `assets/lumeclaw.ico` + `build/SHA256SUMS` (11 entries) + `README.md` + all **18** nested `skills/*/SKILL.md` skills + uninstaller
- **Portable Archive:** `LUMECLAW-1.0.0-win64-binaries-and-lcerts.zip`
  - Size: **`10,501,087` bytes (~10.01 MB)**
  - SHA-256: `e1e9482e6b44eaabd650630b08c9275e8a67c5b2df04fc7a447ff4bf68ebc8da`
  - Contents: Explicit 10 `.exe` + 10 `.lcert` + `SHA256SUMS` + `assets/lumeclaw.ico` + `README.md` + `LICENSE` + `NOTICE` + `skills/` (18 skills)
- **Ready-to-Run Launcher:** `C:\Users\ricar\.omega\install-lumeclaw.ps1` (`ParseErrors=0`, `NonAscii=0`)
- **Official Brand Assets (`assets/`):** `lumeclaw.ico` (`67,864` B, 16–256 px), `lumeclaw-256.png` (`24,779` B), `lumeclaw.manifest.xml` (`PerMonitorV2`), `wizard-sidebar.bmp`, `wizard-small.bmp`

### Known Limitations & Open Pendencies (NOT Completed)

> **Honesty Mandate (2026-12-22):** Never mark any item below as `DONE` or complete until it is implemented, live-verified, and free of the listed caveat.

| # | Area | Status | Exact Limitation / Pending Work |
| :--- | :--- | :--- | :--- |
| 1 | **`kimi-cli` (`2.4.1`)** | `NOT VERIFIED` | Prompt moved off `-p` argv to `kimi acp` stdin JSON-RPC session, **but local OAuth grant on `Dell-G3` returned invalid**, so live inference was NOT verified. |
| 2 | **`ollama` local** | `NOT VERIFIED` | Local server (`127.0.0.1:11434`) was offline during verification. |
| 3 | **Omnichannel (`Telegram`, `Discord`, `Slack`, `WhatsApp`)** | `DISABLED (Unhosted)` | Disabled via `ui_disabled(true)` in UI with explicit reason; Settings flags + Keychain slots only — NO live continuous polling/webhook daemon. |
| 4 | **Voice STT / Mic (`--audio-transcribe`)** | `PARTIAL / DISABLED` | Live microphone & local Whisper button disabled (`ui_disabled(true)`); file-based `--audio-transcribe` requires an OpenAI or Groq API key in OS Keychain. |
| 5 | **Browser Visual / WebMCP DOM** | `PARTIAL / DISABLED` | Visual/WebMCP DOM actions disabled (`ui_disabled(true)`); NO embedded Chromium/WebView2 runtime. SSRF-guarded HTTP fetch + declarative `ui://` projection remain available. |
| 6 | **Ambient DVR 24/7** | `PARTIAL / DISABLED` | **On-demand WinRT Screen OCR (`std/ocr`, `1920x1080`) IS LIVE** via `--ambient-snapshot` and `--ocr-file`; continuous 24/7 background DVR remains disabled (`ui_disabled(true)`). |
| 7 | **Open Design Canvas & Signed OTA Blockmap** | `DISABLED (Unhosted)` | Disabled via `ui_disabled(true)` in UI; require external WebView/canvas runner and signed OTA production server. |
| 8 | **Desktop UI vs OmegaClaw `v7.1.0`** | `PARTIAL` | `29` routes vs OmegaClaw's `32` pages (Chat toolbar fixed to 2 intentional rows; `CLI 54 comandos` & `Manter últimos N turnos:` synced). |
| 9 | **External MCP OAuth (`11/29`)** | `PARTIAL` | `18/29` local SQLite/FS MCP servers are live; native `std/oauth` PKCE client (`protocols/mcp/mcp_oauth_client.src`, `5/5` PASS) is implemented for the 11 external integrations, but live Google OAuth2+PKCE awaits `GOOGLE_OAUTH_CLIENT_ID` in OS Keychain. |
| 10 | **`std/deflate` 2 Proof Obligations** | `ACCEPTED (verified-except)` | `6/10` binaries are strictly `badge: "verified"`; `4/10` (`companion`, `cli`, `daemon`, `desktop`) are `badge: "verified-except"` accepting `inflate_gives_the_bytes_of_the_stream,deflate_stands_for_its_input` (8/10 `std/deflate` obligations proven in Lume `2026.51.32`/`.33`). |
| 11 | **Production Ed25519 Signing** | `PENDING` | Release installer (`release/LUMECLAW-Setup-1.0.0.exe`) is NOT signed with production Ed25519 release key (`kid 1494178398f756ce`) yet. |
| 12 | **Tri-Machine Fleet Rollout** | `PENDING` | Silent install/uninstall E2E verified locally on `Dell-G3` only; rollout to `NOTACER` (`100.74.196.89`) and `950NBK` (`100.67.85.21`) pending. |
| 13 | **Quantum Phase 2–3 (`ADR-009`)** | `BLOCKED (Lume)` | Phase 1 (`std/pq` `ML-KEM-768`, `Ed25519+ML-DSA-65`, `SLH-DSA`, `X25519MLKEM768`) IS SHIPPED (`26/26` NIST KATs). Real-time QEC (`@realtime`) and linear `qubit` (`std/quantum`) await future Lume releases. |
| 14 | **Cross-Platform Desktop Packaging** | `PENDING` | Windows PE64 verified; macOS AppKit & Linux X11 desktop packaging not yet built/verified. |
| 15 | **Binary / Engine Extras** | `PARTIAL` | OS `winsqlite3.dll` lacks C `sqlite-vec`; pure-Lume ArchMap lacks C `tree-sitter`; Chat attachments inline text up to `8,192 B` (no image/binary upload); exact invoice pricing per model alias is simplified (micro-USD estimate); Darwin-Gödel code-patch mutation remains manual. |

### Recently Resolved Items (No Longer Open!)

- **Constant-time TOTP (`pendência 571`):** Resolved via native **`std/totp`** (`core/auth/totp_rfc6238.src`, `12/12` PASS on `2026.51.30`–`.33`).
- **`uisoft` Password Bullet Glyph:** Resolved in Lume `2026.51.32` (crisp round dots visually verified).
- **10/10 `.lcert` Formal Certificates:** Resolved in Lume `2026.51.32`/`.33` (`6/10` `verified` + `4/10` `verified-except`).
- **Stdlib Test Failures & `embed.src` Failures:** Resolved in Lume `2026.51.30` (`0` failures across all active suites).
- **Chat Toolbar `Limpar` Wrap, `CLI 49 comandos` & Rewind Label:** Resolved in `desktop/gui/views_ops.src` (this build).
- **GitHub Public Apache-2.0, CI & Owner-Only Merge:** Configured on `OmegaSoftDLL/LumeClaw` (`.gitattributes` Linguist 100% Lume, `ci.yml`, `dependabot.yml`, Branch Protection, Secret Scanning + Push Protection).

---

## 2. Complete Phase & Wave Execution Tracker

| Phase / Wave | Scope | Result | Verification |
| :--- | :--- | :--- | :--- |
| **Phase 0** | Toolchain check, `lume.toml`, `.gitattributes`, `core/lumeclaw_boot.src` | DONE | `lume verify` `1/1`, console + GUI smoke |
| **Phase 1** | Core crypto, security, auth, licensing, SQLite `v178`, read-only importer (`13` modules) | DONE (`d541302`) | `lume verify` `15/15`, `phase1_gate` ok |
| **Phase 2** | Typed IPC bus (36 domains) & multi-runtime providers (`10` modules) | DONE (`422e4e1`) | `lume verify` `11/11`, `phase2_gate` ok |
| **Phase 3** | Desktop models, GUI components, ConPTY/Win32 bridge, **29-route Desktop** | PARTIAL (29/32) | Round dots verified, 2-row toolbar, `--p0-self-test` OK |
| **Phase 4** | MCP host/client, `turn_binding`, PKCE (`std/oauth`), A2UI, catalog (`29`), **18 live SQLite/FS servers** | PARTIAL (`18` + `11` OAuth) | `mcp_oauth` `5/5`, live JSON-RPC |
| **Phase 5** | Memory (L0/L1/L2, Dreaming, Obsidian LF), Local RAG, Embeddings/Reranker, Code-Intel | DONE (core) | `wave26`/`wave27` ok, `512`-dim `--kb-search` |
| **Phase 6** | 6 Pipelines, Design Lock, Dynamic Workflows (`std/embed` VM), Swarm, Kanban | DONE | Real phase artifacts, `embed.src` `12/12` |
| **Phase 7** | Router, Budget Guard, Arena, E2EE Sync, Companion 18 routes, A2A, WASAPI Audio, WebSocket | DONE (core) | Live loopback TCP `18130`–`18135` |
| **Phase 8** | Cognitive OS v7 (Eval Lab, War-Room parallel Kahn waves, Darwin-Gödel, parallel 2–4 Race, Night Shift, Auto-Calibration), Installer & Release Gate | PARTIAL (core live) | Setup `1.0.0` Apache-2.0 packaged |
| **PQC Phase 1 (`ADR-009`)** | `std/pq` (`ML-KEM-768`, `Ed25519+ML-DSA-65`, `SLH-DSA`, TLS 1.3 `X25519MLKEM768`) | DONE (`c8306a2`) | `pqc_hybrid` `12/12`, `26/26` NIST KATs |
| **Lume `2026.51.33` + Public Apache-2.0** | `10/10` `.lcert` on `202ffb92`, Apache-2.0 `LICENSE`/`NOTICE`/Inno Setup dialog, CI `hygiene-and-policy`, Dependabot, Linguist 100% Lume, owner-only merge | DONE (current) | `0` failures, `MANIFEST-ALL` `complete:true` |

---

## 3. Ten Certified Native PE64 Binaries (`build/SHA256SUMS`, `2026.51.33 / 202ffb92`)

All 10 executables are compiled with `--cert --icon assets/lumeclaw.ico` (`67,864` B, 16–256 px), `0` `[W0013]` warnings, and zero external runtime dependencies.

| # | Binary | Bytes | SHA-256 | Certificate (`lume verify-binary`) |
| :--- | :--- | ---: | :--- | :--- |
| 1 | `lumeclaw-archmap.exe` | 343,040 | `34c57ea4064a77e6cac201474dbcd7958f2e6e8162ad057987396b3a17c851d7` | **`verified`** |
| 2 | `lumeclaw-cli.exe` | 3,720,704 | `124ecad1cbf5331ac4b991de1ab83f1721443caedaf28c4510f10933243cd82a` | **`verified-except`** * |
| 3 | `lumeclaw-companion.exe` | 3,042,816 | `88d2a5c874eac3bad60f256a502004c828a3ce5e8bea8b03fe6c6df2ca61ef73` | **`verified-except`** * |
| 4 | `lumeclaw-daemon.exe` | 2,989,568 | `43afbf1d943570a58f9ac402a0afafb4387123f2e3101f0930c4b3cfc3258315` | **`verified-except`** * |
| 5 | `lumeclaw-desktop.exe` | 8,199,680 | `366d70f919685567a4b4c0147db2f8052c3fa0118c932d5df9df60d0b3e006c6` | **`verified-except`** * |
| 6 | `lumeclaw-installer.exe` | 774,656 | `4dfb540b40ace0da3c380e110c0fa4a9c634540694d5e619fb24f8cf5c6fd2c9` | **`verified`** |
| 7 | `lumeclaw-mcp.exe` | 1,130,496 | `3dd5936c1776ed69ece974255b477fb97755049a2811b2d9a780d86fe0ae6e25` | **`verified`** |
| 8 | `lumeclaw-orchestrator.exe` | 939,520 | `c91685870bd4a73e5ecf7cff5c3ceec46519178cfea426600a4981b913195dd0` | **`verified`** |
| 9 | `lumeclaw-rag.exe` | 968,704 | `cafbd159c714c4f9baf45cc189022e6ebb319db633d5989ca3739a5a1ae05586` | **`verified`** |
| 10 | `lumeclaw-release.exe` | 784,896 | `56570f038a81d45fa4b2837570c01b7f7e98d691e28ab6670b3f2a6052b2ac8d` | **`verified`** |

*\* Accepted via `--except=inflate_gives_the_bytes_of_the_stream,deflate_stands_for_its_input`.*

---

## 4. MCP Servers (29 Catalog / 18 Live + 11 OAuth PKCE), 18 Skills, 54 CLI Cmds & 18 Companion Routes

- **Core MCP Live (10/10):** `lumeclaw-kanban`, `lumeclaw-agents`, `lumeclaw-skills`, `lumeclaw-pipeline-control`, `lumeclaw-swarm`, `lumeclaw-dynamic-workflows`, `lumeclaw-preview`, `lumeclaw-telegram`, `lumeclaw-toolscript`, `lumeclaw-user-question`.
- **Memory MCP Live (8/8):** `memory-search`, `knowledge-base`, `graph-search`, `repo-graph`, `local-agents`, `local-llm`, `jev-files` (path-guarded), `skills`.
- **External OAuth/API-Key MCPs (11/11):** Status + PKCE client implemented via `std/oauth` (`protocols/mcp/mcp_oauth_client.src`, `5/5` PASS); live Google OAuth2+PKCE awaits `GOOGLE_OAUTH_CLIENT_ID` in Vault.
- **Built-in Skills (18/18):** `context-cleanup`, `design-taste-frontend`, `design-visual-alto-nivel`, `dreaming`, `frontend-design`, `mcp-builder`, `pdf`, `pptx`, `redesign-projetos-existentes`, `reverse-engineer-anything`, `revisao-de-decisoes`, `skill-creator`, `stitch-design-taste`, `ui-brutalista-industrial`, `ui-minimalista`, `ui-premium-veo3`, `webapp-testing`, `xlsx`.
- **CLI Commands (`54/54`):** `--a2a-discover`, `--a2a-submit`, `--agents-catalog`, `--agy-status`, `--ai-chat`, `--ai-stream`, `--ambient-snapshot`, `--audio-transcribe`, `--chat-stream`, `--conpty-exec`, `--decision-add`, `--discover-clis`, `--discover-models`, `--doctor`, `--git-diff`, `--git-revert`, `--git-worktrees`, `--hardware-fit`, `--health`, `--help`, `--init-db`, `--inspect-legacy`, `--kb-ingest`, `--kb-search`, `--kill-switch`, `--ks-persist`, `--mcp-catalog`, `--mcp-oauth-login`, `--mcp-oauth-logout`, `--mcp-oauth-status`, `--mem-graph-json`, `--mesh-dispatch`, `--metrics`, `--migrate-legacy`, `--night-shift`, `--ocr-file`, `--otlp-push`, `--policy-eval`, `--pqc-status`, `--probe-sse`, `--provider-test`, `--race-adopt`, `--race-discard`, `--race-worktree`, `--repo-scan`, `--seed-agents`, `--session-tape`, `--sync-bundle-verify`, `--taint-check`, `--tape-append`, `--vault-audit`, `--version`, `--win32-env`, `--workflow-run`.
- **Companion Routes (`18/18`):** `GET /`, `GET /health`, `GET /.well-known/agent.json`, `GET /api/status`, `GET /api/agents`, `GET /api/mcp`, `GET /api/mcp/servers`, `GET /api/doctor`, `GET /api/kill-switch`, `POST /api/kill-switch`, `POST /api/policy/eval`, `POST /api/taint/check`, `POST /api/tape/append`, `POST /api/decisions`, `GET /api/stream/heartbeat`, `POST /api/sync/bundle`, `POST /api/a2a/tasks`, `GET /metrics`.

---

## 5. LUMECLAW v1.0.0 vs OmegaClaw v7.1.0

| Criterion | LUMECLAW v1.0.0 | OmegaClaw v7.1.0 |
| :--- | :--- | :--- |
| Installer size | **`5,877,962` B (~5.61 MB, SHA-256 `e16706e2...`)** | `~744 MB` |
| Runtime stack | **100% Pure Lume PE64** | Electron + Chromium + Node.js |
| Rendering engine | **Direct2D/DirectWrite native (`uisoft` + `uidraw`)** | Browser DOM |
| SQLite engine | **OS `System32\winsqlite3.dll` (zero bundled DLL)** | Bundled native addon |
| Formal verification | **SMT (`lume prove`) + `10/10` `.lcert` `hash_version: 2` (`6` `verified` + `4` `verified-except`)** | Runtime JS/TS tests |
| Desktop routes | **29 routes (`PARTIAL` vs 32 full OmegaClaw pages — see Known Limitations)** | 32 canonical pages |
| Branded single-file setup | **Inno Setup 6 LZMA2, Apache-2.0 dialog, PT-BR/EN, `lumeclaw.ico`, bundles `LICENSE`+`NOTICE`+`10` `.lcert`** | NSIS Electron installer |

---

## 6. Remaining Open Backlog

- [ ] **Production Ed25519 Release Signing:** Sign `release/LUMECLAW-Setup-1.0.0.exe` and `build/SHA256SUMS` with ODSI dual-key `kid 1494178398f756ce` (external signing key, never committed).
- [ ] **Tri-Machine Live Rollout:** Install and smoke-test `LUMECLAW-Setup-1.0.0.exe` on `Dell-G3` (Per-User), `NOTACER` (`100.74.196.89`, All-Users), and `950NBK` (`100.67.85.21`, Per-User).
- [ ] **Google OAuth2+PKCE live login:** Test with real `GOOGLE_OAUTH_CLIENT_ID` stored in OS Keychain.
- [ ] **Remaining Unhosted Surfaces (currently `ui_disabled(true)`):** continuous 24/7 Ambient DVR daemon, visual Chromium/WebMCP DOM, live microphone / local Whisper, continuous omnichannel bots, Open Design visual canvas, signed OTA blockmap.
- [ ] **Post-Quantum Phase 2–3 (`ADR-009`):** Real-time QEC (`@realtime`), linear `qubit` (`std/quantum`), and local statevector/Clifford simulator (awaiting future Lume releases).
- [ ] **Cross-Platform Desktop Packaging:** macOS AppKit & Linux X11 desktop builds.
