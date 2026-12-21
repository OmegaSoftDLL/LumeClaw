# 04 — Internal Command Bus & External Protocol Contracts

> **All protocols implemented 100% in pure Lume** (`ljson.src`, `net.src`, `lcrypto_tls.src`, `process.src`, `lume_pingora_proxy_engine.src`).

---

## 1. Internal UI <-> Core Typed Command & Event Bus (`protocols/ipc/`)

OmegaClaw `v7.1.0` used `36` Electron IPC handler files (`644+` `ipcMain.handle` string-keyed channels, `0` `ipcMain.on`). In **LUMECLAW**, because GUI and Core live inside the same native Lume binary, IPC becomes a **zero-serialization, statically typed in-process message bus**:

```text
  desktop/gui/  ──(Command ADT)──►  protocols/ipc/dispatch  ──►  Subsystem Service
                                          │
                                          └──(Event ADT over linear channel [E0305])──►  desktop/gui/
```

### Complete 36-Domain Command Matrix

| Group | Domains (mirroring `electron/main/ipc/*.ts`) |
| :--- | :--- |
| **Core & System** | `activity` (1), `settings` (3), `system` (72 — health, auto-heal, telemetry, limits, Tray/Quick-Ask, Voice, Updater), `licensing` (7), `terminal` (4) |
| **Chat & Runtimes** | `chat` (23), `chat-compat` (5 legacy aliases), `drive` (6), `workspace` (24), `claude-cli` (4), `codex` (8), `kimi` (4), `grok` (5), `local-llm` (3) |
| **Agents & Tools** | `agents` (33), `integrations` (31), `scheduler` (22), `enrich` (11), `wave3` (24 — router, budget, arena, catalog, recipes, guard) |
| **Intelligence** | `memory`/`mgraph` (19), `obsidian` (6), `knowledge` (14), `repo-graph` (13), `archmap` (11) |
| **Orchestration** | `pipeline` (35), `harness` (19), `open-design`/`lume-design` (26), `dynamic-workflow` (23), `swarm` (10), `kanban` (16) |
| **Federation & Remote** | `wave4` (41 — E2EE sync, omnichannel, web companion, MCP apps, browser agent), `wave5` (21 — meetings, A2A) |
| **Cognitive OS** | `v6` (56 — autopilot, triggers, flight, local AI/OCR/TTS, desktop UIA, procedural, eval lab, sandbox), `v7` (51 — war room, darwin-godel, night shift, race, webmcp, ambient, mesh, receipts, calibration, live context, modular packs, fleet updater) |

### Bus Invariants
1. **Zero Untyped Channels:** No string-based fire-and-forget dispatch (`ipcMain.on` equivalent = forbidden).
2. **Exhaustive Dispatch:** Every `Command` variant MUST be handled in `match` (`[T1002]`).
3. **Structured Error Return:** Every handler returns `Result[Response, LumeClawError]` with typed code, safe user message (`pt-BR`), and internal diagnostic context (never leaking secrets).
4. **Linear Event Streams (`[E0305]`):** Streaming deltas (`chat:delta`, `terminal:data`, `pipeline:sprint-round`, `usage:provider-limits-updated`, `guard:review-update`, `autopilot:event`, `system:machine-telemetry`) flow through bounded backpressure-aware linear channels.

---

## 2. Model Context Protocol (MCP) Host & Client (`protocols/mcp/`)

- **Transports:**
  - `stdio`: pure-Lume `process.src` subprocess framing (Content-Length / newline-delimited JSON-RPC 2.0, `EPIPE` isolation, parallel discovery pool of 5, silent handling of unconfigured credentialed servers).
  - `Streamable HTTP`: pure-Lume `net.src` + `lcrypto_tls.src` HTTP/1.1 + SSE client with SSRF guard.
- **OAuth 2.1 PKCE S256 (1-Click):** Pure-Lume code verifier generation (NIST SP 800-90B entropy), SHA-256 `S256` challenge, loopback callback listener, and Vault-backed token storage/refresh.
- **Zero-Arg `_meta` Turn-Binding Invariant (from OmegaClaw `v6.0.1`):**
  - Tool handlers MUST accept `(args, extra)` explicitly so empty `{}` input schemas never drop `_meta.lumeclaw` turn-binding metadata (covers `board_list`, `pipeline_list`, `repo_graph_status`, `swarm_write_findings`, and all future zero-arg tools).
- **`ui://` MCP Apps:**
  - Supports `resources/list` and `resources/read` for `ui://` URIs.
  - Because LUMECLAW is 100% Pure Lume with zero embedded Chromium/JS engine, `ui://` apps are validated and projected into a **sandboxed native `@ui-layout` / `A2UI` view tree** (strict capability allowlist, zero arbitrary script execution).
- **WebMCP (`navigator.modelContext`):** Domain adapter registry (`webmcp_adapters`) and structured action-step validator matching OmegaClaw `v7` semantics.

---

## 3. A2A Protocol & Sovereign Tailscale Compute Mesh (`protocols/a2a/`)

- **Agent Cards:** JSON discovery endpoint exposing capabilities, supported input/output modes, auth requirements, and Ed25519 node identity key.
- **Task Lifecycle:** `Submitted -> Working -> InputRequired -> Completed / Failed / Canceled`.
- **Tailscale Compute Mesh (`mesh/tool-exec`):**
  - Discovers trusted Tailscale peers (e.g., `Dell-G3`, `NOTACER`, `950NBK`).
  - Opt-in `allowRemoteTools` toggle (default OFF — fail-closed).
  - Every cross-PC dispatch returns an **Ed25519-signed verifiable flight receipt** (`prev_hash`, `payload_hash`, `tool_name`, `duration_ms`, `signer_kid`, `signature`) verified locally before display in the War Room DAG canvas.

---

## 4. E2EE Multi-PC Sync Protocol (`protocols/sync/`)

- Peer HTTP/TLS server (default port `48120`) + QR pairing + portable `.lumesync` archive export/import.
- Encryption: pure-Lume `[C0011]` `X25519` key agreement / passphrase KDF + `ChaCha20-Poly1305` AEAD + `SHA-256` payload digest (replacing Node `scrypt` + `aes-256-gcm` with zero OpenSSL dependency).
- Conflict-safe Markdown merge creating `.conflict-<timestamp>.md` on concurrent edits.
- **Strict Allowlist:** Licensing, machine fingerprint, Vault secrets, and auth credentials are **never** eligible for sync (enforced at type/ADT level).

---

## 5. Omnichannel Gateway & Web Companion 2.0 (`protocols/channels/`)

- **Omnichannel Adapters (default port `48125`):**
  - Telegram (long-polling / webhook + `lumeclaw-telegram` proactive push).
  - Discord (Ed25519 interaction signature verification — fail-closed `401`).
  - Slack (HMAC-SHA256 signature + timestamp replay window — fail-closed `401`).
  - WhatsApp (webhook verify token + HMAC-SHA256 — fail-closed `401`).
- **Web Companion 2.0 Server (default port `48130`):**
  - 100% Pure Lume stack: **`use std/httpd`** (HTTP/1.1, HTTP/2, HTTP/3, TLS 1.3, SSE streaming, seamless `next` hot-reload) + **`use std/websocket`** + browser client compiled via **`use std/web` (`--target wasm32-web-dom`, ~34 KB gzipped, zero third-party JS)**.
  - Endpoints: `/api/status`, `/api/sessions`, `/api/chat`, `/api/events` (SSE stream), `/api/approvals`, `/api/gates`, `/api/diff`, `/api/voice`.
  - Auth: 256-bit random Bearer token verified via **constant-time `ct_eq`**, per-IP rate limiting, and QR pairing.

---

## 6. Declarative Generative UI (`A2UI`)

- Pure-Lume ADT defining safe, composable UI components (`Card`, `Stack`, `Row`, `Text`, `Badge`, `Metric`, `Table`, `Button`, `Input`, `Toggle`, `Progress`, `DiffView`, `Chart`, `ActionBar`).
- Rendered natively by `desktop/gui/` using `@ui-layout` — zero HTML injection risk, conservation-proven layout bounds.

---

## 7. Agent Client Protocol (ACP) & Universal Ecosystem Interop

- **ACP Protocol (`protocols/a2a/acp_protocol.src`):** Exhaustive session FSM (`AcpDisconnected -> AcpInitialized -> AcpPrompting -> AcpCancelled -> AcpClosed`) and JSON-RPC 2.0 codec (`initialize`, `session/new`, `session/load`, `session/prompt`, `session/cancel`, `session/update`) enabling Zed, JetBrains, Neovim, and VS Code to drive LUMECLAW natively.
- **Zero-Trust `.lumeskill` & Universal Rules/MCP Importer (`protocols/mcp/universal_importer.src`):** Requires valid signatures plus explicit user approval for `shell_exec` or `network_egress` before skill activation. Classifies and path-guards `LUMECLAW.md`, `AGENTS.md`, `CLAUDE.md`, `.cursorrules`, `.github/copilot-instructions.md`, `SKILL.md`, and `mcp.json`, while flagging unpinned remote runners (`npx`, `curl`, `wget`, `-enc`, `irm`, `iex`).
- **Decoupled Daemon + GUI Architecture (`lumeclaw daemon`, post-update):** Separates the headless 24/7 native daemon (`< 10 MB` RAM for cron, webhooks, and PR auto-review) from the desktop GUI client communicating over local IPC or authenticated Tailscale Mesh.
- **Chat Capability Gate & Leases (`protocols/ipc/capability_gate.src`):** Enforces per-lane composer capability toggles, HMAC-SHA256 signed revocable internal coordinator leases (`lc_crypto_ct_eq`), and automatic `omegaclaw-*` -> `lumeclaw-*` server normalization.
- **Artifacts, Excalidraw & `lumeclaw-asset://` Security (`protocols/channels/artifact_engine.src`):** Detects `ARQUIVO_HTML:` (`<= 2 MiB`, state `<= 256 KiB`) and Excalidraw tools, enforces strict CSP (`object-src 'none'; base-uri 'none'; form-action 'none'`), workspace path-containment, and public-only SSRF checks for remote images.
- **External Connectors & JEV Hub (`protocols/channels/integrations_hub.src`):** Enforces JEV `jev-files` root cap (`1..10`) and sensitive-directory exclusions, Cartesia `sonic-3` (`pt`) / Vision (`[VISION_TRANSCRIPTION]`) / VAD contracts, and SSRF-validated endpoints for Blotato, Higgsfield, Google Workspace, YouTube, ElevenLabs, and Telegram.
- **MCP `2026-07-28` Spec Layer (`protocols/mcp/mcp_2026_spec.src`):** Adds stateless `server/discover`, bounded multi-turn `elicitation/create`, async `tasks/get` for long pipelines, and clamped `cache-control` headers.
- **7 ODSI Personal MCPs (`mcp-servers/odsi_personal_mcps.src`):** Vault-only contracts & safety guards for `lumeclaw-home-assistant`, `lumeclaw-coinbase` (read-only default + Z3 order cap), `lumeclaw-finance` (Yahoo/B3/Sheets), `lumeclaw-bitcoin` (read-only), `lumeclaw-monitor` (fixed command list + thermal guard), `lumeclaw-brave`, and `lumeclaw-n8n`. Zero `.env` secrets, zero `bridge.py`.
