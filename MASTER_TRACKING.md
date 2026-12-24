# LUMECLAW — Master Tracking Document (Planned, Completed & Remaining)

> **Last Updated:** 2026-12-24
> **Release Marker:** `LUMECLAW_V1_0_0_LUME_2026_51_30_PQC_OCR_OAUTH_TOTP_2026_12_24`
> **Honest Parity Spec (Item-by-Item, Page-by-Page):** **[docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md](docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md)** — audit of ALL **32 OmegaClaw `v7.1.0` pages**, **73 IPC namespaces / 740 methods**, and the 6-Wave Plan (Waves A–F).
> **Independent Audit Baseline:** **[docs/11-AUDITORIA-ANTIGRAVITY-GAP-OMEGACLAW.md](docs/11-AUDITORIA-ANTIGRAVITY-GAP-OMEGACLAW.md)** — **NOT edited or staged here**. Upgraded to **Lume `2026.51.30 (2e4a3b63)`** with native **`std/totp`** (constant-time, `pendência 571` resolved), **`std/pq`** (`core/crypto/pqc_hybrid.src`: `ML-KEM-768`, `Ed25519 + ML-DSA-65`, `SLH-DSA`, TLS 1.3 `X25519MLKEM768`, `26/26` NIST KATs), **`std/ocr`** (live WinRT `Windows.Media.Ocr` on-demand screen capture + `--ocr-file`), and **`std/oauth`** (`protocols/mcp/mcp_oauth_client.src`: native OAuth 2.0 + PKCE for the 11 external MCPs), built into `build/` and `release/LUMECLAW-Setup-1.0.0.exe` (**`4,893,595` B**, SHA-256 `9ea754281c92e57d01c379820b6e02b70d9944d77b9eea761b5aeb63af191ac6`). All tests pass with **0 failures** (`cli`: `80/80`, `daemon`: `60/60`, `totp`: `12/12`, `pqc_hybrid`: `12/12`, `mcp_oauth`: `5/5`, `release_gate`: `5/5`, `wave26`: `39/39` + `8/8`, `wave27`: `32/32` + `7/7`, `master`: `44/44` + `10/10`); **`3/10`** binaries carry `hash_version: 2` **`badge: "verified"`** `.lcert` (`archmap`, `installer`, `release`).
> **Project Root (Isolated):** `D:\00 - ODSI - OMEGA DEEPTECH SYSTEMS INC\59 - LUMECLAW` (`main`, `0` remotes, pure LF `\n`)
> **Parity Reference (Read-Only):** OmegaClaw `v7.1.0` (`55 - OMEGACLAW\REFERENCIA\OMEGACLAW-main`)
> **Authoritative Toolchain:** `C:\Lume\bin\lume.exe` — `lume 1.2.0 (edition 2026)`, **`2026.51.30`**, delivery **`2e4a3b63`** (`lume self verify`: `431` files, `manifest_verified: true`, `zero_c_required: true`)
> **Packaging Toolchain:** Inno Setup 6 (`6.7.3`)
> **Related Docs:** [ROADMAP.md](ROADMAP.md) · [ARCHITECTURE.md](ARCHITECTURE.md) · [MEMORY.md](MEMORY.md) · [memory/DECISIONS.md](memory/DECISIONS.md) · [memory/SESSIONS.md](memory/SESSIONS.md)

---

## 1. Executive Status Dashboard

| Metric | Planned | Completed / Verified | Status |
| :--- | :--- | :--- | :--- |
| Pure Lume source modules (`.src`) | 167+ | **182 `.src` on disk** (added `core/crypto/pqc_hybrid.src`, `protocols/mcp/mcp_oauth_client.src`; upgraded `core/auth/totp_rfc6238.src` to `std/totp`; 0 Electron/JS/TS/Node/Python/bundled DLL) | DONE |
| Native PE64 executables (`build/*.exe`) | 10 | **10 / 10** (all rebuilt on Lume `2026.51.30` w/ embedded `assets/lumeclaw.ico`, `BUILD_EXIT=0`) | DONE |
| Single-file commercial installer (`release/`) | 1 | **`LUMECLAW-Setup-1.0.0.exe`** (`4,893,595` B / ~4.67 MB, SHA-256 `9ea754281c92e57d01c379820b6e02b70d9944d77b9eea761b5aeb63af191ac6`, matches `release/SHA256SUMS`; unsigned — prod Ed25519 signing pending) | PARTIAL |
| Desktop GUI pages (`std/uikit` + `std/uidraw`) | 32 (OmegaClaw `v7.1.0`) | **29 routes live** (`--headless-check` `ok:true, pages:29, agents_seeded:107, boot_ms:938` build / `1283` installed, `--p0-self-test` `{"ok":true}`); adds hybrid `Ed25519+ML-DSA-65` Flight seal, on-demand WinRT Screen OCR (`std/ocr`), external MCP OAuth 2.0 PKCE (`std/oauth`), constant-time `std/totp`; honest `ui_disabled(true)` remains on continuous DVR 24/7, visual Chromium/WebMCP DOM, mic/local Whisper, omnichannel bots, Open Design canvas, and signed OTA blockmap | PARTIAL |
| SQLite schema (`System32\winsqlite3.dll`) | v178 (37 + ext tables) | **v178** (`37` base + `19` ext tables incl. `scheduled_task_meta` & `calibration_proposals`, single persistent handle) | DONE |
| Built-in skills (`skills/*/SKILL.md`) | 18 | **18 / 18** (rebranded to `LUMECLAW`, pure LF) | DONE |
| Seed agents catalog | 107 | **107 / 107** (17 groups, async `--seed-agents` in `boot-hydrate`) | DONE |
| MCP servers (catalog / live SQLite+FS) | 29 / 29 | **29 catalog / 18 live SQLite+FS + 11 OAuth/API-key status & PKCE client (`std/oauth`)** (Google 4 OAuth2+PKCE await `GOOGLE_OAUTH_CLIENT_ID` in Vault) | PARTIAL |
| Native CLI commands (`lumeclaw-cli.exe`) | 54 | **54 / 54** (added `--ocr-file`, `--pqc-status`, `--mcp-oauth-status`, `--mcp-oauth-login`, `--mcp-oauth-logout`; upgraded `--ambient-snapshot` to WinRT OCR & `--mesh-dispatch` to `Ed25519+ML-DSA-65`) | DONE |
| Companion HTTP/SSE/A2A routes | 18 | **18 / 18** (port `18130`, Bearer CT, Prometheus) | DONE |
| Verification gates (`master`, `wave27`, `wave26`, `phase3`) | 4 | **3 / 3 active gates PASS EXIT 0** (`wave26` `39/39` + `8/8`, `wave27` `32/32` + `7/7`, `master` `44/44` + `10/10`, `cli` `80/80`, `daemon` `60/60`, **0 stdlib failures** on `2026.51.30`) | DONE |
| Binary formal certificate (`lume verify-binary`) | 10 | **3 / 10 `badge: "verified"` (`hash_version: 2`)** (`lumeclaw-archmap.exe` `34c57ea4...`, `lumeclaw-installer.exe` `93a31495...`, **`lumeclaw-release.exe` `56570f03...`**); CLI/Desktop `build --cert` ends `0`, blocked in `verify-binary` solely by 10 `runtime_checked` obligations in `std/deflate` | PARTIAL (Lume `std/deflate`) |
| Production Ed25519 release signing (`kid 1494178398f756ce`) | 1 | Pending signing run on release host | PENDING |
| Tri-machine live deployment (`Dell-G3`, `NOTACER`, `950NBK`) | 3 | Silent install/uninstall E2E verified locally on `Dell-G3` | PENDING (rollout) |
| Post-Quantum & Quantum (`ADR-009`, Ledger `426`–`436`) | 3 phases | **Phase 1 SHIPPED (`std/pq` `ML-KEM-768`, `Ed25519+ML-DSA-65`, `SLH-DSA`, TLS 1.3 `X25519MLKEM768`, `26/26` NIST KATs)**; linear `qubit` & real-time QEC pending | PARTIAL (Phase 1 DONE) |

### Release `1.0.0` Artifact Summary (Rebuilt 2026-12-24 on Lume `2026.51.30`)

- **Single-File Installer:** `release/LUMECLAW-Setup-1.0.0.exe`
  - Size: **`4,893,595` bytes (~4.67 MB)**
  - SHA-256: `9ea754281c92e57d01c379820b6e02b70d9944d77b9eea761b5aeb63af191ac6` (verified match in `release/SHA256SUMS` and `BUILD_HASH_ALL_MATCH=True`, `SUMS_CRLF=0`, `RELEASE_HASH_MATCH=True`, `RELEASE_SUMS_CRLF=0`)
  - Languages: **Brazilian Portuguese (`pt-BR`)** + **English**
  - Contents: All **10** icon-embedded PE64 binaries (`3` `hash_version: 2` `.lcert`: `archmap`, `installer`, `release`), `assets/lumeclaw.ico`, `build/SHA256SUMS` (11 entries, pure LF), `README.md`, and all **18** nested `skills/*/SKILL.md` skills + uninstaller
  - Silent Install/Uninstall E2E: **PASS** (`ISO_INSTALL_EXIT=0`, `ISO_EXES=10`, `ISO_SKILLS=18`, `ISO_CLI_VERSION command_count:54`, `--pqc-status kat_pass:26,kat_fail:0,kem768_ok:true,hybrid_sign_ok:true`, `--ambient-snapshot mode:winrt-ocr,1920x1080,ocr_ok:true`, `--mcp-oauth-status total:11`, `--discover-models claude-cli count:14`, `ISO_DAEMON_SELFTEST ok:true`, `ISO_P0_EXIT=0 {"ok":true}`, `ISO_HL_EXIT=0 ok:true, pages:29, agents_seeded:107, boot_ms:1283`, SHA-256 match on 6 binaries, `ISO_UNINSTALL_EXIT=0`, `LEFTOVER_COMPANION=0`, `DIR_STILL_EXISTS=False`)
- **Ready-to-Run Launcher:** `C:\Users\ricar\.omega\install-lumeclaw.ps1` (`ParseErrors=0`, `NonAscii=0`)
- **Official Brand Assets (`assets/`):** `lumeclaw.ico` (`67,864` B, 16–256 px), `lumeclaw-256.png` (`24,779` B), `lumeclaw.manifest.xml` (`PerMonitorV2`), `wizard-sidebar.bmp`, `wizard-small.bmp`

### First-Class `claude-cli` + `agy`, `cf57c81` Audit Items 1–9 & Honest Remaining Scope (2026-12-22)

- **First-Class `claude-cli` + `agy` & Live Model Discovery (`--discover-models all`):**
  - **`54` live models across `5` CLIs** (`agy`: **`23`** via `agy-cli` led by `gemini-4-neon-high`; `claude-cli`: **`14`** via zero-token `control_request` `subtype: "initialize"` over `os_run_input_capture_timeout` — `claude-opus-5-6`, `claude-fable-5-2`, `claude-sonnet-5-6`, `claude-haiku-5-5`, `claude-opus-5-5`, `claude-sonnet-5-5`, `claude-fable-5-1`, `claude-haiku-4-5-20251001`, `claude-sonnet-5`, `claude-opus-5`, `claude-fable-5`, `claude-opus-4-8`, `claude-opus-4-7`, `claude-opus-4-6`; `codex`: `9` via `codex-models-cache` led by `gpt-6.3-astra`; `grok-cli`: `4` via `grok-cli` led by `grok-4.7`; `kimi-cli`: `4` via `kimi-config-toml` led by `kimi-code/kimi-for-coding`; `ollama` / `lmstudio`: offline locally; HTTP providers: keys absent in Vault).
  - Shared 17-provider selector (`lc_dth_provider_options()` incl. `agy` and `claude-cli`) + `max` effort across Chat, Settings, Arena, Scheduler, Usage/Codeburn, and SubAgents. Zero inference prompts sent to `claude.exe` during verification.
- **`cf57c81` Audit Items 1–9 Closed (distinct from `docs/11` Section 8, which audited `fd70bbe`):**
  1. `chat-rewind` (`lc_pdb_rewind_session`) fixed to preserve MOST RECENT messages (`ORDER BY rowid DESC`); `chat-checkpoint` reads real `.git/HEAD` SHA (not literal `'HEAD'`).
  2. Async model-assisted compaction (`mem_job` tag `"compact:<sid>"` updating `chat_summary:<sid>`) with immediate deterministic fallback.
  3. Night Shift expanded to 7 trust markers (`trust_reasons`), failed `flight_runs` + `audit_log` warnings, Vault hygiene summary, markdown digest, and daemon scheduler (`night_shift_enabled`/`night_shift_interval_min`, UI toggle/interval).
  4. Parallel 2–4 candidate `--race-worktree` via `std/pty` + diff-based scoring (`score`, `diff_files`, `diff_lines`) + merge winner (retaining dirty-tree refusal).
  5. War Room true parallel topological waves (`lc_dgb_kahn_waves`, `wr_active_jobs`), replacing 1-node-per-tick execution.
  6. Distinct phases for `architecture-review` (1..11), `development-v2` (1..17, `requires_design_lock = 1` on 7..17), and `bug` (1..9), plus real phase artifact file writes to `<repo>\.lumeclaw\pipelines\<kind>\<id>\<artifact>`.
  7. `kb-search` composite `PRIMARY KEY (chunk_id, provider)` in `knowledge_chunk_vectors`, up to `512` dims, `500`-chunk corpus, and async `--kb-search` on scope switch.
  8. ArchMap comment stripping, multi-line JS/TS `from`, `require()`, Go `import (...)`, Rust `mod`, PHP, Ruby import parsing; raised caps (`80` items / `120` edges).
  9. Mesh dispatch receipt sealed with per-device Ed25519 key generated via kernel CSPRNG `lct_os_random(32)` stored in OS Keychain (`MESH_DEVICE_ED25519_SEED_HEX`) + returns `device_pubkey_hex`.
- **Honest Item 10 Open Scope (vs Electron OmegaClaw `v7.1.0`):** Unhosted controls explicitly disabled via `ui_disabled(true)` with reasons: visual Chromium / WebMCP DOM, live microphone / local Whisper, Telegram/Discord/Slack/WhatsApp bots, continuous Ambient DVR / WinRT OCR, Open Design visual canvas, and signed fleet OTA blockmap. OS `winsqlite3.dll` has no C `sqlite-vec` extension; pure-Lume ArchMap parser has no C `tree-sitter`; Kanban trigger targets `main`; omnichannel SQLite table has no live gateway bus.
- **Lume Toolchain Items:** `pendência 564` (Windows MSYS `/c/...` path fix planned after `2026.51.27`; `lc_ajob_win_path`/`lc_aie_win_path` active); `[C0009]` `std/hash` `hmac_sha1` non-CT (`pendência 571`, CT HMAC planned after `2026.51.27`); `6` unrelated stdlib test failures (`std/capture`, `std/confine`, `test_stack_limit`).
- **Remaining Honest Product Scope Notes:** `8/10` binaries lack `verified` `.lcert` due to `[K0014]` in Lume stdlib (`lcrypto_tls.src`/`ote`/`vex` & `uibase.src`), and `Limpar` wraps to a second Chat toolbar row at 1360px width.

### Known Limitations & Open Pendencies (NOT Completed)

> **Honesty Mandate (2026-12-22):** Never mark any item below as `DONE` or complete until it is implemented, live-verified, and free of the listed caveat.

| # | Area | Status | Exact Limitation / Pending Work |
| :--- | :--- | :--- | :--- |
| 1 | **`kimi-cli` (`2.4.1`)** | `NOT VERIFIED` | Prompt moved off `-p` argv to `kimi acp` stdin JSON-RPC session (`3a4fa22`), **but local OAuth grant on `Dell-G3` returned invalid (`The provided authorization grant is invalid`)**, so live execution was NOT verified. |
| 2 | **`ollama` local** | `NOT VERIFIED` | Local server (`127.0.0.1:11434`) was offline during verification; not live-tested in this build. |
| 3 | **Omnichannel (`Telegram`, `Discord`, `Slack`, `WhatsApp`)** | `DISABLED (Unhosted)` | Disabled via `ui_disabled(true)` in UI with explicit reason; Settings flags + Keychain slots only — NO live continuous polling/webhook daemon yet. |
| 4 | **Voice STT / Mic (`--audio-transcribe`)** | `PARTIAL / DISABLED` | Live microphone & local Whisper button disabled (`ui_disabled(true)`); file-based `--audio-transcribe` requires an OpenAI or Groq API key in OS Keychain. |
| 5 | **Browser Visual / WebMCP DOM** | `PARTIAL / DISABLED` | Visual/WebMCP DOM actions disabled (`ui_disabled(true)`); NO embedded Chromium/WebView2 runtime. SSRF-guarded HTTP fetch + declarative `ui://` projection remain available. |
| 6 | **Ambient DVR** | `DISABLED (Unhosted)` | Continuous Ambient DVR disabled (`ui_disabled(true)`); on-demand PowerShell foreground window title snapshot only, NO continuous capture daemon or WinRT OCR. |
| 7 | **Desktop UI vs OmegaClaw `v7.1.0`** | `PARTIAL` | `29` routes vs OmegaClaw's `32` pages; `Limpar` wraps to a 2nd Chat toolbar row at `1360px`; deeper Electron/WebView2 workflows remain lighter/partial. |
| 8 | **Binary Formal Certificates (`lume verify-binary`)** | `BLOCKED (Lume)` | Only **`2/10`** (`lumeclaw-archmap.exe`, `lumeclaw-installer.exe`) have `badge: "verified"`; the other **`8/10`** lack `.lcert` due to Lume `[K0014]` in `lcrypto_tls.src`/`ote`/`vex` and `uibase.src`. |
| 9 | **TOTP (`core/auth/totp_rfc6238.src`)** | `PARTIAL (Caveat)` | `std/hash` `hmac_sha1` and Base32 decode are **NOT constant-time** in the key — confirmed by Lume dev (**`pendência 571`**, CT HMAC planned after `2026.51.27`). Renaming `key_raw`/`key_b32` suppresses `[C0009]` but NOT the timing risk; only final 6-digit OTP comparison uses constant-time `lc_crypto_ct_eq` (constant-time alternative today: `std/lcrypto_tls` `lcs_*`, e.g., SHA-256 TOTP). |
| 10 | **External MCP Servers (`11/29`)** | `NOT DONE` | `18/29` local SQLite/FS MCP servers are live; `11/29` external OAuth/third-party MCP adapters are NOT live-wired. |
| 11 | **Lume Toolchain Open Items** | `BLOCKED (Lume)` | `pendência 564` (Windows MSYS `/c/...` paths — fix planned after `2026.51.27`), **`pendência 571`** (constant-time `std/hash` HMAC planned after `2026.51.27`), `7` unrelated stdlib test failures (`test_capture_gdi`, `test_capture_open_and_frames`, `test_calls_and_sessions_run_confined_node`, `test_every_language_runs_confined`, `test_run_flags_reach_the_compiler`, `test_isolated_c_when_installed`, `test_isolated_cpp_when_installed`, plus expected subprocess `test_stack_limit` in `lumeclaw_cli.src`), and post-`2026.51.26` roadmap items `426`–`436` / `442`–`444` (`std/pqc`, hybrid TLS 1.3, linear `qubit`, etc.). |
| 12 | **Production Ed25519 Signing** | `PENDING` | Release installer (`release/LUMECLAW-Setup-1.0.0.exe`) is NOT signed with production Ed25519 release key (`kid 1494178398f756ce`) yet. |
| 13 | **Tri-Machine Fleet Rollout** | `PENDING` | Tested locally on `Dell-G3` only; rollout to `NOTACER` (`100.74.196.89`) and `950NBK` (`100.67.85.21`) has NOT been executed yet. |
| 14 | **Fleet Manifest CLI (`lumeclaw-release.exe`)** | `REMEDIATED (Rollout Pending)` | `--manifest-all` now defaults to `"."` and returns `complete: true, found: 10, expected: 10, certs_present: 2` (formatted cleanly in Portuguese). Tri-machine fleet rollout remains pending (#13). |
| 15 | **`uisoft` Password Bullet Glyph** | `MINOR CAVEAT` | Password/secret fields are masked (`ui_input_with(..., password: 1)` + eye toggle), but in software renderer `uisoft`, `std/uitext`'s `•` bullet renders as `□` rectangles. |
| 16 | **Chat Attachments (`Anexar`)** | `REMEDIATED (Caveat)` | Now reads, redacts, and inlines up to `8,192 B` per attached file (blocking sensitive/missing paths). Binary/image uploads are still not supported. |
| 17 | **Chat FIFO Queue Lane Tracking** | `REMEDIATED` | `chat_queue` now preserves `{lane, text}` and restores `chat_conv_id:<lane>` on dequeue. |
| 18 | **8 ConPTY Tabs (`T1..T8`)** | `REMEDIATED (Partial)` | Added `"Abrir Shell"` (`term-open-shell`) alongside one-shot `"Rodar"`. Live stdin forwards to active child sessions. |
| 19 | **Worktree Race (`--race-worktree`)** | `REMEDIATED (Partial)` | Now runs **2 detached temporary worktrees** (`cand1`, `cand2`) sequentially and picks `winner` (live-verified `ok:true, winner:cand2, 908ms/773ms`). Blocks `%` and `^`; Windows uses PowerShell `Set-Location -LiteralPath` for paths containing spaces. |
| 20 | **Darwin-Gödel & Calibration** | `REMEDIATED (Partial)` | `cal-approve` now applies `compact_max_msgs` to SQLite `settings` & live state; promoted Darwin-Gödel rules are injected as a prompt prefix in `lc_desk_send_chat`. Full code-patch mutation remains manual. |
| 21 | **Async UI Handlers (`kb`, `graph`, `seed`, `heal`)** | `REMEDIATED` | `kb-ingest-file` (`--kb-ingest`), `graph-rebuild` / `DeskNav("graph")` (`--mem-graph-json`), `ag-sync-seeds` (`--seed-agents`), and `auto-heal` now execute asynchronously via CLI workers off the UI thread. |
| 22 | **Workflow Run (`wf-run`)** | `REMEDIATED (Partial)` | `wf-run` now inserts `state = 'running'`, executes an async `wf_job` worker, and updates to `'completed'` or `'failed'` on finish. Full multi-step recipe interpreter is still pending. |
| 23 | **Spend / Cost Calculation (`cost_micro`)** | `REMEDIATED (Estimate)` | `lc_dth_estimate_cost_micro` now records estimated micro-USD for paid providers (`0` for local `ollama`/`lmstudio`), and `lc_desk_send_chat` enforces Budget Guard + Adversarial Guard. Exact invoice-level pricing per model alias is still simplified. |
| 24 | **Raw JSON in Desktop UI Pages** | `REMEDIATED` | Removed all raw JSON placeholders (`{"ready":true,"hint":...}`, `{"status":...}`) and formatted sync/async tool outputs (`clis`, `vault`, `provider-test`, `repo-scan`, `mesh`, `a2a`, `race`, `fleet`, `kb-ingest`, `sync-e2ee`, `mcp`, `policy`, `taint`, `ssrf`, `a2ui`) into readable Portuguese text. Only the intentional `W3C DTCG JSON` preview on `LumeDesign` remains `"json"`. |

---

## 2. Complete Phase & Wave Execution Tracker

| Phase / Wave | Scope | Result | Verification |
| :--- | :--- | :--- | :--- |
| **Phase 0** | Toolchain check, `lume.toml`, `.gitattributes`, `core/lumeclaw_boot.src` | DONE | `lume verify` `1/1`, console + GUI smoke |
| **Phase 1** | Core crypto, security, auth, licensing, SQLite `v178`, read-only importer (`13` modules) | DONE (`d541302`) | `lume verify` `15/15`, `phase1_gate` ok |
| **Phase 2** | Typed IPC bus (36 domains) & multi-runtime providers (`10` modules) | DONE (`422e4e1`) | `lume verify` `11/11`, `phase2_gate` ok |
| **Phase 3** | Desktop models, GUI components, ConPTY/Win32 bridge, **26-page OmegaClaw Desktop** | DONE (this wave) | `phase3_desktop_model_gate` ready, 6+2 PNG screenshots audited, `--headless-check` ok |
| **Phase 4** | MCP host/client, `turn_binding`, PKCE, A2UI, catalog (`29`), **18 live SQLite/FS servers** | CORE DONE (`6098295`, `f244cfc`) | `lume verify` `10/10` + live JSON-RPC `tools/list` & `tools/call` |
| **Phase 5** | Memory (L0/L1/L2, Dreaming, Obsidian LF), Local RAG, Embeddings/Reranker, Code-Intel | CORE DONE (`ec91f22`, `1b932ba`) | `lume verify` `13/13`, scoped RAG `w1: 8 / w2: 0` |
| **Phase 6** | 6 Pipelines, Design Lock, Dynamic Workflows (`std/embed` VM), Swarm, Kanban | DONE (`b578a5c`, `9fbf2d3`) | `lume verify` `11/11`, `embed_sandbox_vm` `6/6` SMT proven |
| **Phase 7** | Router, Budget Guard, Arena, E2EE Sync (`live_sync_engine`), Companion 18 routes, A2A, WASAPI Audio, WebSocket | DONE (`cc6d493`, `6afd37a`) | `lume verify` `12/12`, live loopback TCP `18130`–`18135` |
| **Phase 8** | Cognitive OS v7 (Eval Lab, War-Room DAG, Darwin-Gödel, Worktree Race, Auto-Calibration), Installer & Release Gate | CORE DONE (`a66e12e`) | `lumeclaw-installer.exe` + `LUMECLAW-Setup-1.0.0.exe` E2E PASS |
| **Backend Wave** | SQLite repos, FTS PT-BR, legacy migrator, live drivers, `lumeclaw-cli.exe` (`14` files) | DONE (`1b932ba`) | `lume verify` `14/14` |
| **Sovereign Edge** | GGUF inspector, `hardware_fit` (`std/sysinfo`), RLVR collector, DLPack fine-tune spec | DONE (`4918462`) | `lume verify` `4/4`, live Dell-G3 probe |
| **Frontier Wave** | Taint IPI guard, Datalog policy engine, context compiler, session tape, OTel GenAI, LSP bridge, patch certifier, `.lumeskill` importer, ACP | DONE (`35532ab`) | `lume verify` `10/10`, `100/100` `.src` |
| **OmegaClaw `v7.1.0` Parity** | 16 missing backend engines + 18 built-in skills + 107 seed agents | DONE (`f2f38c2`) | `lume verify` `17/17`, `117/117` `.src` |
| **ODSI Suite 2-in-1** | `omega` CLI runtime, `omg1` license, 7 personal MCP guards, MCP `2026-07-28`, Kill Switch, Heartbeat, Ticket/PR bridge, Doctor | DONE (`eb33db5`) | `lume verify` `9/9`, `126/126` `.src` |
| **Hardening & Wave 26** | `std/observe` Prometheus, `lume tv`/`lume stack` CT kernels, 12-view GUI, ConPTY, Win32 bridge, SSE streaming, Audio, WebSocket | DONE (`baf41be`–`b568d60`) | `phase_wave26_gate` `8/8 ok`, `156/156` `.src` |
| **Wave 27 / Release `1.0.0`** | 18 live MCP, `std/embed` VM, recursive repo scanner, official app/window icon, live Sync/A2A, 18 routes, 26 CLI cmds, 10 binaries, Setup `1.0.0` | DONE (`f244cfc`–`5b8d44e`) | `phase_wave27_gate` `7/7 ok`, `167/167` `.src` |
| **Deep Audit 26-Page Fix** | Accented PT-BR, split draft/result states, SQLite CRUD helpers, Setup E2E | UI SHELLS ONLY (`f0b1abf`) | User caught real gap: UI freezes (sync CLI/DB/HTTP on main thread) + mock handlers; see forensic audit below |
| **Forensic Page-by-Page Audit** | 6 parallel read-only audits of ALL **32 OmegaClaw `v7.1.0` pages** + **73 IPC namespaces / 740 methods** + live LUMECLAW boot/SQLite/click root-cause diagnosis | DONE (current commit) | [docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md](docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md) + 6-Wave Anti-Mock Plan (A–F) |

---

## 3. Complete 29-Route Desktop Matrix — Honest Current State (HEAD `55e5e10`)

> **Updated 2026-12-22:** Replaces the obsolete pre-remediation 26-page table (dead files `views_intel.src` and `views_tools_sys.src` were deleted). Ratings reflect what the compiled `build/lumeclaw-desktop.exe` (`6,620,672` B) actually executes today vs OmegaClaw `v7.1.0`.

### Group 1 — Operação (7 routes, `desktop/gui/views_ops.src` + `desktop/gui/views_work.src`)

| # | Route ID | Label (PT-BR) | Module | Actual Current Behavior | Honest Rating |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | `hoje` | Hoje (Mission Control) | `views_ops.src` | Workspace input, Night Shift async scan, Autopilot bar, KPIs, Audio probe. Missing full planner/triggers/live voice. | **`PARTIAL`** |
| 2 | `chat` | Chat | `views_ops.src` | 4 lanes, real `--ai-stream` (`agy`, `codex`, `grok-cli`, HTTP/SSE/Ollama), Stop, `conversation_id` per lane, FIFO queue (**loses original lane**), attachments (**path only**), Voice STT (**external API only**), 8 ConPTY tabs (**one-shot per run**, live stdin while running). | **`PARTIAL`** |
| 3 | `meetings` | Reuniões | `views_cog_fed.src` | Saves/lists notes in SQLite `meeting_notes` and publishes to `meetings/*.md` + Kanban + Memory. No mic capture, Whisper, or AI extraction. | **`PARTIAL`** |
| 4 | `pipeline` | Pipeline | `views_work.src` | Saves `harness_projects`, rounds, and messages in SQLite. No autonomous multi-agent coder/evaluator runner. | **`PARTIAL`** |
| 5 | `dynamic-workflow` | Workflows | `views_work.src` | Saves workflow defs & YAML/JSON recipes. **`wf-run` inserts `'completed'` directly without executing steps.** | **`MOCK` (`wf-run`) / `PARTIAL`** |
| 6 | `kanban` | Kanban | `views_work.src` | Multi-board CRUD, archived toggle, `CardModal` (fields, attachments, history, deliver), drag/move persisted in SQLite. | **`PARTIAL`** |
| 7 | `tasks` | Tasks | `views_work.src` | SQLite `tasks` CRUD, status filters, toggle done/pending, delete. | **`PARTIAL`** |

### Group 2 — Inteligência (12 routes, `desktop/gui/views_work.src`, `views_exec_tools.src`, `views_knowledge_mem.src`, `views_cog_fed.src`)

| # | Route ID | Label (PT-BR) | Module | Actual Current Behavior | Honest Rating |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 8 | `arena` | Arena 2x-4x | `views_exec_tools.src` | Runs 3 parallel async `--ai-stream` jobs, abort, vote saved in SQLite, copy winner to Chat. | **`PARTIAL`** |
| 9 | `war-room` | War-Room Canvas | `views_cog_fed.src` | Real JSON node/edge serialize & load, Kahn topo sort (cycle fail-closed), per-node execution (`rag`, `gate`, async AI worker, **`output` continues queue**). | **`PARTIAL`** |
| 10 | `cognitive-os` | Cognitive OS v7 | `views_cog_fed.src` | Night Shift scan (`NIGHT_SHIFT.md`), Worktree Race (**1 worktree + `cmd /c`**), Darwin-Gödel (**status transition only**), Ambient DVR (**on-demand PS titles**), Tailscale `status --json`, Calibration (**status transition only**) + fleet manifest check. | **`PARTIAL`** |
| 11 | `a2a` | Federação A2A | `views_cog_fed.src` | Starts/stops `lumeclaw-companion.exe`, async `--a2a-discover` & `--a2a-submit` (SSRF-guarded), SQLite history. | **`PARTIAL`** |
| 12 | `agents` | SubAgentes | `views_work.src` | Browse/filter/search/create/edit/toggle/delete across 107 seed agents persisted in SQLite (seeded async via `--seed-agents`). | **`PARTIAL`** |
| 13 | `skills` | Skills | `views_work.src` | Disk CRUD (`SKILL.md`) for 18 built-in + custom skills, path-guarded & permission-checked. | **`PARTIAL`** |
| 14 | `knowledge` | Conhecimento | `views_knowledge_mem.src` | Scoped SQLite chunks + `LIKE` search + file ingestion (**runs synchronously on UI thread**). No vector/RRF/HyDE pipeline yet. | **`PARTIAL`** |
| 15 | `memory` | Cérebro | `views_knowledge_mem.src` | Disk tabs (`SOUL.md`, `USER.md`, `RULES.md`, `MEMORY.md`) + SQLite L0/L1/L2 search/save + Obsidian push/pull. | **`PARTIAL`** |
| 16 | `graph` | Memory Graph | `views_knowledge_mem.src` | Builds graph from SQLite memories (**runs synchronously on click / `DeskNav("graph")`**). | **`PARTIAL`** |
| 17 | `repositories` | Repositórios | `views_knowledge_mem.src` | Async `--repo-scan`, dynamic ArchMap canvas, async `--git-diff`, path-guarded 2-click async `--git-revert`. | **`PARTIAL`** |
| 18 | `flight-recorder` | Flight Recorder | `views_exec_tools.src` | Real `flight_spans` timing, Keychain Ed25519 seal/verify over canonical span bytes, OTLP JSON export + async `--otlp-push`. | **`PARTIAL`** |
| 19 | `eval-lab` | Eval Lab | `views_exec_tools.src` | Standalone Policy/Taint testers, refuses empty `{}`, runs JSON `cases` suites (builtin 5-case security suite). | **`PARTIAL`** |

### Group 3 — Ferramentas (5 routes, `desktop/gui/views_exec_tools.src`, `views_work.src`, `views_cog_fed.src`)

| # | Route ID | Label (PT-BR) | Module | Actual Current Behavior | Honest Rating |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 20 | `mcp` | MCP Servers | `views_exec_tools.src` | Live JSON-RPC `tools/list` & `tools/call` on **18/29** SQLite/FS servers + custom MCP row CRUD. **11/29 external OAuth MCPs not live-wired.** | **`PARTIAL`** |
| 21 | `browser` | Browser & Apps | `views_cog_fed.src` | SSRF guard + HTTP GET tag-strip + declarative `ui://` projection. **No Chromium/WebView2.** | **`PARTIAL`** |
| 22 | `design` | LumeDesign | `views_cog_fed.src` | 5 static color swatches + CSS/W3C DTCG JSON text exports + lock toggle. | **`MOCK`/`STATIC`** |
| 23 | `usage` | Codeburn | `views_exec_tools.src` | Real `tokens_in`/`tokens_out` ledger breakdown by provider/period + daily cap setting. **USD cost (`cost_micro`) stays `0` (no pricing table wired).** | **`PARTIAL`** |
| 24 | `scheduler` | Agendador | `views_work.src` | Cron validation/CRUD, `scheduled_task_meta` prompts, `Iniciar`/`Parar` continuous daemon (`--loop ... 0`) & `Rodar 1 Tick`, 60s idempotency. | **`PARTIAL`** |

### Group 4 — Sistema (5 routes, `desktop/gui/views_vault_perms.src`, `views_cog_fed.src`, `views_auth_shell.src`)

| # | Route ID | Label (PT-BR) | Module | Actual Current Behavior | Honest Rating |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 25 | `vault` | Vault | `views_vault_perms.src` | **Real OS Keychain (`std/keychain`)** for 14 built-in + custom keys, masked input + eye toggle, async `--vault-audit` & `--provider-test`, Argon2id password change. | **`PARTIAL`** |
| 26 | `permissions` | Permissões | `views_vault_perms.src` | Global bypass toggle + 12 persistent tool switches enforced with dynamic Datalog `lc_pol_evaluate` + sensitive-target/dangerous-cmd checks. | **`PARTIAL`** |
| 27 | `logs` | Logs | `views_cog_fed.src` | SQLite `audit_log` search/filter, Prometheus snapshot, CSV/JSON/diagnostics exports. | **`PARTIAL`** |
| 28 | `settings` | Configurações | `views_vault_perms.src` | 6 tabs: Orquestrador (16 providers + params), Canais & Companion (**flags only** for TG/DC/SL/WA), Segurança & TOTP (**RFC 6238; `std/hash` non-CT `pendência 571`**), Sync E2EE, Frota & Licença, Diagnóstico & **Auto-Heal (sync on click)**. | **`PARTIAL`** |
| 29 | `help` | Ajuda (F1) | `views_cog_fed.src` | 3 tabs (Manual, Atalhos & Comandos, Solução de Problemas) + quick nav buttons. | **`PARTIAL`** |

> **Auth Gate (`views_auth_shell.src`, overlay when locked):** Argon2id setup/login with persistent lockout, optional TOTP verification when `totp_enabled=1`, masked password inputs + eye toggle (`uisoft` renders `•` as `□`).

---

## 4. Ten Native PE64 Binaries (`build/SHA256SUMS`, 11 entries incl. `lumeclaw.ico`)

All 10 executables are compiled with `--icon assets/lumeclaw.ico` (`67,864` B, 16–256 px), `NONZERO_ERR_COUNT=0`, and zero external runtime dependencies.

| # | Binary | Bytes | SHA-256 (prefix) | Purpose & Verification |
| :--- | :--- | ---: | :--- | :--- |
| 1 | `lumeclaw-desktop.exe` | 6,991,872 | `20f31b11...` | Win32 GUI (`PE_SUBSYSTEM=2`), 29 routes, dynamic model pickers (`--discover-models`), real compaction, Night Shift/Race adopt, 6 pipelines, step workflows, War Room gate/`skipped`, honest `ui_disabled(true)` on unhosted surfaces, `--p0-self-test` OK, `--headless-check` `boot_ms:945` |
| 2 | `lumeclaw-companion.exe` | 2,696,192 | `548861bc...` | HTTP/SSE/A2A/Sync server (`18` routes, port `18130`, Bearer CT) |
| 3 | `lumeclaw-cli.exe` | 2,932,736 | `44e2f6f8...` | Sovereign CLI (**49 commands**, `--discover-models`, `--night-shift`, `--race-adopt`/`--race-discard`, `--workflow-run`, `--kb-search`, `--mesh-dispatch`, `kimi acp`, ArchMap 15-lang edges) |
| 4 | `lumeclaw-mcp.exe` | 1,007,616 | `caed861b...` | Framed/raw JSON-RPC 2.0 MCP host (**18/29 live SQLite/FS servers**) |
| 5 | `lumeclaw-daemon.exe` | 2,487,296 | `b6d5694d...` | Due-cron `--tick` (`last_run_at` stamped on failure too), `event_triggers`, step workflow drainer, planned `autopilot_goal`, continuous `--loop` (`max_ticks=0`) |
| 6 | `lumeclaw-rag.exe` | 845,824 | `671c68e6...` | Scope-isolated local RAG ingest/search |
| 7 | `lumeclaw-orchestrator.exe` | 760,832 | `55dd76be...` | 6 pipelines, Kanban, Swarm receipts, Worktree Race |
| 8 | `lumeclaw-release.exe` | 696,320 | `6beb93e6...` | `--manifest-all [dir]` (`found: 10/10, certs_present: 2, complete: true`) + fleet checker |
| 9 | `lumeclaw-installer.exe` | 686,080 | `65a6771f...` | Pure-Lume headless installer/uninstaller, **`badge: "verified"` (`kernel_verified: true, source_bound: true`)** |
| 10 | `lumeclaw-archmap.exe` | 314,368 | `f08a2a81...` | `--scan-file` + `--scan-dir` (15-lang import edges), **`badge: "verified"` (`kernel_verified: true, source_bound: true`)** |

---

## 5. MCP Servers (29 Catalog / 18 Live), 18 Skills, 49 CLI Cmds & 18 Companion Routes

- **Core MCP Live (10/10):** `lumeclaw-kanban`, `lumeclaw-agents`, `lumeclaw-skills`, `lumeclaw-pipeline-control`, `lumeclaw-swarm`, `lumeclaw-dynamic-workflows`, `lumeclaw-preview`, `lumeclaw-telegram`, `lumeclaw-toolscript`, `lumeclaw-user-question`.
- **Memory MCP Live (8/8):** `memory-search`, `knowledge-base`, `graph-search`, `repo-graph`, `local-agents`, `local-llm`, `jev-files` (path-guarded), `skills`.
- **External Integration Catalog (11/11 cataloged, NOT live-wired):** OAuth/API-key integrations defined in `protocols/mcp/catalog.src`.
- **Built-in Skills (18/18):** `context-cleanup`, `design-taste-frontend`, `design-visual-alto-nivel`, `dreaming`, `frontend-design`, `mcp-builder`, `pdf`, `pptx`, `redesign-projetos-existentes`, `reverse-engineer-anything`, `revisao-de-decisoes`, `skill-creator`, `stitch-design-taste`, `ui-brutalista-industrial`, `ui-minimalista`, `ui-premium-veo3`, `webapp-testing`, `xlsx`.
- **CLI Commands (49/49):** `--a2a-discover`, `--a2a-submit`, `--agents-catalog`, `--agy-status`, `--ai-chat`, `--ai-stream`, `--ambient-snapshot`, `--audio-transcribe`, `--chat-stream`, `--conpty-exec`, `--decision-add`, `--discover-clis`, `--discover-models`, `--doctor`, `--git-diff`, `--git-revert`, `--git-worktrees`, `--hardware-fit`, `--health`, `--help`, `--init-db`, `--inspect-legacy`, `--kb-ingest`, `--kb-search`, `--kill-switch`, `--ks-persist`, `--mcp-catalog`, `--mem-graph-json`, `--mesh-dispatch`, `--metrics`, `--migrate-legacy`, `--night-shift`, `--otlp-push`, `--policy-eval`, `--probe-sse`, `--provider-test`, `--race-adopt`, `--race-discard`, `--race-worktree`, `--repo-scan`, `--seed-agents`, `--session-tape`, `--sync-bundle-verify`, `--taint-check`, `--tape-append`, `--vault-audit`, `--version`, `--win32-env`, `--workflow-run`.
- **Companion Routes (18/18):** `GET /`, `GET /health`, `GET /.well-known/agent.json`, `GET /api/status`, `GET /api/agents`, `GET /api/mcp`, `GET /api/mcp/servers`, `GET /api/doctor`, `GET /api/kill-switch`, `POST /api/kill-switch`, `POST /api/policy/eval`, `POST /api/taint/check`, `POST /api/tape/append`, `POST /api/decisions`, `GET /api/stream/heartbeat`, `POST /api/sync/bundle`, `POST /api/a2a/tasks`, `GET /metrics`.

---

## 6. LUMECLAW v1.0.0 vs OmegaClaw v7.1.0

| Criterion | LUMECLAW v1.0.0 | OmegaClaw v7.1.0 |
| :--- | :--- | :--- |
| Installer size | **`4,531,399` B (~4.32 MB, SHA-256 `f9bfa884...`)** | `~744 MB` |
| Runtime stack | **100% Pure Lume PE64** | Electron + Chromium + Node.js |
| Rendering engine | **Direct2D/DirectWrite native (`uisoft` + `uidraw`)** | Browser DOM |
| SQLite engine | **OS `System32\winsqlite3.dll` (zero bundled DLL)** | Bundled native addon |
| Formal verification | **SMT (`lume prove`) + `verify-binary` (`2/10` verified: `archmap`, `installer`)** | Runtime JS/TS tests |
| Desktop routes | **29 routes (`PARTIAL` vs 32 full OmegaClaw pages — see Known Limitations #1–#23)** | 32 canonical pages |
| Branded single-file setup | **Inno Setup 6 LZMA2, PT-BR/EN, `lumeclaw.ico`, `release/SHA256SUMS` matched** | NSIS Electron installer |

---

## 7. Complete Remaining Backlog

### Bucket A — Critical Anti-Mock Desktop Waves (Immediate Priority, Zero Compiler Blocker)

See full specification in **[docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md](docs/10-OMEGACLAW-PAGE-BY-PAGE-FORENSIC-SPEC.md#part-6--anti-mock-remediation-plan-6-concrete-waves-to-reach-real-zero-mock-lumeclaw)**:

- [ ] **Wave A — Zero-Freeze Responsive Shell:** Single persistent SQLite handle (eliminate 32+ open/DDL/close cycles per boot & click), async CLI discovery (remove `3,995 ms` boot freeze), background worker/async I/O off the Win32 `uikit_run` loop, real `AuthPage` login/setup (remove `"Desbloquear Direto"` bypass), real `Sidebar` pinned pages/`WorkspaceSwitcher`/sessions, full `CommandPalette`.
- [ ] **Wave B — Real Chat, Providers, Vault & Permissions:** Encrypted DPAPI/Keychain **Vault** (store usable secrets, never hashes!), live streaming **Chat** invoking real Codex/Claude/Ollama/Kimi/Grok/OpenAI-compat + Abort + `ProviderModelPicker` + `VisualDiffDrawer` + `CheckpointsDrawer` + multi-tab ConPTY, real `Settings` (`Orquestrador`, `Permissões`, `Diagnóstico`).
- [ ] **Wave C — Real Agents (107), Skills Editor, Kanban `CardModal`, Tasks & Scheduler:** Full CRUD/filter/sync/ACP on 107 seed agents, Skills create/edit/preview/catalog, Kanban multi-board + `CardModal` + attachments + deliver, `TasksPage`, full `SchedulerPage` (Agenda + Calendar + daemon runner + review).
- [ ] **Wave D — Real Arena, Codeburn/Usage, Pipeline, Workflows & MCP Manager:** Real concurrent streaming Arena, real CLI/token Codeburn analytics (zero fake `+$0.05` buttons), real Pipeline runner/sprints/auditors, real Workflows YAML/JSON recipes + cockpit + gates, real MCP add/edit/toggle/restart/OAuth/catalog.
- [ ] **Wave E — Real Knowledge RAG, Memory (8 Tabs), Repos/ArchMap, Flight Recorder & Eval Lab:** Real file/folder/URL ingestion + vector/BM25 hybrid search + chunk inspector, all 8 Memory tabs (incl. Obsidian), multi-repo CodeGraph + real scanned ArchMap, Flight Recorder waterfall/OTLP/Fork, Eval Lab runner/leaderboard/procedural rules.
- [ ] **Wave F — Real Cognitive OS v7, War-Room, A2A Server, Meetings, Browser/UIA & Channels:** Real Worktree Race, Darwin-Gödel, Night Shift, Ambient DVR, Tailscale Mesh, Calibration/Fleet Updater, editable War-Room DAG wave runner, local A2A server start/stop/QR, Meetings audio+Whisper+AI extract+publish, Browser/MCP Apps/Desktop UIA, live Channels & Logs streaming/export.

### Bucket A2 — Operational Rollout & Packaging

- [ ] **Production Ed25519 Release Signing:** Sign `release/LUMECLAW-Setup-1.0.0.exe` and `build/SHA256SUMS` with ODSI dual-key `kid 1494178398f756ce` (external signing key, never committed).
- [ ] **Tri-Machine Live Rollout:** Install and smoke-test `LUMECLAW-Setup-1.0.0.exe` on `Dell-G3` (Per-User), `NOTACER` (`100.74.196.89`, All-Users), and `950NBK` (`100.67.85.21`, Per-User).
- [ ] **11 External OAuth/API-Key MCP Server Implementations:** Live provider adapters using real encrypted Vault credentials.
- [ ] **Quality Qualification Extras:** Full `lume mcdc` / `safety-envelope` / `qualify` reports across critical security/crypto modules.

### Bucket B — Blocked on Future Lume Compiler / Stdlib Releases

- [ ] **Post-Quantum Cryptography (`ADR-009`, Ledger `426`–`436`):** `std/pqc` (`ML-KEM-768/1024`, `ML-DSA-65/87`, optional `SLH-DSA`, `SHA-3`/`SHAKE`), hybrid TLS 1.3 (`X25519MLKEM768`), and hybrid signatures (`Ed25519 + ML-DSA-65`) for releases, `omg1` licenses, E2EE Sync, and `"Verified Patch"` certs.
- [ ] **Quantum Readiness (`std/quantum`):** Verified linear `qubit` circuits (`own` no-cloning), OpenQASM 3.0/QIR integration (`qasm3-quantum` target already shipped), local statevector/Clifford simulator.
- [ ] **Full `source_bound` `--cert` on 10 / 10 Binaries:** Blocked by Lume stdlib `lcrypto_tls.src` (`[K0014]`: `lct_tls13_seq_next`, `lct_k_eqbit`) and `uibase.src` (`ui_min`, `ui_max`, `ui_abs` `checked: false`).
- [ ] **Cross-Platform Desktop Packaging:** macOS AppKit runtime (untested in Lume `2026.51.26`) and Linux X11 desktop binary builds.
- [ ] **Kernel / OS Roadmap Items `442`–`444`:** UEFI real boot, `--target x86_64-linux-elf` on Windows, interrupt handler calling heap functions.
- [ ] **Tracked Lume `2026.51.26` (`2d58656a`) Compiler / Stdlib Notes:**
  1. `lcaas` incremental `_tyann_` AST marker leak (`lumec.src:256`; `lume check --full` passes).
  2. `C:\Lume\compiler\stage1\embed.src`: 5 internal stdlib `test_lsi_diff_*` test failures on Windows.
  3. `[L0002]` `\u` escape misattributed to `json.src:5:54`.
  4. `{name}` string interpolation error misattributed to `uikit.src:595:14`.
  5. `lume run file.src -- <args>` not forwarding CLI args to `os_arg_at(1)`.
  6. `std/process` tests leaving untracked `std_process_stdin_probe` in cwd.
